# বাংলার বন্ধু (Bondhu Bangla)

## ভূমিকা

এটি একটি প্রাথমিক **Flutter starter UI project**। হোম, বন্ধু, চ্যাট ও প্রোফাইলের নমুনা স্ক্রিন রয়েছে।

## গুরুত্বপূর্ণ সীমা

এই প্রকল্পে এখনো বাস্তব Firebase login, OTP, image/video upload, friend request, like/comment বা live chat যুক্ত নেই। এটি প্রকাশযোগ্য সম্পূর্ণ social network app নয়; এটি শুরু করার ভিত্তি।

## কম্পিউটারে চালানো

1. Flutter SDK ও Android Studio ইনস্টল করুন।
2. রিপোজিটরি ক্লোন করে প্রজেক্ট ফোল্ডারে যান।
3. চালান:

```bash
flutter pub get
flutter run
```

## Android App Bundle তৈরি

```bash
flutter build appbundle
```

ফাইল পাবেন:

```text
build/app/outputs/bundle/release/app-release.aab
```

## Play Store প্রকাশের আগে

- Firebase project ও `google-services.json` যোগ করুন, যদি Firebase ব্যবহার করেন।
- OTP/SMS, database, নিরাপদ user rules, image/video storage ও privacy policy তৈরি ও পরীক্ষা করুন।
- App icon, screenshots, app signing ও Play Console-এর প্রয়োজনীয় policy সম্পন্ন করুন।
- `android/app/build.gradle.kts`-এর `applicationId` এবং package name চূড়ান্ত করুন।

মোবাইল থেকে রিপোজিটরি বা ZIP খুললেই Android App Bundle তৈরি হবে না। Flutter ও Android build environment থাকতে হবে।
