import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:isco_bus/core/localization/app_strings.dart';

class AppLocalizations {
  const AppLocalizations(this.locale);

  final Locale locale;

  static const Locale english = Locale('en', 'US');
  static const Locale arabic = Locale('ar', 'EG');

  static const List<Locale> supportedLocales = [english, arabic];

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = [
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  static Locale localeResolutionCallback(
    Locale? locale,
    Iterable<Locale> supported,
  ) {
    if (locale == null) return english;
    for (final supportedLocale in supported) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return supportedLocale;
      }
    }
    return english;
  }

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  String tr(String key, [Map<String, String>? args]) {
    final table =
        appTranslations[locale.languageCode] ?? appTranslations['en']!;
    var value = table[key] ?? appTranslations['en']![key] ?? key;
    if (args != null) {
      args.forEach((name, replacement) {
        value = value.replaceAll('{$name}', replacement);
      });
    }
    return value;
  }

  String get resetNewTitle => tr('resetNewTitle');
  String get passwordRule => tr('passwordRule');
  String get passwordMismatch => tr('passwordMismatch');
  String get accountCreated => tr('accountCreated');
  String get accountCreatedSub => tr('accountCreatedSub');
  String get goHome => tr('goHome');
  String get notificationsTitle => tr('notificationsTitle');
  String get emptyList => tr('emptyList');
  String get balance => tr('balance');
  String get transactions => tr('transactions');
  String get totalCashback => tr('totalCashback');
  String get cashbackHint => tr('cashbackHint');
  String get cityField => tr('cityField');
  String get universityField => tr('universityField');
  String get pickupPoint => tr('pickupPoint');
  String get sendRequest => tr('sendRequest');
  String get requiredField => tr('requiredField');
  String get requestSent => tr('requestSent');
  String get requestSentSub => tr('requestSentSub');
  String get rideDetails => tr('rideDetails');
  String get showQr => tr('showQr');
  String get checkoutTitle => tr('checkoutTitle');
  String get seatLabel => tr('seatLabel');
  String get payWallet => tr('payWallet');
  String get payCard => tr('payCard');
  String get payCash => tr('payCash');
  String get payNow => tr('payNow');
  String get paymentDone => tr('paymentDone');
  String get paymentDoneSub => tr('paymentDoneSub');
  String get selectSeatFirst => tr('selectSeatFirst');
  String get faqQ1 => tr('faqQ1');
  String get faqA1 => tr('faqA1');
  String get faqQ2 => tr('faqQ2');
  String get faqA2 => tr('faqA2');
  String get faqQ3 => tr('faqQ3');
  String get faqA3 => tr('faqA3');
  String get phoneLabel => tr('phoneLabel');
  String get websiteLabel => tr('websiteLabel');
  String get copied => tr('copied');
  String get supervisorTitle => tr('supervisorTitle');
  String get scannedCount => tr('scannedCount');
  String get loginAsSupervisor => tr('loginAsSupervisor');
  String get invalidQr => tr('invalidQr');
  String get alreadyScanned => tr('alreadyScanned');
  String get scanQrAction => tr('scanQrAction');
  String get cameraError => tr('cameraError');
  String get notSubscribed => tr('notSubscribed');
  String get requestTomorrow => tr('requestTomorrow');
  String get subscribeActive => tr('subscribeActive');
  String get enterFullCode => tr('enterFullCode');
  String get resend => tr('resend');

  String get userNameRequired => tr('userNameRequired');
  String get genderRequired => tr('genderRequired');
  String get cardImageRequired => tr('cardImageRequired');
  String get savedProfile => tr('savedProfile');
  String get passwordNeedsServer => tr('passwordNeedsServer');
  String get saveFailed => tr('saveFailed');
  String socialUnavailable(String p) => tr('socialUnavailable', {'p': p});

  String get noPackages => tr('noPackages');
  String get endDate => tr('endDate');

  String get passengerNotSubscribed => tr('passengerNotSubscribed');

  bool get isArabic => locale.languageCode == 'ar';

  String accountTypeLabel(String type) {
    switch (type) {
      case 'Student':
        return student;
      case 'Doctor University':
        return doctorUniversity;
      case 'Company':
        return company;
      case 'Supervisor':
        return supervisorTitle;
      default:
        return type;
    }
  }

  List<String> get academicYearItems => [
        yearFirst,
        yearSecond,
        yearThird,
        yearFourth,
        yearFifth,
        yearPostgraduate,
      ];

  List<String> lineItems({int count = 5}) => [
        for (var i = 1; i <= count; i++) lineN(i.toString()),
      ];

  List<String> get universityItems => [
        uniMenoufia,
        uniCairo,
        uniAinShams,
        uniAlexandria,
        uniMansoura,
        uniTanta,
        uniZagazig,
      ];

  List<String> get facultyItems => [
        facComputers,
        facEngineering,
        facMedicine,
        facDentistry,
        facPharmacy,
        facScience,
        facCommerce,
        facLaw,
        facArts,
        facEducation,
        facAgriculture,
        facNursing,
        facPhysicalEducation,
        facVeterinary,
        facMassCommunication,
        facLanguages,
        facTourism,
        facFineArts,
        facAppliedArts,
        facSpecificEducation,
      ];

  List<String> get cityItems => [
        cityCairo,
        cityGiza,
        cityAlexandria,
        cityTanta,
        cityMenoufia,
        cityMansoura,
        cityZagazig,
        cityIsmailia,
        citySuez,
        cityPortSaid,
      ];

  List<String> get streetItems => [
        streetGeish,
        streetBahr,
        streetSaadZaghloul,
        streetGalaa,
        streetNasr,
        streetUniversity,
        streetMain,
      ];

  String get appTitle => tr('appTitle');
  String get home => tr('home');
  String get driveMap => tr('driveMap');
  String get requestLine => tr('requestLine');
  String get myQrCode => tr('myQrCode');
  String get myPackages => tr('myPackages');
  String get trips => tr('trips');
  String get myWallet => tr('myWallet');
  String get cashback => tr('cashback');
  String get requestCity => tr('requestCity');
  String get changeLanguage => tr('changeLanguage');
  String get faqs => tr('faqs');
  String get callUs => tr('callUs');
  String get callAndWhatsapp => tr('callAndWhatsapp');
  String get light => tr('light');
  String get dark => tr('dark');
  String get student => tr('student');
  String get language => tr('language');
  String get selectLanguage => tr('selectLanguage');
  String get englishUs => tr('englishUs');
  String get arabicEg => tr('arabicEg');
  String get select => tr('select');
  String get previous => tr('previous');
  String get skip => tr('skip');
  String get getStarted => tr('getStarted');
  String get next => tr('next');
  String get onboarding1Title => tr('onboarding1Title');
  String get onboarding1SecondTitle => tr('onboarding1SecondTitle');
  String get onboarding1Highlight => tr('onboarding1Highlight');
  String get onboarding1Description => tr('onboarding1Description');
  String get onboarding2Title => tr('onboarding2Title');
  String get onboarding2SecondTitle => tr('onboarding2SecondTitle');
  String get onboarding2Highlight => tr('onboarding2Highlight');
  String get onboarding2Description => tr('onboarding2Description');
  String get onboarding3Title => tr('onboarding3Title');
  String get onboarding3SecondTitle => tr('onboarding3SecondTitle');
  String get onboarding3Highlight => tr('onboarding3Highlight');
  String get onboarding3Description => tr('onboarding3Description');
  String get discoverDreamTrips => tr('discoverDreamTrips');
  String get journeysTagline => tr('journeysTagline');
  String get login => tr('login');
  String get register => tr('register');
  String get chooseAccountType => tr('chooseAccountType');
  String get journeysTaglineShort => tr('journeysTaglineShort');
  String get doctorUniversity => tr('doctorUniversity');
  String get company => tr('company');
  String get loginHere => tr('loginHere');
  String get welcomeBack => tr('welcomeBack');
  String get enterEmailUsernamePhone => tr('enterEmailUsernamePhone');
  String get pleaseEnterEmailUsernamePhone =>
      tr('pleaseEnterEmailUsernamePhone');
  String get enterValidEmailUsernamePhone =>
      tr('enterValidEmailUsernamePhone');
  String get enterYourPassword => tr('enterYourPassword');
  String get passwordRequired => tr('passwordRequired');
  String get passwordMustBe8 => tr('passwordMustBe8');
  String get forgotPassword => tr('forgotPassword');
  String get signIn => tr('signIn');
  String get createNewAccount => tr('createNewAccount');
  String get orContinueWith => tr('orContinueWith');
  String get createAccount => tr('createAccount');
  String get createAccountSubtitlePrefix => tr('createAccountSubtitlePrefix');
  String get createAccountSubtitleSuffix => tr('createAccountSubtitleSuffix');
  String get userName => tr('userName');
  String get email => tr('email');
  String get emailRequired => tr('emailRequired');
  String get enterValidEmail => tr('enterValidEmail');
  String get phoneNumber => tr('phoneNumber');
  String get phoneRequired => tr('phoneRequired');
  String get enterValidPhone => tr('enterValidPhone');
  String get password => tr('password');
  String get confirmPassword => tr('confirmPassword');
  String get confirmPasswordRequired => tr('confirmPasswordRequired');
  String get passwordsDoNotMatch => tr('passwordsDoNotMatch');
  String get alreadyHaveAccount => tr('alreadyHaveAccount');
  String get completeRegistration => tr('completeRegistration');
  String get completeRegistrationHint => tr('completeRegistrationHint');
  String get university => tr('university');
  String get enterUniversity => tr('enterUniversity');
  String get pleaseSelectUniversity => tr('pleaseSelectUniversity');
  String get faculty => tr('faculty');
  String get enterFaculty => tr('enterFaculty');
  String get pleaseSelectFaculty => tr('pleaseSelectFaculty');
  String get academicYear => tr('academicYear');
  String get enterAcademicYear => tr('enterAcademicYear');
  String get pleaseSelectAcademicYear => tr('pleaseSelectAcademicYear');
  String get city => tr('city');
  String get enterCity => tr('enterCity');
  String get pleaseSelectCity => tr('pleaseSelectCity');
  String get line => tr('line');
  String get enterLine => tr('enterLine');
  String get pleaseSelectLine => tr('pleaseSelectLine');
  String get street => tr('street');
  String get enterStreet => tr('enterStreet');
  String get pleaseSelectStreet => tr('pleaseSelectStreet');
  String get gender => tr('gender');
  String get male => tr('male');
  String get female => tr('female');
  String get companyName => tr('companyName');
  String get enterCompanyName => tr('enterCompanyName');
  String get companyHeadquarters => tr('companyHeadquarters');
  String get enterCompanyHeadquarters => tr('enterCompanyHeadquarters');
  String get addressInDetail => tr('addressInDetail');
  String get enterAddressInDetail => tr('enterAddressInDetail');
  String get imageOfTheCard => tr('imageOfTheCard');
  String get upload => tr('upload');
  String get forgotPasswordTitle => tr('forgotPasswordTitle');
  String get forgotPasswordHint => tr('forgotPasswordHint');
  String get resetPassword => tr('resetPassword');
  String get checkYourEmail => tr('checkYourEmail');
  String get passwordRecoverySent => tr('passwordRecoverySent');
  String get agreePrefix => tr('agreePrefix');
  String get terms => tr('terms');
  String get and => tr('and');
  String get privacyPolicy => tr('privacyPolicy');
  String otpCheckEmail(String email) => tr('otpCheckEmail', {'email': email});
  String get otpVerification => tr('otpVerification');
  String get otpCode => tr('otpCode');
  String get verify => tr('verify');
  String get resendCodeTo => tr('resendCodeTo');
  String get homeHeadline => tr('homeHeadline');
  String get areYouGoingToday => tr('areYouGoingToday');
  String get noSubscribe => tr('noSubscribe');
  String get subscribeNull => tr('subscribeNull');
  String get subscribeNow => tr('subscribeNow');
  String get pickup => tr('pickup');
  String get destination => tr('destination');
  String get profileSettings => tr('profileSettings');
  String get myRide => tr('myRide');
  String get seeAll => tr('seeAll');
  String get rideId => tr('rideId');
  String rideIdValue(String id) => tr('rideIdValue', {'id': id});
  String get inComplete => tr('inComplete');
  String get isComplete => tr('isComplete');
  String get profile => tr('profile');
  String get personalData => tr('personalData');
  String get personalDate => tr('personalDate');
  String get revewAccount => tr('revewAccount');
  String get settings => tr('settings');
  String get support => tr('support');
  String get helpCenter => tr('helpCenter');
  String get accountDelete => tr('accountDelete');
  String get logout => tr('logout');
  String get deleteAccount => tr('deleteAccount');
  String get deleteAccountMessage => tr('deleteAccountMessage');
  String get deleteReasonUnused => tr('deleteReasonUnused');
  String get deleteReasonExpensive => tr('deleteReasonExpensive');
  String get deleteReasonPhone => tr('deleteReasonPhone');
  String get deleteReasonConfused => tr('deleteReasonConfused');
  String get deleteReasonCity => tr('deleteReasonCity');
  String get other => tr('other');
  String get delete => tr('delete');
  String get areYouSure => tr('areYouSure');
  String get areYouSureDeleteAccount => tr('areYouSureDeleteAccount');
  String get back => tr('back');
  String get yes => tr('yes');
  String get signOut => tr('signOut');
  String get wantToLogOut => tr('wantToLogOut');
  String get cancel => tr('cancel');
  String get logOut => tr('logOut');
  String get profileSection => tr('profileSection');
  String get pushNotification => tr('pushNotification');
  String get location => tr('location');
  String get otherSection => tr('otherSection');
  String get aboutIscobus => tr('aboutIscobus');
  String get aboutIscobusContent => tr('aboutIscobusContent');
  String get privacyPolicyContent => tr('privacyPolicyContent');
  String get termsAndConditions => tr('termsAndConditions');
  String get termsAndConditionsContent => tr('termsAndConditionsContent');
  String get fullName => tr('fullName');
  String get dateOfBirth => tr('dateOfBirth');
  String get phone => tr('phone');
  String get changePassword => tr('changePassword');
  String get currentPassword => tr('currentPassword');
  String get newPassword => tr('newPassword');
  String get save => tr('save');
  String get helpGreeting => tr('helpGreeting');
  String get search => tr('search');
  String get helpGeneral => tr('helpGeneral');
  String get helpGeneralSubtitle => tr('helpGeneralSubtitle');
  String get helpPackages => tr('helpPackages');
  String get helpPackagesSubtitle => tr('helpPackagesSubtitle');
  String get helpWallet => tr('helpWallet');
  String get helpWalletSubtitle => tr('helpWalletSubtitle');
  String get helpAgents => tr('helpAgents');
  String get helpAgentsSubtitle => tr('helpAgentsSubtitle');
  String totalRide(String count) => tr('totalRide', {'count': count});
  String timeOut(String count) => tr('timeOut', {'count': count});
  String get today => tr('today');
  String get yearFirst => tr('yearFirst');
  String get yearSecond => tr('yearSecond');
  String get yearThird => tr('yearThird');
  String get yearFourth => tr('yearFourth');
  String get yearFifth => tr('yearFifth');
  String get yearPostgraduate => tr('yearPostgraduate');
  String lineN(String n) => tr('lineN', {'n': n});
  String get uniMenoufia => tr('uniMenoufia');
  String get uniCairo => tr('uniCairo');
  String get uniAinShams => tr('uniAinShams');
  String get uniAlexandria => tr('uniAlexandria');
  String get uniMansoura => tr('uniMansoura');
  String get uniTanta => tr('uniTanta');
  String get uniZagazig => tr('uniZagazig');
  String get facComputers => tr('facComputers');
  String get facEngineering => tr('facEngineering');
  String get facMedicine => tr('facMedicine');
  String get facDentistry => tr('facDentistry');
  String get facPharmacy => tr('facPharmacy');
  String get facScience => tr('facScience');
  String get facCommerce => tr('facCommerce');
  String get facLaw => tr('facLaw');
  String get facArts => tr('facArts');
  String get facEducation => tr('facEducation');
  String get facAgriculture => tr('facAgriculture');
  String get facNursing => tr('facNursing');
  String get facPhysicalEducation => tr('facPhysicalEducation');
  String get facVeterinary => tr('facVeterinary');
  String get facMassCommunication => tr('facMassCommunication');
  String get facLanguages => tr('facLanguages');
  String get facTourism => tr('facTourism');
  String get facFineArts => tr('facFineArts');
  String get facAppliedArts => tr('facAppliedArts');
  String get facSpecificEducation => tr('facSpecificEducation');
  String get cityCairo => tr('cityCairo');
  String get cityGiza => tr('cityGiza');
  String get cityAlexandria => tr('cityAlexandria');
  String get cityTanta => tr('cityTanta');
  String get cityMenoufia => tr('cityMenoufia');
  String get cityMansoura => tr('cityMansoura');
  String get cityZagazig => tr('cityZagazig');
  String get cityIsmailia => tr('cityIsmailia');
  String get citySuez => tr('citySuez');
  String get cityPortSaid => tr('cityPortSaid');
  String get streetGeish => tr('streetGeish');
  String get streetBahr => tr('streetBahr');
  String get streetSaadZaghloul => tr('streetSaadZaghloul');
  String get streetGalaa => tr('streetGalaa');
  String get streetNasr => tr('streetNasr');
  String get streetUniversity => tr('streetUniversity');
  String get streetMain => tr('streetMain');
  String get showQrToSupervisor => tr('showQrToSupervisor');
  String get qrScannedToday => tr('qrScannedToday');
  String get updateAfter => tr('updateAfter');
  String get min30 => tr('min30');
  String get qrCode => tr('qrCode');
  String get scanHistory => tr('scanHistory');
  String get payment => tr('payment');
  String get paymentScanHint => tr('paymentScanHint');
  String get hold => tr('hold');
  String get enterCode => tr('enterCode');
  String get dataLabel => tr('dataLabel');
  String get share => tr('share');
  String get scanQrDone => tr('scanQrDone');
  String get studentIscobusApp => tr('studentIscobusApp');
  String get happyTrip => tr('happyTrip');
  String get continueAction => tr('continueAction');
  String get reviewScan => tr('reviewScan');
  String get imageCard => tr('imageCard');
  String get accept => tr('accept');
  String get reject => tr('reject');
  String get rejected => tr('rejected');
  String get savedStatus => tr('savedStatus');
  String get place => tr('place');
  String get remainingDays => tr('remainingDays');
  String get remainingAmount => tr('remainingAmount');
  String get codeIsFor => tr('codeIsFor');
  String get oneWay => tr('oneWay');
  String get theReturn => tr('theReturn');
  String get tripOnly => tr('tripOnly');
  String get qrWarning => tr('qrWarning');
  String get ok => tr('ok');
  String get scanQr => tr('scanQr');
  String get todayQr => tr('todayQr');
  String get qrCodeTitle => tr('qrCodeTitle');
  String get oneWayTrip => tr('oneWayTrip');
  String get returnTrip => tr('returnTrip');
  String get scanHist1 => tr('scanHist1');
  String get scanHist2 => tr('scanHist2');
  String get scanHist3 => tr('scanHist3');
  String get scanHist4 => tr('scanHist4');
  String get scanHist5 => tr('scanHist5');
  String get scanHist6 => tr('scanHist6');
  String amountEgp(String amount) => tr('amountEgp', {'amount': amount});
  String get zagazigNationalUniversity => tr('zagazigNationalUniversity');
  String get zagazigNationalUniversitySingle =>
      tr('zagazigNationalUniversitySingle');
  String get overview => tr('overview');
  String get requestToday => tr('requestToday');
  String get requestedToday => tr('requestedToday');
  String tripRequestSent(String time) =>
      tr('tripRequestSent', {'time': time});
  String get selectTripTime => tr('selectTripTime');
  String get timeLabel => tr('timeLabel');
  String get rating => tr('rating');
  String ratingOutOf(String rating) => tr('ratingOutOf', {'rating': rating});
  String get requestLineNote => tr('requestLineNote');
  String get requestWord => tr('requestWord');
  String get lineWord => tr('lineWord');
  String get subscribeWord => tr('subscribeWord');
  String get nowWord => tr('nowWord');
  String get iscobusArrivalUniversities => tr('iscobusArrivalUniversities');
  String get packageChooseNote => tr('packageChooseNote');
  String get booking => tr('booking');
  String get selectPackage => tr('selectPackage');
  String get detailsPackage => tr('detailsPackage');
  String get unlimitedTrips => tr('unlimitedTrips');
  String get packageStudentNote => tr('packageStudentNote');
  String get checkout => tr('checkout');
  String get firstTerm => tr('firstTerm');
  String get secondTerm => tr('secondTerm');
  String get summer => tr('summer');
  String get semesterTwo => tr('semesterTwo');
  String get semesterOne => tr('semesterOne');
  String get summerPackage => tr('summerPackage');
  String get myPackage => tr('myPackage');
  String get countdownExpiring => tr('countdownExpiring');
  String get daysLabel => tr('daysLabel');
  String get hoursLabel => tr('hoursLabel');
  String get minutesLabel => tr('minutesLabel');
  String get secondsLabel => tr('secondsLabel');
  String get details => tr('details');
  String get subscriptionStartDate => tr('subscriptionStartDate');
  String get subscriptionStartDateValue => tr('subscriptionStartDateValue');
  String cashAmount(String amount) => tr('cashAmount', {'amount': amount});
  String get totalTripsUnlimited => tr('totalTripsUnlimited');
  String get subscribeAdd => tr('subscribeAdd');
  String get selectBus => tr('selectBus');
  String get confirmYourBus => tr('confirmYourBus');
  String get confirm => tr('confirm');
  String get chooseAnotherStation => tr('chooseAnotherStation');
  String get estimatedArrivedIn => tr('estimatedArrivedIn');
  String get areYouIn => tr('areYouIn');
  String get areYouOff => tr('areYouOff');
  String get no => tr('no');
  String get thankYouRide => tr('thankYouRide');
  String get displayedAllBuses => tr('displayedAllBuses');
  String get busLabel => tr('busLabel');
  String get driverName => tr('driverName');
  String get numberOfPassengers => tr('numberOfPassengers');
  String busN(String n) => tr('busN', {'n': n});
  String etaMinutes(String n) => tr('etaMinutes', {'n': n});
  String get elGhshamStreet => tr('elGhshamStreet');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return AppLocalizations.supportedLocales.any(
      (supported) => supported.languageCode == locale.languageCode,
    );
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
