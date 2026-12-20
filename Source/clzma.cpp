/*
 * clzma.cpp
 *
 * This file is a part of NSIS.
 *
 * Copyright (C) 1999-2026 Nullsoft and Contributors
 *
 * Licensed under the zlib/libpng license (the "License");
 * you may not use this file except in compliance with the License.
 *
 * Licence details can be found in the file COPYING.
 *
 * This software is provided 'as-is', without any express or implied
 * warranty.
 *
 * Unicode support by Jim Park -- 08/24/2007
 */

#include <algorithm>
#include <cstdlib>
#include "clzma.h"

#if defined(__APPLE__)
#include <sys/sysctl.h>
#endif

#if defined(__linux__) || defined(__NetBSD__) || defined(__OpenBSD__) || defined(__DragonFly__) || defined(__CYGWIN__) || defined(__FreeBSD__)
#include <unistd.h>
#endif

using namespace std;

void *CLZMA::SzAllocFn(ISzAllocPtr, size_t size)
{
  return malloc(size);
}

void CLZMA::SzFreeFn(ISzAllocPtr, void *address)
{
  free(address);
}

CLZMA::CLZMA(): encoder_(NULL), dicSize_(0),
  next_in(NULL), avail_in(0), next_out(NULL), avail_out(0),
  inbuf_(NULL), inlen_(0), incap_(0),
  outbuf_(NULL), outlen_(0), outcap_(0), outserved_(0), encoded_(false)
{
  alloc_.Alloc = SzAllocFn;
  alloc_.Free = SzFreeFn;
}

CLZMA::~CLZMA()
{
  End();
}

void CLZMA::DestroyEncoder()
{
  if (encoder_)
  {
    LzmaEnc_Destroy(encoder_, &alloc_, &alloc_);
    encoder_ = NULL;
  }
}

int CLZMA::Init(int level, unsigned int dicSize)
{
  (void)level; /* strength is controlled by SetCompressorDictSize */
  End();
  dicSize_ = dicSize ? dicSize : (1u << 23);
  return C_OK;
}

int CLZMA::End()
{
  DestroyEncoder();
  free(inbuf_); inbuf_ = NULL; inlen_ = incap_ = 0;
  free(outbuf_); outbuf_ = NULL; outlen_ = outcap_ = outserved_ = 0;
  encoded_ = false;
  SetNextOut(NULL, 0);
  SetNextIn(NULL, 0);
  return C_OK;
}

static bool GrowBuf(Byte **buf, size_t *cap, size_t need)
{
  if (*cap >= need)
    return true;
  size_t ncap = *cap ? *cap : (256 * 1024);
  while (ncap < need)
    ncap += ncap / 2;
  Byte *nbuf = (Byte *) realloc(*buf, ncap);
  if (!nbuf)
    return false;
  *buf = nbuf;
  *cap = ncap;
  return true;
}

/* Logical-core detection mirroring CZstd (czstd.h): Win32 GetSystemInfo,
 * macOS sysctlbyname, POSIX sysconf; cached after first call. */
static int sysReadCoreCountLogical()
{
#if defined(_WIN32) || defined(WIN32)
  SYSTEM_INFO sysinfo;
  GetSystemInfo(&sysinfo);
  return (int)sysinfo.dwNumberOfProcessors;
#elif defined(__APPLE__)
  int sysinfo;
  size_t size = sizeof(int);
  if (sysctlbyname("hw.logicalcpu", &sysinfo, &size, NULL, 0) != 0) return -1;
  return sysinfo;
#elif defined(__linux__) || defined(__NetBSD__) || defined(__OpenBSD__) || defined(__DragonFly__) || defined(__CYGWIN__) || defined(__FreeBSD__)
  return (int)sysconf(_SC_NPROCESSORS_ONLN);
#else
  return -1;
#endif
}

static int GetLogicalCoreCount()
{
  static int numCores = 0;
  if (!numCores)
  {
    numCores = sysReadCoreCountLogical();
    if (numCores < 1) numCores = 1;
  }
  return numCores;
}

/* Mirror CZstd::getWorkerCount: stay single-threaded on 1-core hosts and
 * for small inputs (<256 KiB). Zstd then uses cores-1 worker threads;
 * the LZMA SDK only distinguishes numThreads==1 from >1 (enabling its
 * two match-finder threads, bt+hash), so 2 is the equivalent here.
 * NSIS_LZMA_THREADS optionally overrides the count. */
static int GetLzmaThreadCount(size_t dataSize)
{
  if (const char *e = getenv("NSIS_LZMA_THREADS"))
  {
    int v = atoi(e);
    if (v >= 1)
      return v;
  }
  if (GetLogicalCoreCount() <= 1)
    return 1;
  if (dataSize < 256 * 1024)
    return 1;
  return 2;
}

int CLZMA::EncodeAll()
{
  int numThreads = GetLzmaThreadCount(inlen_);

  if (!GrowBuf(&outbuf_, &outcap_, inlen_ + inlen_ / 2 + LZMA_PROPS_SIZE + 65536))
    return LZMA_MEM_ERROR;

  for (int attempt = 0; attempt < 4; attempt++)
  {
    DestroyEncoder();
    encoder_ = LzmaEnc_Create(&alloc_);
    if (!encoder_)
      return LZMA_MEM_ERROR;

    CLzmaEncProps props;
    LzmaEncProps_Init(&props);
    /* Same settings the old SDK-2006 encoder was configured with:
     * dict from SetCompressorDictSize, lc=3/lp=0/pb=2, normal (non-fast)
     * optimal parsing, binary-tree match finder, fast-bytes 64. */
    props.dictSize = dicSize_;
    props.lc = 3;
    props.lp = 0;
    props.pb = 2;
    props.algo = 1; /* normal */
    props.fb = 64;
    props.btMode = 1; /* binary tree */
    props.writeEndMark = 1;
    props.numThreads = numThreads;
    LzmaEncProps_Normalize(&props);

    if (LzmaEnc_SetProps(encoder_, &props) != SZ_OK)
      return LZMA_INIT_ERROR;

    SizeT propsSize = LZMA_PROPS_SIZE;
    SRes sres = LzmaEnc_WriteProperties(encoder_, outbuf_, &propsSize);
    if (sres != SZ_OK)
      return LZMA_INIT_ERROR;

    SizeT destLen = outcap_ - propsSize;
    sres = LzmaEnc_MemEncode(encoder_, outbuf_ + propsSize, &destLen,
                             inbuf_, inlen_, 1, NULL, &alloc_, &alloc_);
    if (sres == SZ_OK)
    {
      outlen_ = propsSize + destLen;
      outserved_ = 0;
      encoded_ = true;
      return C_OK;
    }
    if (sres == SZ_ERROR_MEM)
      return LZMA_MEM_ERROR;
    if (sres != SZ_ERROR_OUTPUT_EOF)
      return LZMA_IO_ERROR;
    /* output buffer too small: grow and retry with a fresh encoder */
    if (!GrowBuf(&outbuf_, &outcap_, outcap_ + outcap_ / 2 + 65536))
      return LZMA_MEM_ERROR;
  }
  return LZMA_IO_ERROR;
}

int CLZMA::Compress(bool flush)
{
  if (!flush)
  {
    if (avail_in)
    {
      if (!GrowBuf(&inbuf_, &incap_, inlen_ + avail_in))
        return LZMA_MEM_ERROR;
      memcpy(inbuf_ + inlen_, next_in, avail_in);
      inlen_ += avail_in;
      avail_in = 0;
      next_in = NULL;
    }
    return C_OK;
  }

  if (!encoded_)
  {
    int n = EncodeAll();
    if (n != C_OK)
      return n;
  }
  if (outserved_ >= outlen_)
    return C_FINISHED;
  size_t n = min((size_t) avail_out, outlen_ - outserved_);
  if (n)
  {
    memcpy(next_out, outbuf_ + outserved_, n);
    next_out += n;
    avail_out -= (UINT) n;
    outserved_ += n;
  }
  return (outserved_ >= outlen_) ? C_FINISHED : C_OK;
}

void CLZMA::SetNextIn(char *in, unsigned int size)
{
  next_in = (LPBYTE) in;
  avail_in = size;
}

void CLZMA::SetNextOut(char *out, unsigned int size)
{
  next_out = (LPBYTE) out;
  avail_out = size;
}

char* CLZMA::GetNextOut()
{
  return (char *) next_out;
}

unsigned int CLZMA::GetAvailIn()
{
  return avail_in;
}

unsigned int CLZMA::GetAvailOut()
{
  return avail_out;
}

const TCHAR* CLZMA::GetName()
{
  return _T("lzma");
}

const TCHAR* CLZMA::GetErrStr(int err)
{
  switch (err)
  {
  case LZMA_BAD_CALL:
    return _T("bad call");
  case LZMA_INIT_ERROR:
    return _T("initialization failed");
  case LZMA_THREAD_ERROR:
    return _T("thread synchronization error");
  case LZMA_IO_ERROR:
    return _T("input/output error");
  case LZMA_MEM_ERROR:
    return _T("not enough memory");
  default:
    return _T("unknown error");
  }
}
