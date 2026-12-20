/*
 * clzma.h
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

#ifndef __CLZMA_H__
#define __CLZMA_H__

#include "Platform.h"
#include "compressor.h"
#include "lzma26/LzmaEnc.h"

#define LZMA_BAD_CALL -1
#define LZMA_INIT_ERROR -2
#define LZMA_THREAD_ERROR -3
#define LZMA_IO_ERROR -4
#define LZMA_MEM_ERROR -5

/* Buffered adapter over the LZMA SDK 26.06 C encoder (Source/lzma26):
 * input is accumulated, encoded in one MemEncode call at finish
 * (with the SDK's native match-finder threading), and the compressed
 * output is then served to the caller in chunks. */
class CLZMA: public ICompressor
{
private:
  static void *SzAllocFn(ISzAllocPtr p, size_t size);
  static void SzFreeFn(ISzAllocPtr p, void *address);

  ISzAlloc alloc_;
  CLzmaEncHandle encoder_;
  unsigned int dicSize_;

  Byte *next_in;
  UINT avail_in;
  Byte *next_out;
  UINT avail_out;

  Byte *inbuf_;
  size_t inlen_, incap_;
  Byte *outbuf_;
  size_t outlen_, outcap_, outserved_;
  bool encoded_;

  void DestroyEncoder();
  int EncodeAll();

public:
  CLZMA();
  virtual ~CLZMA();

  virtual int Init(int level, unsigned int dicSize);
  virtual int End();
  virtual int Compress(bool flush);

  virtual void SetNextIn(char *in, unsigned int size);
  virtual void SetNextOut(char *out, unsigned int size);

  virtual char *GetNextOut();
  virtual unsigned int GetAvailIn();
  virtual unsigned int GetAvailOut();
  virtual const TCHAR *GetName();

  virtual const TCHAR* GetErrStr(int err);
};

#endif
