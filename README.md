# 📍 Flutter GPS & Reverse Geocoding Demo

تطبيق فلاتر متكامل يستعرض كيفية الوصول إلى الموقع الجغرافي للمستخدم وتحويل الإحداثيات الرقمية إلى عنوان سكني واضح (اسم الشارع، المدينة، الدولة).

## 🌟 المميزات (Features)

- **جلب الموقع الحالي:** استخدام مكتبة `geolocator` للحصول على خطوط الطول والعرض بدقة عالية.
- **ترميز جغرافي عكسي (Reverse Geocoding):** تحويل الإحداثيات إلى عنوان مقروء باستخدام مكتبة `geocoding`.
- **نظام صلاحيات ذكي:** معالجة كاملة لطلب الإذن من المستخدم والتأكد من تفعيل خدمة الـ GPS.
- **واجهة مستخدم تفاعلية:** استخدام مؤشر تحميل (Loading Indicator) أثناء جلب البيانات لضمان تجربة مستخدم سلسة.

## 🛠 المتطلبات التقنية (Tech Stack)

- **Flutter SDK:** ^3.0.0
- **Geolocator:** لإدارة خدمات الموقع.
- **Geocoding:** لتحويل الإحداثيات إلى عناوين نصية.

## ⚙️ الإعدادات (Setup)

### 1. إعدادات الأندرويد (Android)
تأكد من إضافة الصلاحيات التالية في ملف `android/app/src/main/AndroidManifest.xml` خارج وسم `<application>`:

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
