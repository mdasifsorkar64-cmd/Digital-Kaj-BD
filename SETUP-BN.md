# সেটআপ ও প্রথম চালু করার নির্দেশনা

## 1. GitHub Pages চালু করুন
1. রিপোজিটরি খুলুন: https://github.com/mdasifsorkar64-cmd/Digital-Kaj-BD
2. Settings → Pages খুলুন।
3. Build and deployment → Source থেকে **GitHub Actions** নির্বাচন করুন।
4. Actions → Deploy Digital Kaj BD to GitHub Pages খুলে **Run workflow** চাপুন (অথবা পরবর্তী push-এর অপেক্ষা করুন)।
5. Deploy সফল হলে Actions run-এর deployment URL-এ সাইট খুলবে।

## 2. Supabase Auth redirect URL
সাইটের চূড়ান্ত URL পাওয়ার পর Supabase Dashboard → Authentication → URL Configuration-এ:
- Site URL হিসেবে চূড়ান্ত সাইট URL দিন।
- Redirect URLs-এ একই URL এবং প্রয়োজনে /** path pattern যোগ করুন।
- ইমেইল confirmation চালু থাকলে ব্যবহারকারীকে ইমেইল যাচাই করতে হবে।

## 3. মালিকের প্রথম Admin অ্যাকাউন্ট
1. সাইটে গিয়ে মালিকের নিজের ইমেইল দিয়ে স্বাভাবিক Sign up করুন।
2. ইমেইল confirmation চালু থাকলে ইমেইল যাচাই করে লগইন করুন।
3. Supabase SQL Editor-এ এই রিপোজিটরির supabase/setup-first-admin.sql ফাইলের SQL কপি করুন।
4. YOUR_OWNER_EMAIL_HERE-এর জায়গায় নিজের নিবন্ধিত ইমেইল লিখে Run করুন।
5. সাইটে লগআউট করে আবার লগইন করলে Admin নেভিগেশন দেখা যাবে।

**সতর্কতা:** এই SQL শুধু মালিকের অ্যাকাউন্টের জন্য একবার চালাবেন। অন্য কাউকে Admin করবেন না। কোনো service-role/secret key ওয়েবসাইটে দেবেন না।

## 4. বর্তমান সীমা
- অর্ডার ও ডিজাইনার আবেদন ডেটাবেসে জমা হয়।
- Admin ডিজাইনার আবেদন অনুমোদন/প্রত্যাখ্যান করতে এবং অর্ডারে ডিজাইনার বরাদ্দ দিতে পারে।
- অর্ডারের অবস্থা ও অর্ডার-ভিত্তিক বার্তা ব্যবহার করা যায়।
- bKash/Nagad/Rocket payment gateway, escrow, automatic commission settlement এবং designer payout এখনো তৈরি হয়নি। যাচাইকৃত পেমেন্ট ব্যবস্থা না হওয়া পর্যন্ত গ্রাহকের কাছ থেকে সাইটের মাধ্যমে টাকা নেবেন না।
