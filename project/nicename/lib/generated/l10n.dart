// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `NiceName`
  String get mainTitle {
    return Intl.message(
      'NiceName',
      name: 'mainTitle',
      desc: '',
      args: [],
    );
  }

  /// `Characters`
  String get selectTitle {
    return Intl.message(
      'Characters',
      name: 'selectTitle',
      desc: '',
      args: [],
    );
  }

  /// `Please select 2-5 character your wish`
  String get selectTipText {
    return Intl.message(
      'Please select 2-5 character your wish',
      name: 'selectTipText',
      desc: '',
      args: [],
    );
  }

  /// `Submit`
  String get selectSubmit {
    return Intl.message(
      'Submit',
      name: 'selectSubmit',
      desc: '',
      args: [],
    );
  }

  /// `Sorry, We didn't get a nice name!`
  String get selectErrorTip {
    return Intl.message(
      'Sorry, We didn\'t get a nice name!',
      name: 'selectErrorTip',
      desc: '',
      args: [],
    );
  }

  /// `Please select 2-5 characters`
  String get selectNoEnoughTip {
    return Intl.message(
      'Please select 2-5 characters',
      name: 'selectNoEnoughTip',
      desc: '',
      args: [],
    );
  }

  /// `A maximum of five options can be selected`
  String get selectMaxTip {
    return Intl.message(
      'A maximum of five options can be selected',
      name: 'selectMaxTip',
      desc: '',
      args: [],
    );
  }

  /// `Thinking for you`
  String get selectThinking {
    return Intl.message(
      'Thinking for you',
      name: 'selectThinking',
      desc: '',
      args: [],
    );
  }

  /// `Elegant`
  String get elegant {
    return Intl.message(
      'Elegant',
      name: 'elegant',
      desc: '',
      args: [],
    );
  }

  /// `Sport`
  String get sport {
    return Intl.message(
      'Sport',
      name: 'sport',
      desc: '',
      args: [],
    );
  }

  /// `Brave`
  String get brave {
    return Intl.message(
      'Brave',
      name: 'brave',
      desc: '',
      args: [],
    );
  }

  /// `Kind`
  String get kind {
    return Intl.message(
      'Kind',
      name: 'kind',
      desc: '',
      args: [],
    );
  }

  /// `Beauty`
  String get beauty {
    return Intl.message(
      'Beauty',
      name: 'beauty',
      desc: '',
      args: [],
    );
  }

  /// `Confident`
  String get confident {
    return Intl.message(
      'Confident',
      name: 'confident',
      desc: '',
      args: [],
    );
  }

  /// `Honest`
  String get honest {
    return Intl.message(
      'Honest',
      name: 'honest',
      desc: '',
      args: [],
    );
  }

  /// `Clever`
  String get clever {
    return Intl.message(
      'Clever',
      name: 'clever',
      desc: '',
      args: [],
    );
  }

  /// `Creative`
  String get creative {
    return Intl.message(
      'Creative',
      name: 'creative',
      desc: '',
      args: [],
    );
  }

  /// `Hopeful`
  String get hopeful {
    return Intl.message(
      'Hopeful',
      name: 'hopeful',
      desc: '',
      args: [],
    );
  }

  /// `Results`
  String get resultTitle {
    return Intl.message(
      'Results',
      name: 'resultTitle',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get resultName {
    return Intl.message(
      'Name',
      name: 'resultName',
      desc: '',
      args: [],
    );
  }

  /// `Origin`
  String get resultOrigin {
    return Intl.message(
      'Origin',
      name: 'resultOrigin',
      desc: '',
      args: [],
    );
  }

  /// `Moral`
  String get resultMean {
    return Intl.message(
      'Moral',
      name: 'resultMean',
      desc: '',
      args: [],
    );
  }

  /// `Celebrity`
  String get resultFamous {
    return Intl.message(
      'Celebrity',
      name: 'resultFamous',
      desc: '',
      args: [],
    );
  }

  /// `NameBook`
  String get bookTitle {
    return Intl.message(
      'NameBook',
      name: 'bookTitle',
      desc: '',
      args: [],
    );
  }

  /// `Man`
  String get bookMan {
    return Intl.message(
      'Man',
      name: 'bookMan',
      desc: '',
      args: [],
    );
  }

  /// `Female`
  String get bookFemale {
    return Intl.message(
      'Female',
      name: 'bookFemale',
      desc: '',
      args: [],
    );
  }

  /// `Private`
  String get privateSubTitle {
    return Intl.message(
      'Private',
      name: 'privateSubTitle',
      desc: '',
      args: [],
    );
  }

  /// `Private`
  String get privateTitle {
    return Intl.message(
      'Private',
      name: 'privateTitle',
      desc: '',
      args: [],
    );
  }

  /// `Agree`
  String get agree {
    return Intl.message(
      'Agree',
      name: 'agree',
      desc: '',
      args: [],
    );
  }

  /// `Disagree`
  String get disagree {
    return Intl.message(
      'Disagree',
      name: 'disagree',
      desc: '',
      args: [],
    );
  }

  /// `Setting`
  String get appSetting {
    return Intl.message(
      'Setting',
      name: 'appSetting',
      desc: '',
      args: [],
    );
  }

  /// `version:%s`
  String get version {
    return Intl.message(
      'version:%s',
      name: 'version',
      desc: '',
      args: [],
    );
  }

  /// `Clean Cache`
  String get clearCache {
    return Intl.message(
      'Clean Cache',
      name: 'clearCache',
      desc: '',
      args: [],
    );
  }

  /// `Clear successes`
  String get clearSuccess {
    return Intl.message(
      'Clear successes',
      name: 'clearSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Do not have Wechat`
  String get shareNotWX {
    return Intl.message(
      'Do not have Wechat',
      name: 'shareNotWX',
      desc: '',
      args: [],
    );
  }

  /// `sure`
  String get sure {
    return Intl.message(
      'sure',
      name: 'sure',
      desc: '',
      args: [],
    );
  }

  /// `Dear customer, thank you for trusting and using the NiceName APP！\n\nNiceName attaches great importance to user rights and privacy policies, and has updated the privacy policy in strict accordance with the requirements of relevant laws and regulations. We hereby explain to you as follows:\nPlease carefully read and fully understand the relevant terms, among which the key terms have been marked in bold for you, so that you can understand your rights. If you click "agree", it means that you have carefully read and agreed to this privacy policy, and will do your best to protect your legitimate rights and interests and continue to provide you with high-quality products and services. If you click "disagree", you may no longer be able to use our products and services.`
  String get privateContent {
    return Intl.message(
      'Dear customer, thank you for trusting and using the NiceName APP！\n\nNiceName attaches great importance to user rights and privacy policies, and has updated the privacy policy in strict accordance with the requirements of relevant laws and regulations. We hereby explain to you as follows:\nPlease carefully read and fully understand the relevant terms, among which the key terms have been marked in bold for you, so that you can understand your rights. If you click "agree", it means that you have carefully read and agreed to this privacy policy, and will do your best to protect your legitimate rights and interests and continue to provide you with high-quality products and services. If you click "disagree", you may no longer be able to use our products and services.',
      name: 'privateContent',
      desc: '',
      args: [],
    );
  }

  /// `Share to wechat friends`
  String get shareToFriends {
    return Intl.message(
      'Share to wechat friends',
      name: 'shareToFriends',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
      Locale.fromSubtags(languageCode: 'de'),
      Locale.fromSubtags(languageCode: 'es'),
      Locale.fromSubtags(languageCode: 'fr'),
      Locale.fromSubtags(languageCode: 'id'),
      Locale.fromSubtags(languageCode: 'it'),
      Locale.fromSubtags(languageCode: 'ja'),
      Locale.fromSubtags(languageCode: 'ko'),
      Locale.fromSubtags(languageCode: 'pt'),
      Locale.fromSubtags(languageCode: 'vi'),
      Locale.fromSubtags(languageCode: 'zh', countryCode: 'CN'),
      Locale.fromSubtags(languageCode: 'zh', countryCode: 'HK'),
      Locale.fromSubtags(languageCode: 'zh', countryCode: 'TW'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
