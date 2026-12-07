বাংলার বন্ধু (Bondhu Bangla) - Flutter starter project

গুরুত্বপূর্ণ:
এটি একটি প্রাথমিক Flutter UI প্রজেক্ট। হোম, বন্ধু, চ্যাট ও প্রোফাইলের নমুনা স্ক্রিন আছে।
এখনো Firebase লগইন, OTP, ছবি/ভিডিও আপলোড, বাস্তব Friend Request, লাইক/কমেন্ট বা লাইভ চ্যাট যুক্ত আছে 
তাই এই ZIP-টি সম্পূর্ণ প্রকাশযোগ্য সোশ্যাল নেটওয়ার্ক অ্যাপ নয়; এটি কাজ শুরু করার ভিত্তি।

যা লাগবে:
1) কম্পিউটারে Flutter SDK ও Android Studio ইনস্টল।
2) ZIP Extract করে BondhuBangla ফোল্ডার খুলুন।
3) টার্মিনালে চালান:
   flutter pub get
   flutter run
4) AAB বানাতে:
   flutter build appbundle

Play Store-এ প্রকাশের আগে:
- Firebase project ও google-services.json যুক্ত করতে হবে (যদি Firebase ব্যবহার করেন)।
- OTP/SMS, database, নিরাপদ user rules, ছবি/ভিডিও storage এবং privacy policy তৈরি/পরীক্ষা করতে হবে।
- App icon, screenshots, app signing ও Play Console-এর সব policy পূরণ করতে হবে।
- applicationId/package name চূড়ান্ত করতে হবে।

মোবাইল থেকে শুধু ZIP খুললেই AAB তৈরি হবে না; Flutter build করার জন্য Flutter/Android build environment দরকার।
arf