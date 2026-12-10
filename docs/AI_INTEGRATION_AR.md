# ربط الذكاء الاصطناعي (Gemini) بتطبيق StyliQ

```
Flutter ──dio──▶ backend/ (FastAPI) ──▶ Gemini   (وصف القطعة + اقتراح Outfits)
                                    ──▶ OpenCV   (الألوان بالـhex)
                                    ──▶ Python   (التحقق والتقييم والترتيب)
Flutter ──▶ WeatherCubit (Open-Meteo بمدينة البروفايل، شغل الفريق) ──▶ بيتبعت للـBackend مع الطلب
```

مفتاح Gemini على السيرفر بس (`backend/.env`)، مش في التطبيق ولا في Git.

## التشغيل

1. **الـBackend**
   ```bash
   cd backend
   python -m venv .venv && source .venv/bin/activate
   pip install -r requirements.txt
   cp .env.example .env        # حطوا GEMINI_API_KEY وراجعوا GEMINI_MODEL من Google AI Studio
   uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
   pytest                      # 40 اختبار، من غير مفتاح
   ```
2. **التطبيق**
   ```bash
   flutter pub get             # ضاف dio
   flutter run                                                    # Android Emulator (10.0.2.2:8000)
   flutter run --dart-define=STYLIQ_API_URL=http://192.168.1.20:8000   # موبايل حقيقي على نفس الشبكة
   flutter build apk --dart-define=STYLIQ_API_URL=https://your-server --dart-define=STYLIQ_API_KEY=...
   ```
   - iOS Simulator: `--dart-define=STYLIQ_API_URL=http://localhost:8000` (ولو iOS رفض HTTP محتاجين استثناء ATS للتطوير).
   - الـRelease لازم HTTPS (الـCleartext مفتوح في Debug بس).

## اللي اتغير في التطبيق

| الملف | التغيير |
|---|---|
| `lib/core/network/` | `api_config` (العنوان من `--dart-define`) و`ai_exception` (أنواع الأخطاء + رسائل عربي/إنجليزي) |
| `lib/features/ai/` | `ai_service` (dio) و`recommend_payload` (يبني الطلب من الدولاب والـStyleProfile والطقس والـMood) والموديلات و`occasions` (الـ11 مناسبة) و`weather_advice` (كود الطقس ← حالة للـBackend + نصيحة لبس) |
| `lib/features/stylist/cubit/stylist_cubit.dart` | حالة التوليد: idle / loading / ready / error. الطقس بياخده من `WeatherCubit` (شغل زمايلكم) |
| `ai_clothing_analysis_screen.dart` | بيبعت الصورة للـAPI. Loading، ولو فشل: **حاول تاني / أدخل يدوياً / اختار صورة تانية**. كل الحقول قابلة للتعديل وعليها شارة (AI / Edited / Manual) |
| `ai_stylist_screen.dart` | Start Styling بيولّد Outfits حقيقية من الدولاب. Loading وError، وLook 1/2/3، وتفاصيل (درجات الألوان والمناسبة والطقس والأسلوب)، وSave Look بينادي `createAndSaveOutfit` (محتاج تجربة على جهاز) |
| `home_screen.dart` | **اختيار اليوم حقيقي:** أول ما الدولاب يبقى فيه أساس Outfit (علوي + سفلي أو فستان) الصفحة بتطلب اقتراح من الـAPI وتعرض صوره وقطعه وألوانه، والبوكمارك بيحفظ فعلاً، وView Details بيفتح تفاصيل الـOutfit. الطقس في الـHeader من `WeatherCubit`، وبتستنى الطقس يوصل قبل أول اقتراح. لو مفيش قطع كفاية أو الـAPI وقع بتظهر بطاقة بدل الصورة (Try again / Add clothes) |
| `stylist/data` و`stylist/widgets` | `OutfitSaver` (حفظ الـOutfit) و`OutfitDetailsSheet` (تفاصيل الدرجات) مشتركين بين Home وStylist |
| `weather_screen.dart` | تعديل بسيط: زرارين آخر الـWizard بيفتحوا الـStylist بـ`autoGenerate: true` (الطقس نفسه من شغل الفريق) |
| `wardrobe_cubit.dart` | `addItem` بيقبل `secondaryColor` |
| `main.dart` / `pubspec.yaml` | تسجيل `AiService` و`StylistCubit` (و`StyliQApp(aiService:)` للاختبارات)، وإضافة `dio` |
| الـMood | الـMood من Style Onboarding بيتبعت في `preferences.mood` ويوجّه اختيار Gemini (مش بيأثر على التقييم) وبيظهر كشريحة في شاشة الـStylist |
| Android manifests | صلاحية `INTERNET` + Cleartext للـDebug بس |

الاختبارات: `test/ai_integration_test.dart` (تحليل الردود، بناء الطلب، تحويل الأخطاء، الـCubit) و`backend/tests`.
الاختبارات القديمة (`theme_system_audit` و`sqlite_persistence`) بقت بتشغّل التطبيق بخدمات Offline وهمية (`test/support/offline_services.dart`) عشان متحاولش تكلم الشبكة.

## سلوك الأخطاء

| الحالة | اللي بيحصل في التطبيق |
|---|---|
| السيرفر مش شغال / مفيش نت / Timeout | رسالة + **Try again** + (تحليل: إدخال يدوي) (Stylist: افتح الخزانة) |
| الصورة مش قطعة ملابس (422) | رسالة + إدخال يدوي / صورة تانية |
| Gemini واقع أو الحصة خلصت (502) | التحليل: إدخال يدوي. الـStylist: الـBackend نفسه بيكمل **بقواعد Python** وبيتعرض "STYLE RULES" |
| الدولاب ناقص (مفيش علوي + سفلي أو فستان) | بيتعرف قبل أي طلب شبكة ويعرض "Add clothes" |
| الطقس مش متاح (`WeatherStatus.unavailable`) | بيكمل التنسيق من غيره |

## مش متغطي لسه (اقرأوها قبل التسليم)

- **كود الواجهة ما اتعملوش له Compile ولا تشغيل** (مفيش Flutter SDK عندي). اتأكدت إن كل الملفات بتتعمل لها Parse، وإن منطق الـDart (الموديلات، الطلب، الأخطاء، الـCubit) شغال في اختبارات بنسخ مبسطة من `dio` و`bloc`. شغلوا `flutter pub get && flutter analyze && flutter test` وصلحوا أي تفصيلة، وجربوا الشاشتين على موبايل وبحجمين على الأقل (الـAudit Tests الموجودة بتغطي ده).
- **Gemini ما اتنادى فعلياً** (مفيش مفتاح). اسم الموديل الافتراضي `gemini-3.8-flash`، راجعوه.
- **جودة التصنيف مش مقاسة.** جهزوا 50-100 صورة بتصنيف يدوي وقيسوا الدقة (فصل تقييم للتقرير). شارة "Edited" في الشاشة بتسهّل تعدّوا نسبة التصحيح.
- **الدولاب الابتدائي ناقص بنطلون:** أول تشغيل فيه 4 قطع (جاكيت وتيشيرت وبليزر وشنطة) من غير أي قطعة سفلية، فالـAI هيقول "Not enough pieces" لحد ما تضيفوا بنطلوناً (من Add Clothing وده بيجرّب مسار التحليل نفسه). مفيش في `assets/images` صورة بنطلون مناسبة عشان أضيفه كـSeed (صورة `wardrobe_pants.jpg` فيها بدلة كاملة)، ولو ضفتوا صورة هضيف القطعة في الـSeed (وتحدّثوا اختبار `sqlite_persistence` اللي بيعدّ 4 قطع). والتثبيتات القديمة محتاجة مسح بيانات التطبيق.
- **لسه ثابت في Home:** قسم Scheduled Ensembles والـPro Tip و"Curated For You" لما مفيش Outfits محفوظة (`MockHomeRepository`). وكمان محتوى شاشة Outfit Preferences والـMoodboard في Style Preferences، والمدينة الافتراضية في الـProfile لسه "Paris".
- **شاشات الدخول:** شاشة Verify Email بتقبل أي كود (Firebase بيبعت لينك مش كود)، وGoogle/Apple مش مربوطين. دي خارج الـAI وما لمستهاش.
- **الأمان:** `APP_TOKEN` حماية بسيطة. الأفضل التحقق من Firebase ID Token على السيرفر وعمل Rate Limit لكل مستخدم قبل ما تنشروا السيرفر.
- **الخصوصية:** الصور بتتبعت للسيرفر وGemini. في الـFree Tier جوجل ممكن تستخدم المحتوى لتحسين منتجاتها، فاذكروا ده في الـPrivacy Policy.
