# دليل تجربة NEXUS على أندرويد

## ما المتاح الآن؟

هناك تطبيق APK تجريبي مستقل لواجهة NEXUS، وفيه إنشاء مشاريع 2D و3D ومختبر لمس للمجسمات. هذا التطبيق ليس محرر Godot الكامل، ولا يفتح المشاريع المحفوظة داخل المختبر بعد.

البناء السابق غيّر اسم الحزمة فقط، لكنه أبقى شعار Godot داخل المحرر. تم الآن إضافة إصلاح لهوية NEXUS داخل مدير المشاريع وشاشة البداية، ويجب انتظار بناء جديد قبل تنزيل النسخة المصححة. تابع [مسار بناء المحرر](https://github.com/kngg-7/NEXUS-ENGINE/actions/workflows/android-editor-source.yml). يوجد أيضاً قالب مشروع 3D وإضافة محرر.

## تنزيل محرر NEXUS الكامل

1. افتح [بناء المحرر الكامل الناجح](https://github.com/kngg-7/NEXUS-ENGINE/actions/runs/50038106100).
2. من قسم **Artifacts** نزّل **NEXUS-ENGINE-Android-Editor-debug**.
3. فك ضغط الملف وثبّت APK الموجود بداخله.
4. هذه نسخة Godot Android Editor بعلامة NEXUS. افتح منها مشروع Godot موجوداً أو استورد قالب NEXUS بعد تنزيله.

## تنزيل الواجهة التجريبية والقوالب

1. افتح [بناء Android Preview الناجح](https://github.com/kngg-7/NEXUS-ENGINE/actions/runs/50039053749).
2. انزل إلى قسم **Artifacts**.
3. نزّل **NEXUS-Mobile-Shell-debug**.
4. فك ضغط الملف، ثم ثبّت APK على جهاز Android.
5. نزّل **NEXUS-3D-Starter-Template** إذا أردت تجربة قالب المشروع، أو **NEXUS-Mobile-Workspace-addon** لإضافة أدوات NEXUS إلى محرر Godot.

## تنبيه مهم

- محرر NEXUS الكامل وShell كلاهما نسختا Debug للتجربة، وليستا إصدار متجر.
- ملف Shell منفصل عن محرر Godot؛ لا تخلط بينهما.
- لا تستخدم أيّاً منهما لنشر ألعاب أو مشاريع إنتاجية.
- ملفات Artifacts المؤقتة تنتهي صلاحيتها بعد 14 يوماً. راجع [سجل بناء النسخ الأحدث](https://github.com/kngg-7/NEXUS-ENGINE/actions/workflows/android-preview.yml).
- لا تثبّت نسخة محرر المصدر قبل أن يظهر Artifact باسم **NEXUS-ENGINE-Android-Editor-debug** في [مسار بناء المحرر الكامل](https://github.com/kngg-7/NEXUS-ENGINE/actions/workflows/android-editor-source.yml).
