# Lions Club Pro

Professional Lions Club software — first club: **Lions Club Gwalior Maitri**.  
Architecture is multi-club ready (commercial).

## Stack
Flutter · Mac / Android / Windows

## V1 Foundation includes
- Role-based entry (President, Secretary, Treasurer, VPs, Board, Member…)
- 14 modules from your spec (Dashboard → AI → Officers)
- Module hubs ready to expand into ~40–50 screens one-by-one
- Lions purple & gold theme

## Run
```bash
cd /Users/raghuwansh/lions_club_pro
flutter pub get
flutter run -d macos
```

## Firebase backend (v2)
- Project: `lions-club-pro` (account: `yankees.res@gmail.com`)
- Clean architecture: `lib/core`, `lib/domain`, `lib/data`, `lib/presentation`
- Firebase Auth (email/password), Cloud Firestore, Firebase Storage, Firestore + Storage rules
- Platform config: `lib/firebase_options.dart`, `android/app/google-services.json`, `macos/Runner/GoogleService-Info.plist`, `web/`
- Deployed rules: `firebase deploy --only firestore:rules,firestore:indexes`

One-time console steps (cannot be automated without billing UI):
1. https://console.firebase.google.com/project/lions-club-pro/authentication → Get started → Sign-in method → Email/Password → Enable.
2. Enable billing for `lions-club-pro`, then https://console.firebase.google.com/project/lions-club-pro/storage → Get started (creates the default bucket).
3. Register the first account in the app, then in Firestore `users/{uid}` set `role: "clubAdmin"`. After that roles can be changed from Settings → Role & access management.

## Legacy V1 foundation (kept for reference)
Build real screens in order, e.g.:
1. Member list + profile + add/edit
2. Birthday / Anniversary WhatsApp
3. Meetings + attendance + MOM
4. Accounts / dues
5. Cloud backup + push + AI
