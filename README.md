# Flutter الدرس 6 — Text, theme and RTL · النصوص والثيم والعربي

المشروع ده هو نهاية الدرس السادس: `Text` و `TextStyle`، والثيم مرة واحدة بـ `ThemeData` و `textTheme`، والوضع الغامق، والخط العربي، والعربي و RTL بـ `Directionality` و `start/end`.

صفحة الدرس على الموقع: https://mobile-app-a-to-z.pages.dev/flutter-6/
القناة على يوتيوب: https://www.youtube.com/@MobileAppAtoZ

## اللي في المشروع

```
lib/
├── main.dart                       MaterialApp: theme / darkTheme / themeMode / locale / RTL
├── theme/app_theme.dart            الثيم مرة واحدة (ColorScheme.fromSeed + textTheme + Cairo + أزرار)
└── screens/theme_demo_page.dart    عنوان ونص ووصف من textTheme، وسهم بيتبع الاتجاه، وزرارين
assets/fonts/Cairo.ttf              الخط العربي
assets/fonts/OFL.txt                ترخيص الخط (SIL Open Font License)
```

- كل النصوص بتاخد شكلها من `Theme.of(context).textTheme` (`displayLarge`، `titleMedium`، `bodySmall`)، مفيش مقاس مكتوب بالإيد.
- `ColorScheme.fromSeed` بلون واحد، والوضع الغامق من نفس الدالة بـ `brightness: Brightness.dark`.
- العربي: `locale: Locale('ar')` و `supportedLocales` و `localizationsDelegates`، والاتجاه `TextDirection.rtl` من `builder`.
- `EdgeInsetsDirectional.only(start:, end:)` و `AlignmentDirectional.centerStart` بدل `left` و `right`، والسهم بيتقلب مع اللغة.

## المتطلبات

- Flutter SDK (Flutter 3.50.2 / Dart 3.14.2).
- Chrome للتشغيل من غير محاكي.

## التشغيل

```bash
flutter pub get
flutter run -d chrome
```

الاختبار والبناء:

```bash
flutter test
flutter build web
```

## جرّب بنفسك (تاسك الدرس)

1. اعمل شاشة فيها عنوان ونص ووصف، وكلهم بياخدوا شكلهم من `textTheme` مش من مقاسات مكتوبة بالإيد.
2. ظبط الثيم مرة واحدة: لون أساسي بـ `ColorScheme.fromSeed`، وخط عربي بـ `fontFamily` و `fontFamilyFallback`.
3. فعّل الوضع الغامق بـ `darkTheme` و `themeMode`، وجرّب تبدّل بينهم.
4. شغّل الشاشة بالعربي: `locale` و `supportedLocales` و `localizationsDelegates`، والاتجاه `TextDirection.rtl`.
5. استبدل كل `left` و `right` بـ `start` و `end`، وتأكد إن الأيقونات الاتجاهية بتتقلب.
6. جرّب أربع تجارب قبل التسليم: عربي وإنجليزي، فاتح وغامق، وكبّر حجم النص من إعدادات الجهاز.

## ملاحظات

- الخط: المشروع فيه Cairo كملف متغير (variable font) من مستودع Google Fonts، وترخيصه OFL في نفس المجلد.
- `letterSpacing` الكتير بيكسر وصلات الحروف العربية، فخليها صفر أو بسيطة جدًا.
- `textAlign: TextAlign.right` لوحدها مش عربي: بتظبط النص بس، مش ترتيب العناصر ولا الأسهم. استخدم `TextAlign.start`.

## النسخة والاستيراد

- المشروع اتعمل واتجرب على **Flutter 3.50.2** و **Dart 3.14.2** (`flutter analyze` و `flutter test` و `flutter build web` كلهم نضاف).
- الاستيراد هنا `package:material_ui/material_ui.dart`، وده اللي `flutter create` بيولّده في Flutter 3.50 (اتفصل عن `package:flutter/material.dart` اللي بقى deprecated).
- لو نسخة فلتر عندك أقدم (قبل 3.47) استبدل الاستيراد بـ `package:flutter/material.dart`، وشيل `material_ui` من `pubspec.yaml`.
