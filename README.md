# Yemen Prayer Times 🕌

تطبيق **Flutter** لعرض أوقات الصلاة الدقيقة واتجاه القبلة في اليمن.

A **Flutter** application that provides accurate prayer times and qibla direction for Yemen.

---

## 📱 نظرة عامة | Overview

يهدف هذا التطبيق إلى تزويد المستخدمين في اليمن بأوقات الصلاة الخمس بدقة بناءً على
موقعهم الجغرافي، مع دعم اتجاه القبلة والتنبيهات المحلية لكل صلاة.

This app aims to provide users in Yemen with accurate five daily prayer times based on
their geographic location, along with qibla direction support and local notifications
for each prayer.

- **Application name:** Yemen Prayer Times
- **Application ID:** `com.yemen.prayertimes`

## ✨ المميزات المخطط لها | Planned Features

- 🕌 حساب أوقات الصلاة الخمس باستخدام مكتبة `adhan`.
- 📍 تحديد الموقع تلقائياً عبر `geolocator`.
- 🧭 عرض اتجاه القبلة باستخدام `flutter_qiblah`.
- 🔔 تنبيهات محلية لمواقيت الصلاة عبر `flutter_local_notifications`.
- 🌍 دعم المناطق الزمنية باستخدام `timezone`.
- 💾 حفظ التفضيلات محلياً عبر `shared_preferences`.

## 🗂️ هيكل المشروع | Project Structure

```
lib/
├── main.dart                 # نقطة الدخول والشاشة المؤقتة
├── core/                     # العناصر المشتركة
│   ├── constants/            # الثوابت العامة للتطبيق
│   ├── theme/                # إعدادات الثيم
│   └── utils/                # أدوات مساعدة
├── data/                     # طبقة البيانات
│   ├── models/               # نماذج البيانات
│   ├── services/             # الخدمات (موقع، أوقات، تنبيهات)
│   └── repositories/         # المستودعات
└── presentation/             # طبقة الواجهة
    ├── screens/              # الشاشات
    ├── widgets/              # العناصر القابلة لإعادة الاستخدام
    └── providers/            # إدارة الحالة (Provider)
```

## 📦 الحزم المستخدمة | Dependencies

| الحزمة | الاستخدام |
|--------|-----------|
| `adhan` | حساب أوقات الصلاة |
| `provider` | إدارة الحالة |
| `geolocator` | خدمات الموقع |
| `shared_preferences` | التخزين المحلي |
| `flutter_local_notifications` | التنبيهات المحلية |
| `intl` | تنسيق التاريخ والوقت |
| `flutter_qiblah` | اتجاه القبلة |
| `timezone` | المناطق الزمنية |

## 🚀 البدء | Getting Started

```bash
# تثبيت الحزم
flutter pub get

# تشغيل التطبيق
flutter run
```

## 🛠️ متطلبات البيئة | Requirements

- Flutter SDK 3.35.x
- Dart SDK 3.9.x

## 📄 الترخيص | License

هذا المشروع قيد التطوير. This project is currently under development.
