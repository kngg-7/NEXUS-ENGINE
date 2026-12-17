# دليل تجربة NEXUS على أندرويد

## ما المتاح الآن؟

هناك تطبيق APK تجريبي مستقل لواجهة NEXUS، وفيه إنشاء مشاريع 2D و3D ومختبر لمس للمجسمات. هذا التطبيق ليس محرر Godot الكامل، ولا يفتح المشاريع المحفوظة داخل المختبر بعد.

تم بناء تطبيق محرر Godot Android باسم NEXUS بنجاح. يمكنك تنزيله من [بناء المحرر الكامل](https://github.com/kngg-7/NEXUS-ENGINE/actions/runs/50038106100) عبر Artifact باسم **NEXUS-ENGINE-Android-Editor-debug**. يوجد أيضاً قالب مشروع 3D وإضافة محرر Godot.

## تنزيل النسخة التجريبية

1. افتح [بناء Android Preview الناجح](https://github.com/kngg-7/NEXUS-ENGINE/actions/runs/50039053749).
2. انزل إلى قسم **Artifacts**.
3. نزّل **NEXUS-Mobile-Shell-debug**.
4. فك ضغط الملف، ثم ثبّت APK على جهاز Android.
5. نزّل **NEXUS-3D-Starter-Template** إذا أردت تجربة قالب المشروع، أو **NEXUS-Mobile-Workspace-addon** لإضافة أدوات NEXUS إلى محرر Godot.

## تنبيه مهم

- نسخة Shell للتجربة فقط، وليست المحرر النهائي.
- لا تستخدمها لنشر ألعاب أو مشاريع إنتاجية.
- ملفات Artifacts المؤقتة تنتهي صلاحيتها بعد 14 يوماً. راجع [سجل بناء النسخ الأحدث](https://github.com/kngg-7/NEXUS-ENGINE/actions/workflows/android-preview.yml).
- لا تثبّت نسخة محرر المصدر قبل أن يظهر Artifact باسم **NEXUS-ENGINE-Android-Editor-debug** في [مسار بناء المحرر الكامل](https://github.com/kngg-7/NEXUS-ENGINE/actions/workflows/android-editor-source.yml).
