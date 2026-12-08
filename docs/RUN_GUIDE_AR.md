# StyliQ — دليل التشغيل على Windows

## المتطلبات
1. Windows 10 أو أحدث.
2. Flutter SDK (نسخة stable حديثة، 3.x). حمّله من:
   https://docs.flutter.dev/get-started/install/windows
   وفك ضغطه مثلًا في `C:\flutter` وضيف `C:\flutter\bin` على متغير PATH.
3. للتشغيل على Windows Desktop: ثبّت Visual Studio 2022 مع حزمة
   "Desktop development with C++".
4. للتشغيل على Chrome: يكفي Google Chrome فقط.

## خطوات التشغيل
1. فك ضغط ملف المشروع ZIP في أي مكان، مثل `C:\styliq`.
2. افتح PowerShell أو CMD جوه فولدر المشروع.
3. نفّذ الأوامر دي بالترتيب:
   ```
   flutter doctor
   flutter pub get
   flutter run -d windows
   ```
   أو لو عايز تشغّله في المتصفح:
   ```
   flutter run -d chrome
   ```
4. أول تشغيل بياخد وقت أطول عشان بيحمّل الحزم ويبني المشروع.

## ملاحظات مهمة
- التطبيق UI كامل ببيانات وهمية (mock data). مفيش أي خدمة حقيقية متوصلة:
  لا تسجيل دخول حقيقي، لا Firebase، لا FastAPI، لا ذكاء اصطناعي حقيقي.
- كل أماكن التكامل الحقيقية معزولة في طبقات واضحة (repository interfaces
  + mock implementations) عشان الفريق يبدلها بالخدمات الحقيقية بعدين.
- الصور المستخدمة صور بديلة مؤقتة من Unsplash لحد ما صور التصميم الأصلية
  تتصدّر من Figma.
- الخطوط موجودة في `assets/fonts/` والصور في `assets/images/`.
- قائمة الشاشات الـ 33 وحالة كل واحدة في `docs/CHECKLIST.md`.

## حاجات شغالة كـ Demo فقط (مش متوصلة بخدمات حقيقية)
- تسجيل الدخول وإنشاء الحساب: Firebase Auth حقيقي (إيميل + باسورد)، ورسائل الخطأ مترجمة (باسورد غلط، إيميل مستخدم، حقول فاضية). التحقق بالكود لسه شكلي لأن Firebase بيسجّل الدخول فوراً.
- تطبيق الثيمات: الاختيار والـ Apply بيحصل في حالة وهمية داخل شاشة الثيمات؛ إعادة تلوين التطبيق كله مش مربوطة. معاينة Live Canvas متنفذة لثيم Cute Pink بس (زي التصميم)، وباقي الثيمات بتظهر رسالة توضيحية.
- كل أزرار الذكاء الاصطناعي (Analyze, Stylist Bot, توصيات): نصائح وبيانات ثابتة، مفيش نموذج حقيقي.
- أزرار مش مربوطة عن قصد (بتظهر رسالة "Demo only"): Password & Security, Privacy Settings, Outfit Calendar, Recently Viewed, Help Center, Contact Concierge, About, Terms & Privacy, حذف الحساب.
- Continue with Google: اتشال من شاشات الدخول والتسجيل، لأن مفيش OAuth client متسجل في Firebase. رجّعه بعد ما تضيف google_sign_in وتظبط SHA-1 في Firebase Console.
- الطقس: حقيقي من Open-Meteo على أساس المدينة اللي في البروفايل (تتغير من Edit Profile). الموقع GPS نفسه مش مستخدم؛ لو عايزينه لازم geolocator + صلاحية الموقع.

## ملاحظة عن الاختبارات
مفيش اختبارات golden images في المشروع، ومفيش ملف test/flows_test.dart. اللي موجود فعلاً (47 اختبار، وكلهم ناجحين):
- test/theme_system_audit_test.dart: 38 اختبار — 32 اختبار رندر (شاشة لكل اختبار) في 3 ثيمات × EN/AR، 3 اختبارات حفظ الثيم واللغة، اختبار لبناء ThemeData، واختبار flow واحد (Home → Wardrobe → Filter & Settings → ThemeGallery).
- test/responsiveness_audit_test.dart: اختبار واحد بيرندر الـ 32 شاشة على 5 مقاسات (من 320×568 لـ 412×915) في EN و AR وبيتابع أخطاء الـ overflow.
- test/sqlite_persistence_test.dart: 7 اختبارات للـ schema والـ migrations والصور وحفظ البيانات بعد إعادة التشغيل.
- test/account_isolation_test.dart: اختبار بيتأكد إن حسابين على نفس الموبايل مش بيتشاركوا نفس الخزانة ولا نفس الستايل ولا نفس الإشعارات.
- دي مش تغطية وظيفية شاملة؛ التكامل الحقيقي مسؤولية الفريق.
