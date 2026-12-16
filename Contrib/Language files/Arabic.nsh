;Language: Arabic (1025)
;إعداد التعريب: هشام بن عبدالعزيز بن هليّل
;Arabic localization by Hisham Holail <hisham.holail@gmail.com>

!insertmacro LANGFILE "Arabic" = "العربية" "Al-Arabiyyah"

!ifdef MUI_WELCOMEPAGE
  ${LangFileString} MUI_TEXT_WELCOME_INFO_TITLE "مرحبًا بك في معالج تثبيت $(^NameDA)"
  ${LangFileString} MUI_TEXT_WELCOME_INFO_TEXT "سيرشدك هذا المعالج إلى خطوات تثبيت $(^NameDA).$\r$\n$\r$\nنوصي بإغلاق جميع البرامج الأخرى قبل البدء، ليتسنى تحديث ملفات النظام المطلوبة دون الحاجة إلى إعادة تشغيل الحاسوب.$\r$\n$\r$\n$_CLICK"
!endif

!ifdef MUI_UNWELCOMEPAGE
  ${LangFileString} MUI_UNTEXT_WELCOME_INFO_TITLE "مرحبًا بك في معالج إلغاء تثبيت $(^NameDA)"
  ${LangFileString} MUI_UNTEXT_WELCOME_INFO_TEXT "سيرشدك هذا المعالج إلى خطوات إلغاء تثبيت $(^NameDA).$\r$\n$\r$\nقبل البدء، تأكد من إغلاق $(^NameDA).$\r$\n$\r$\n$_CLICK"
!endif

!ifdef MUI_LICENSEPAGE
  ${LangFileString} MUI_TEXT_LICENSE_TITLE "اتفاقية الترخيص"
  ${LangFileString} MUI_TEXT_LICENSE_SUBTITLE "يُرجى مراجعة شروط الترخيص قبل تثبيت $(^NameDA)."
  ${LangFileString} MUI_INNERTEXT_LICENSE_BOTTOM "إن وافقت على شروط الاتفاقية فانقر «أوافق» للمتابعة. يلزم قبول الاتفاقية لتثبيت $(^NameDA)."
  ${LangFileString} MUI_INNERTEXT_LICENSE_BOTTOM_CHECKBOX "إن وافقت على شروط الاتفاقية فحدّد المربع أدناه. يلزم قبول الاتفاقية لتثبيت $(^NameDA). $_CLICK"
  ${LangFileString} MUI_INNERTEXT_LICENSE_BOTTOM_RADIOBUTTONS "إن وافقت على شروط الاتفاقية فحدّد الخيار الأول أدناه. يلزم قبول الاتفاقية لتثبيت $(^NameDA). $_CLICK"
!endif

!ifdef MUI_UNLICENSEPAGE
  ${LangFileString} MUI_UNTEXT_LICENSE_TITLE "اتفاقية الترخيص"
  ${LangFileString} MUI_UNTEXT_LICENSE_SUBTITLE "يُرجى مراجعة شروط الترخيص قبل إلغاء تثبيت $(^NameDA)."
  ${LangFileString} MUI_UNINNERTEXT_LICENSE_BOTTOM "إن وافقت على شروط الاتفاقية فانقر «أوافق» للمتابعة. يلزم قبول الاتفاقية لإلغاء تثبيت $(^NameDA)."
  ${LangFileString} MUI_UNINNERTEXT_LICENSE_BOTTOM_CHECKBOX "إن وافقت على شروط الاتفاقية فحدّد المربع أدناه. يلزم قبول الاتفاقية لإلغاء تثبيت $(^NameDA). $_CLICK"
  ${LangFileString} MUI_UNINNERTEXT_LICENSE_BOTTOM_RADIOBUTTONS "إن وافقت على شروط الاتفاقية فحدّد الخيار الأول أدناه. يلزم قبول الاتفاقية لإلغاء تثبيت $(^NameDA). $_CLICK"
!endif

!ifdef MUI_LICENSEPAGE | MUI_UNLICENSEPAGE
  ${LangFileString} MUI_INNERTEXT_LICENSE_TOP "اضغط المفتاح Page Down لعرض بقية الاتفاقية."
!endif

!ifdef MUI_COMPONENTSPAGE
  ${LangFileString} MUI_TEXT_COMPONENTS_TITLE "اختيار المكوّنات"
  ${LangFileString} MUI_TEXT_COMPONENTS_SUBTITLE "اختر ما تريد تثبيته من ميزات $(^NameDA)."
!endif

!ifdef MUI_UNCOMPONENTSPAGE
  ${LangFileString} MUI_UNTEXT_COMPONENTS_TITLE "اختيار المكوّنات"
  ${LangFileString} MUI_UNTEXT_COMPONENTS_SUBTITLE "اختر ما تريد إلغاء تثبيته من ميزات $(^NameDA)."
!endif

!ifdef MUI_COMPONENTSPAGE | MUI_UNCOMPONENTSPAGE
  ${LangFileString} MUI_INNERTEXT_COMPONENTS_DESCRIPTION_TITLE "الوصف"
  !ifndef NSIS_CONFIG_COMPONENTPAGE_ALTERNATIVE
    ${LangFileString} MUI_INNERTEXT_COMPONENTS_DESCRIPTION_INFO "مرّر المؤشر فوق أحد المكوّنات لعرض وصفه."
  !else
    ${LangFileString} MUI_INNERTEXT_COMPONENTS_DESCRIPTION_INFO "حدّد أحد المكوّنات لعرض وصفه."
  !endif
!endif

!ifdef MUI_DIRECTORYPAGE
  ${LangFileString} MUI_TEXT_DIRECTORY_TITLE "اختيار مجلد التثبيت"
  ${LangFileString} MUI_TEXT_DIRECTORY_SUBTITLE "اختر المجلد الذي تريد تثبيت $(^NameDA) فيه."
!endif

!ifdef MUI_UNDIRECTORYPAGE
  ${LangFileString} MUI_UNTEXT_DIRECTORY_TITLE "اختيار مجلد البرنامج"
  ${LangFileString} MUI_UNTEXT_DIRECTORY_SUBTITLE "اختر المجلد الذي تريد إلغاء تثبيت $(^NameDA) منه."
!endif

!ifdef MUI_INSTFILESPAGE
  ${LangFileString} MUI_TEXT_INSTALLING_TITLE "جارٍ التثبيت"
  ${LangFileString} MUI_TEXT_INSTALLING_SUBTITLE "يُرجى الانتظار إلى أن يكتمل تثبيت $(^NameDA)."
  ${LangFileString} MUI_TEXT_FINISH_TITLE "اكتمل التثبيت"
  ${LangFileString} MUI_TEXT_FINISH_SUBTITLE "انتهت العملية دون أخطاء."
  ${LangFileString} MUI_TEXT_ABORT_TITLE "توقّف التثبيت"
  ${LangFileString} MUI_TEXT_ABORT_SUBTITLE "لم تكتمل العملية."
!endif

!ifdef MUI_UNINSTFILESPAGE
  ${LangFileString} MUI_UNTEXT_UNINSTALLING_TITLE "جارٍ إلغاء التثبيت"
  ${LangFileString} MUI_UNTEXT_UNINSTALLING_SUBTITLE "يُرجى الانتظار إلى أن يكتمل إلغاء تثبيت $(^NameDA)."
  ${LangFileString} MUI_UNTEXT_FINISH_TITLE "اكتمل إلغاء التثبيت"
  ${LangFileString} MUI_UNTEXT_FINISH_SUBTITLE "انتهت العملية دون أخطاء."
  ${LangFileString} MUI_UNTEXT_ABORT_TITLE "توقّف إلغاء التثبيت"
  ${LangFileString} MUI_UNTEXT_ABORT_SUBTITLE "لم تكتمل العملية."
!endif

!ifdef MUI_FINISHPAGE
  ${LangFileString} MUI_TEXT_FINISH_INFO_TITLE "اكتمل تثبيت $(^NameDA)"
  ${LangFileString} MUI_TEXT_FINISH_INFO_TEXT "أصبح $(^NameDA) جاهزًا على حاسوبك.$\r$\n$\r$\nانقر «إنهاء» لإغلاق المعالج."
  ${LangFileString} MUI_TEXT_FINISH_INFO_REBOOT "تلزم إعادة تشغيل الحاسوب لإكمال تثبيت $(^NameDA). هل تريد إعادة التشغيل الآن؟"
!endif

!ifdef MUI_UNFINISHPAGE
  ${LangFileString} MUI_UNTEXT_FINISH_INFO_TITLE "اكتمل إلغاء تثبيت $(^NameDA)"
  ${LangFileString} MUI_UNTEXT_FINISH_INFO_TEXT "أُزيل $(^NameDA) من حاسوبك.$\r$\n$\r$\nانقر «إنهاء» لإغلاق المعالج."
  ${LangFileString} MUI_UNTEXT_FINISH_INFO_REBOOT "تلزم إعادة تشغيل الحاسوب لإكمال إلغاء تثبيت $(^NameDA). هل تريد إعادة التشغيل الآن؟"
!endif

!ifdef MUI_FINISHPAGE | MUI_UNFINISHPAGE
  ${LangFileString} MUI_TEXT_FINISH_REBOOTNOW "إعادة التشغيل الآن"
  ${LangFileString} MUI_TEXT_FINISH_REBOOTLATER "سأعيد التشغيل بنفسي لاحقًا"
  ${LangFileString} MUI_TEXT_FINISH_RUN "ت&شغيل $(^NameDA)"
  ${LangFileString} MUI_TEXT_FINISH_SHOWREADME "&عرض الملف التمهيدي"
  ${LangFileString} MUI_BUTTONTEXT_FINISH "إ&نهاء"
!endif

!ifdef MUI_STARTMENUPAGE
  ${LangFileString} MUI_TEXT_STARTMENU_TITLE "اختيار مجلد قائمة «ابدأ»"
  ${LangFileString} MUI_TEXT_STARTMENU_SUBTITLE "اختر مجلدًا في قائمة «ابدأ» لاختصارات $(^NameDA)."
  ${LangFileString} MUI_INNERTEXT_STARTMENU_TOP "حدّد مجلد قائمة «ابدأ» الذي تريد إنشاء اختصارات البرنامج فيه، أو اكتب اسمًا لإنشاء مجلد جديد."
  ${LangFileString} MUI_INNERTEXT_STARTMENU_CHECKBOX "عدم إنشاء اختصارات"
!endif

!ifdef MUI_UNCONFIRMPAGE
  ${LangFileString} MUI_UNTEXT_CONFIRM_TITLE "إلغاء تثبيت $(^NameDA)"
  ${LangFileString} MUI_UNTEXT_CONFIRM_SUBTITLE "إزالة $(^NameDA) من حاسوبك."
!endif

!ifdef MUI_ABORTWARNING
  ${LangFileString} MUI_TEXT_ABORTWARNING "هل تريد حقّا الخروج من معالج تثبيت $(^Name)؟"
!endif

!ifdef MUI_UNABORTWARNING
  ${LangFileString} MUI_UNTEXT_ABORTWARNING "هل تريد حقّا الخروج من معالج إلغاء تثبيت $(^Name)؟"
!endif

!ifdef MULTIUSER_INSTALLMODEPAGE
  ${LangFileString} MULTIUSER_TEXT_INSTALLMODE_TITLE "اختيار المستخدمين"
  ${LangFileString} MULTIUSER_TEXT_INSTALLMODE_SUBTITLE "اختر المستخدمين الذين تريد تثبيت $(^NameDA) لهم."
  ${LangFileString} MULTIUSER_INNERTEXT_INSTALLMODE_TOP "حدّد هل تريد تثبيت $(^NameDA) لك وحدك أم لجميع مستخدمي هذا الحاسوب. $(^ClickNext)"
  ${LangFileString} MULTIUSER_INNERTEXT_INSTALLMODE_ALLUSERS "التثبيت لجميع مستخدمي هذا الحاسوب"
  ${LangFileString} MULTIUSER_INNERTEXT_INSTALLMODE_CURRENTUSER "التثبيت لي وحدي"
!endif

!if 0
  ${LangFileString} LANGDLL_WINDOWTITLE "لغة المعالج"
  ${LangFileString} LANGDLL_INFO "يُرجى تحديد اللغة."
!endif
