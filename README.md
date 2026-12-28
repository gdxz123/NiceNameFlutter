<p align="center">
  <img src="project/nicename/android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png" width="96" alt="NiceName icon">
</p>
<h1 align="center">NiceName</h1>
<p align="center"><strong>Find an English name that feels like you.</strong></p>
<p align="center">
  <a href="https://play.google.com/store/apps/details?id=com.nicename.gd.nicename">Get it on Google Play</a> ·
  <a href="#run-on-android">Run locally</a> ·
  <a href="#project-guide">Project guide</a>
</p>

<p align="center">
  <img src="https://play-lh.googleusercontent.com/iBuVeZEzt07DkYrUvxbgESMUqpf36naSkZPSM8U062RGblHeul3cONg81P5RcDvpC8L4olJcC9QzXlrTkPjc2w=w540" width="30%" alt="NiceName app preview 1">
  <img src="https://play-lh.googleusercontent.com/NjyodLkLS-WXbdGzjyYFP2_ZClccPIv3gIYfZEfsqLZI_A_II-yT12R9-iRTfgu6kKt-9X8X9ygZjPscU0HuYg=w540" width="30%" alt="NiceName app preview 2">
  <img src="https://play-lh.googleusercontent.com/Ykdj2zxleNgtxZ0pSFQ_1HudvWe0tqhT6d1ZxFMSsuM2EbXsRyEuAVAMu-eNAVhl7OOxMw9XnAgECYlXb-hQb2U=w540" width="30%" alt="NiceName app preview 3">
</p>

Would you like a name that sounds **brave**, **kind** or **creative**? Pick two to five traits and NiceName will suggest English names from its built-in collection. Read about each name, listen to it aloud and see which one suits you.

### Explore the collection

- **Match by personality** — combine any of ten traits to narrow the suggestions.
- **Browse the NameBook** — explore 1,026 entries without taking the quiz.
- **Hear the pronunciation** — tap a name’s speaker button to use your device’s text-to-speech engine.

The interface has 14 locale files. Name descriptions come from separate datasets in Simplified and Traditional Chinese, Indonesian, Japanese, Korean and Spanish.

## Run on Android

Start with Flutter and Dart 3.4 or later in the Dart 3 series, Android SDK Platform 35 and a connected device or emulator. The dependency lockfile sets the Dart minimum.

```sh
cd project/nicename
flutter pub get
flutter run -t lib/main.dart
```

Debug builds use Google sample ads and require no release keystore. WeChat integration stays off unless you supply `WECHAT_APP_ID` and the relevant `WECHAT_NAME_ID` or `WECHAT_AVATAR_ID` using `--dart-define`. These values are compiled into the app. Use them only for public identifiers.

## Project guide

| To work on | Start here |
| --- | --- |
| App startup and localization | [lib/main.dart](project/nicename/lib/main.dart) |
| Trait selection and matching | [select.dart](project/nicename/lib/pl/select/select.dart) |
| Suggestions and pronunciation | [result](project/nicename/lib/pl/result) |
| NameBook and translations | [assets/data](project/nicename/assets/data) |
| Interface text | [lib/l10n](project/nicename/lib/l10n) |

For a quick smoke test, select two traits, open the results and play a pronunciation. Then open the NameBook and check both lists.

## Android releases

From `project/nicename`, copy [android/key.properties.example](project/nicename/android/key.properties.example) to `android/key.properties`. Fill in all four fields. Use an absolute keystore path with forward slashes, including on Windows. Keep the keystore outside the repository.

```sh
flutter build appbundle --release
flutter build apk --release
```

Without the local properties file, Gradle leaves release builds unsigned. Before distributing a fork, set your own application ID, review the privacy and WeChat links, and configure your own ads or remove the ad integration.

## Contributing

Include the device, Flutter version and reproduction steps with bug reports. For name corrections, include the locale, the current entry and a source for the proposed change.
