// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'DispatchPay';

  @override
  String get commonRetry => 'फिर से कोशिश करें';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonSave => 'सेव करें';

  @override
  String get commonClose => 'बंद करें';

  @override
  String get commonOk => 'ठीक है';

  @override
  String get commonEmpty => 'अभी यहाँ कुछ नहीं है';

  @override
  String commonReference(String id) {
    return 'संदर्भ: $id';
  }

  @override
  String get futureUpdateBadge => 'आगामी अपडेट';

  @override
  String get futureUpdateTitle => 'आगामी अपडेट';

  @override
  String futureUpdateMessage(String feature) {
    return 'यह एक आगामी अपडेट है। $feature DispatchPay के अगले वर्ज़न में उपलब्ध होगा।';
  }

  @override
  String futureUpdateInline(String feature) {
    return '$feature एक आगामी अपडेट है।';
  }

  @override
  String get pendingScreenMessage => 'यह स्क्रीन अभी बन रही है और इस रिलीज़ के अगले चरण में आएगी।';

  @override
  String get navSectionOverview => 'सारांश';

  @override
  String get navSectionMasterData => 'मास्टर डेटा';

  @override
  String get navSectionInventory => 'इन्वेंटरी';

  @override
  String get navSectionSales => 'बिक्री और डिस्पैच';

  @override
  String get navSectionReceivables => 'बकाया वसूली';

  @override
  String get navSectionPayments => 'भुगतान';

  @override
  String get navSectionTeam => 'टीम';

  @override
  String get navSectionInsights => 'रिपोर्ट और जानकारी';

  @override
  String get navSectionAccount => 'खाता';

  @override
  String get featureHome => 'होम';

  @override
  String get featureGodowns => 'गोदाम';

  @override
  String get featureProducts => 'प्रोडक्ट';

  @override
  String get featureCustomers => 'ग्राहक';

  @override
  String get featureImports => 'इम्पोर्ट';

  @override
  String get featureStock => 'स्टॉक';

  @override
  String get featureOrders => 'ऑर्डर';

  @override
  String get featureDispatches => 'डिस्पैच';

  @override
  String get featureReturns => 'वापसी';

  @override
  String get featureInvoices => 'इनवॉइस';

  @override
  String get featureCreditNotes => 'क्रेडिट नोट और एडजस्टमेंट';

  @override
  String get featureWorkers => 'कर्मचारी';

  @override
  String get featureAudit => 'गतिविधि इतिहास';

  @override
  String get featureSettings => 'सेटिंग्स';

  @override
  String get featureOwnershipTransfer => 'मालिकाना हक़ ट्रांसफ़र';

  @override
  String get featurePaymentClaims => 'भुगतान दावे';

  @override
  String get featureCashReceipts => 'नकद रसीदें';

  @override
  String get featureCheques => 'चेक';

  @override
  String get featurePayments => 'भुगतान';

  @override
  String get featureAllocations => 'भुगतान मिलान';

  @override
  String get featureInvoiceIssuance => 'इनवॉइस बनाएँ';

  @override
  String get featureVoiceCommands => 'वॉइस कमांड';

  @override
  String get featureOfflineSync => 'ऑफ़लाइन सिंक';

  @override
  String get featureReports => 'रिपोर्ट';

  @override
  String get featureExports => 'एक्सपोर्ट';

  @override
  String get featureReminders => 'भुगतान रिमाइंडर';

  @override
  String get featureNotifications => 'सूचनाएँ';

  @override
  String get homeWelcome => 'DispatchPay में आपका स्वागत है';

  @override
  String get homeVoiceTooltip => 'वॉइस कमांड';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get settingsLanguageSystem => 'फ़ोन की भाषा';

  @override
  String get settingsAbout => 'ऐप के बारे में';

  @override
  String get settingsEnvironment => 'एनवायरनमेंट';

  @override
  String get settingsServer => 'सर्वर';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageHindi => 'हिन्दी';

  @override
  String get signInTitle => 'साइन इन';

  @override
  String get signInSendCode => 'कोड भेजें';

  @override
  String get signInCodeTitle => 'कोड डालें';

  @override
  String signInCodeSentTo(String email) {
    return 'हमने $email पर 6 अंकों का कोड ईमेल किया है। इनबॉक्स में न मिले तो स्पैम फ़ोल्डर देखें।';
  }

  @override
  String get signInCodeLabel => '6 अंकों का कोड';

  @override
  String get signInVerify => 'जाँचें और साइन इन करें';

  @override
  String signInResendIn(String time) {
    return '$time में कोड दोबारा भेजें';
  }

  @override
  String get signInResend => 'कोड दोबारा भेजें';

  @override
  String get signInCodeResent => 'नया कोड भेज दिया गया है।';

  @override
  String signInAttemptsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'कोड गलत है। $count प्रयास बाकी हैं।',
      one: 'कोड गलत है। 1 प्रयास बाकी है।',
    );
    return '$_temp0';
  }

  @override
  String get signInAttemptsExhausted => 'बहुत बार गलत कोड डाला गया। नया कोड मँगाएँ।';

  @override
  String get signInCodeExpired => 'इस कोड की समय-सीमा खत्म हो गई है। नया कोड मँगाएँ।';

  @override
  String signInBlockedFor(String time) {
    return 'बहुत ज़्यादा कोशिशें हो गईं। $time बाद फिर से कोशिश करें।';
  }

  @override
  String get signInVerifying => 'साइन इन हो रहा है…';

  @override
  String get signInLanguageTooltip => 'भाषा बदलें';

  @override
  String get errorInvalidOtp => 'यह कोड सही नहीं है, या इसकी समय-सीमा खत्म हो गई है।';

  @override
  String get settingsAccount => 'खाता';

  @override
  String get settingsSignOut => 'साइन आउट करें';

  @override
  String get settingsSignOutAll => 'सभी डिवाइस से साइन आउट करें';

  @override
  String get signOutConfirmTitle => 'साइन आउट करें?';

  @override
  String get signOutConfirmMessage => 'दोबारा साइन इन करने के लिए आपको अपना मोबाइल नंबर और नया कोड चाहिए होगा।';

  @override
  String get signOutAllConfirmTitle => 'सभी डिवाइस से साइन आउट करें?';

  @override
  String get signOutAllConfirmMessage => 'आपके खाते से साइन इन हर फ़ोन, यह फ़ोन भी, साइन आउट हो जाएगा।';

  @override
  String get errorNetwork => 'सर्वर से कनेक्ट नहीं हो पा रहा। अपना इंटरनेट कनेक्शन जाँचें और फिर से कोशिश करें।';

  @override
  String get errorTimeout => 'सर्वर ने जवाब देने में बहुत समय लिया। फिर से कोशिश करें।';

  @override
  String get errorSessionExpired => 'आपका सेशन खत्म हो गया है। कृपया फिर से साइन इन करें।';

  @override
  String get errorAccessDenied => 'आपको यह करने की अनुमति नहीं है। बिज़नेस मालिक से अनुमति माँगें।';

  @override
  String get errorMembershipSuspended => 'इस बिज़नेस में आपकी पहुँच निलंबित है। बिज़नेस मालिक से संपर्क करें।';

  @override
  String get errorNotFound => 'यह रिकॉर्ड मौजूद नहीं है, या आप इसे नहीं देख सकते।';

  @override
  String get errorValidation => 'कुछ जानकारी सही नहीं है। चिह्नित फ़ील्ड जाँचें।';

  @override
  String get errorBusinessNotSelected => 'पहले एक बिज़नेस चुनें।';

  @override
  String get errorConflict => 'यह मौजूदा डेटा से टकराता है।';

  @override
  String get errorVersionConflict => 'किसी और ने यह रिकॉर्ड बदल दिया है। नया वर्ज़न देखें और फिर से कोशिश करें।';

  @override
  String get errorIdempotencyKeyReused => 'यह काम पहले ही अलग जानकारी के साथ भेजा जा चुका है। जाँचें और फिर से भेजें।';

  @override
  String errorRateLimited(int seconds) {
    return 'बहुत ज़्यादा कोशिशें हो गईं। $seconds सेकंड बाद फिर से कोशिश करें।';
  }

  @override
  String get errorRateLimitedNoTime => 'बहुत ज़्यादा कोशिशें हो गईं। थोड़ा रुककर फिर से कोशिश करें।';

  @override
  String get errorServer => 'सर्वर पर कुछ गड़बड़ हुई। थोड़ी देर बाद कोशिश करें।';

  @override
  String get errorUnexpected => 'कुछ गड़बड़ हो गई। फिर से कोशिश करें।';

  @override
  String get errorAlreadyMember => 'यह मोबाइल नंबर पहले से इस बिज़नेस का सदस्य है।';

  @override
  String get errorInvitationAlreadyUsed => 'यह निमंत्रण पहले ही इस्तेमाल हो चुका है।';

  @override
  String get errorInvitationSuperseded => 'एक नया निमंत्रण भेजा गया है। सबसे नया निमंत्रण इस्तेमाल करें।';

  @override
  String get errorInvitationExpired => 'यह निमंत्रण समाप्त हो गया है। मालिक से फिर से निमंत्रण भेजने को कहें।';

  @override
  String get errorFileNotUploaded => 'फ़ाइल अभी अपलोड नहीं हुई है।';

  @override
  String get errorProductInactive => 'यह प्रोडक्ट निष्क्रिय है।';

  @override
  String get errorInsufficientStock => 'इस गोदाम में पर्याप्त स्टॉक नहीं है।';

  @override
  String get errorOpeningStockExists =>
      'इस गोदाम में इस प्रोडक्ट का स्टॉक लेन-देन पहले से है, इसलिए ओपनिंग स्टॉक नहीं जोड़ा जा सकता।';

  @override
  String get errorInvalidOrderState => 'इस ऑर्डर को उसकी मौजूदा स्थिति में बदला नहीं जा सकता।';

  @override
  String get errorQuantityExceedsRemaining => 'मात्रा बची हुई मात्रा से ज़्यादा है।';

  @override
  String get errorCreditLimitExceeded => 'इससे ग्राहक की क्रेडिट सीमा पार हो जाएगी।';

  @override
  String get errorInvalidDispatchState => 'इस डिस्पैच को उसकी मौजूदा स्थिति में बदला नहीं जा सकता।';

  @override
  String get errorReversalWindowClosed => 'इस डिस्पैच को रिवर्स करने की अवधि खत्म हो गई है। इसकी जगह वापसी दर्ज करें।';

  @override
  String get errorInvalidReturnState => 'इस वापसी की जाँच पहले ही हो चुकी है।';

  @override
  String get errorInvalidApprovalState => 'इसे पहले ही मंज़ूर या अस्वीकार किया जा चुका है।';

  @override
  String get errorOverAdjustment => 'राशि इनवॉइस की बकाया राशि से ज़्यादा है।';

  @override
  String get businessListTitle => 'आपके व्यवसाय';

  @override
  String get businessListEmpty =>
      'आप अभी किसी व्यवसाय से नहीं जुड़े हैं। अपना व्यवसाय बनाएँ, या उसके मालिक के आमंत्रण से किसी व्यवसाय से जुड़ें।';

  @override
  String get businessRoleOwner => 'मालिक';

  @override
  String get businessRoleWorker => 'कर्मचारी';

  @override
  String get businessSuspended => 'निलंबित। फिर से पहुँच के लिए मालिक से कहें।';

  @override
  String get businessCreate => 'व्यवसाय बनाएँ';

  @override
  String get businessJoin => 'आमंत्रण से जुड़ें';

  @override
  String get businessSwitch => 'व्यवसाय बदलें';

  @override
  String get businessNameLabel => 'व्यवसाय का नाम';

  @override
  String get businessNameHelp => 'आप इसके मालिक होंगे। कर्मचारियों को बाद में आमंत्रित कर सकते हैं।';

  @override
  String get businessNameRequired => 'व्यवसाय का नाम लिखें।';

  @override
  String get businessCreateAction => 'बनाएँ';

  @override
  String get businessLost => 'अब आपके पास उस व्यवसाय की पहुँच नहीं है।';

  @override
  String businessAwaitingAccess(String business) {
    return 'आप $business से जुड़ गए हैं। मालिक ने अभी आपको किसी चीज़ की पहुँच नहीं दी है। उनसे अपनी अनुमतियाँ तय करने को कहें।';
  }

  @override
  String get joinTitle => 'व्यवसाय से जुड़ें';

  @override
  String get joinHelp => 'व्यवसाय के मालिक ने जो आमंत्रण लिंक या कोड भेजा है, उसे यहाँ पेस्ट करें।';

  @override
  String get joinFromLinkHelp => 'आपने एक आमंत्रण लिंक खोला है। क्या आप इस व्यवसाय से जुड़ना चाहते हैं?';

  @override
  String get joinLinkLabel => 'आमंत्रण लिंक या कोड';

  @override
  String get joinPaste => 'पेस्ट करें';

  @override
  String get joinAction => 'जुड़ें';

  @override
  String get joinRequired => 'आमंत्रण लिंक या कोड पेस्ट करें।';

  @override
  String get joinNotFound =>
      'यह आमंत्रण नहीं मिला, या यह किसी दूसरे ईमेल पर भेजा गया था। देख लें कि आपने उसी ईमेल से साइन इन किया है जिसे मालिक ने आमंत्रित किया था।';

  @override
  String joinSuccess(String business) {
    return 'आप $business से जुड़ गए।';
  }

  @override
  String get settingsBusiness => 'व्यवसाय';

  @override
  String get signInEmailTitle => 'साइन इन या साइन अप करें';

  @override
  String get signInEmailHelp =>
      'अपना ईमेल डालें। हम आपको 6 अंकों का कोड भेजेंगे। DispatchPay पर नए हैं? इससे आपका खाता बन जाएगा।';

  @override
  String get signInEmailLabel => 'ईमेल';

  @override
  String get signInEmailInvalid => 'सही ईमेल पता डालें।';

  @override
  String get signInChangeEmail => 'ईमेल बदलें';

  @override
  String get profileMobileTitle => 'अपना मोबाइल नंबर जोड़ें';

  @override
  String get profileMobileHelp =>
      'जिन व्यवसायों के साथ आप काम करते हैं, वे इसी से आपसे संपर्क करते हैं। किसी व्यवसाय का उपयोग करने से पहले यह ज़रूरी है।';

  @override
  String get profileMobileLabel => 'मोबाइल नंबर';

  @override
  String get profileMobileInvalid => '10 अंकों का सही भारतीय मोबाइल नंबर डालें।';

  @override
  String get profileMobileSave => 'आगे बढ़ें';

  @override
  String get profileMobileSaved => 'मोबाइल नंबर सेव हो गया।';

  @override
  String get errorProfileIncomplete => 'पहले अपना मोबाइल नंबर जोड़ें।';

  @override
  String get settingsEmail => 'ईमेल';

  @override
  String get settingsMobile => 'मोबाइल नंबर';

  @override
  String get settingsChange => 'बदलें';

  @override
  String get mdClearSearch => 'खोज साफ़ करें';

  @override
  String get mdRequired => 'ज़रूरी है';

  @override
  String get mdEdit => 'बदलें';

  @override
  String get mdAliases => 'दूसरे नाम';

  @override
  String get mdAliasesEmpty => 'अभी कोई दूसरा नाम नहीं है।';

  @override
  String get mdAliasAdd => 'नाम जोड़ें';

  @override
  String get mdAliasLabel => 'दूसरा नाम';

  @override
  String get mdAliasHelp => 'वह नाम जिससे लोग इसे बुलाते हैं, ताकि खोज और आवाज़ वाले ऑर्डर में यह मिल जाए।';

  @override
  String get mdAmountInvalid => 'रुपये में रकम लिखें, जैसे 1250.50';

  @override
  String mdMatched(String aliases) {
    return 'मिला: $aliases';
  }

  @override
  String get godownAdd => 'गोदाम जोड़ें';

  @override
  String get godownNameLabel => 'गोदाम का नाम';

  @override
  String get godownRename => 'गोदाम का नाम बदलें';

  @override
  String get godownsEmpty => 'अभी कोई गोदाम नहीं है।';

  @override
  String get productsSearchHint => 'नाम, SKU या दूसरे नाम से खोजें';

  @override
  String get productsShowInactive => 'बंद वाले भी दिखाएँ';

  @override
  String get productsEmpty => 'कोई प्रोडक्ट नहीं मिला।';

  @override
  String get productAdd => 'प्रोडक्ट जोड़ें';

  @override
  String get productEdit => 'प्रोडक्ट बदलें';

  @override
  String get productSku => 'SKU';

  @override
  String get productSkuInvalid => 'अक्षर, अंक और . _ / - इस्तेमाल करें (64 तक), शुरुआत अक्षर या अंक से हो।';

  @override
  String get productName => 'नाम';

  @override
  String get productBaseUnit => 'मूल इकाई';

  @override
  String get productBaseUnitHelp => 'स्टॉक इसी इकाई में गिना जाता है। इसे बाद में बदला नहीं जा सकता।';

  @override
  String get productBaseUnitFixed => 'मूल इकाई बदली नहीं जा सकती।';

  @override
  String get productBrand => 'ब्रांड';

  @override
  String get productPackSize => 'पैक साइज़';

  @override
  String get productPackSizeHelp => 'जैसे 500 g या 1 L';

  @override
  String get productPrice => 'कीमत';

  @override
  String productPricePer(String unit) {
    return 'प्रति $unit कीमत';
  }

  @override
  String productPerUnit(String unit) {
    return 'प्रति $unit';
  }

  @override
  String get productStatusActive => 'चालू';

  @override
  String get productStatusInactive => 'बंद';

  @override
  String get productUnits => 'दूसरी इकाइयाँ';

  @override
  String productConversionLine(String unit, String quantity) {
    return '1 $unit = $quantity';
  }

  @override
  String get productDeactivate => 'बंद करें';

  @override
  String get productActivate => 'फिर से चालू करें';

  @override
  String productDeactivateConfirm(String name) {
    return '$name बंद करें? नए ऑर्डर के लिए प्रोडक्ट चुनते समय यह नहीं दिखेगा। इसका पुराना रिकॉर्ड बना रहेगा।';
  }

  @override
  String get productPickerTitle => 'प्रोडक्ट चुनें';

  @override
  String get conversionsTitle => 'दूसरी इकाइयाँ';

  @override
  String conversionsHelp(String unit) {
    return 'हर दूसरी इकाई में कितने $unit होते हैं। जैसे 1 BOX = 12 $unit।';
  }

  @override
  String conversionsEmpty(String unit) {
    return 'सिर्फ़ $unit में गिना जाता है।';
  }

  @override
  String get conversionUnit => 'इकाई';

  @override
  String get conversionFactor => 'बराबर';

  @override
  String get conversionAdd => 'इकाई जोड़ें';

  @override
  String get conversionRemove => 'इकाई हटाएँ';

  @override
  String get conversionFactorInvalid => '0 से बड़ी संख्या लिखें, दशमलव के बाद 6 अंक तक।';

  @override
  String get conversionDuplicate => 'यह इकाई पहले से है।';

  @override
  String get customersSearchHint => 'नाम, यूज़रनेम, फ़ोन या दूसरे नाम से खोजें';

  @override
  String get customersEmpty => 'कोई ग्राहक नहीं मिला।';

  @override
  String get customerAdd => 'ग्राहक जोड़ें';

  @override
  String get customerEdit => 'ग्राहक बदलें';

  @override
  String get customerUsername => 'यूज़रनेम';

  @override
  String get customerUsernameHelp => 'छोटा और अलग नाम, जैसे sharma-stores';

  @override
  String get customerUsernameInvalid => '3–40 अक्षर, अंक और . _ - इस्तेमाल करें, शुरुआत अक्षर या अंक से हो।';

  @override
  String get customerName => 'नाम';

  @override
  String get customerContactPerson => 'संपर्क व्यक्ति';

  @override
  String get customerPhone => 'फ़ोन';

  @override
  String get customerPhoneInvalid => '6–20 अंकों का फ़ोन नंबर लिखें।';

  @override
  String get customerAddress => 'पता';

  @override
  String get customerCredit => 'उधार';

  @override
  String get customerCreditLimit => 'उधार की सीमा';

  @override
  String get customerCreditLimitHelp => 'कोई सीमा न हो तो खाली छोड़ें।';

  @override
  String get customerNoCreditLimit => 'कोई सीमा नहीं';

  @override
  String get customerPaymentTerms => 'भुगतान की अवधि (दिन)';

  @override
  String get customerPaymentTermsHelp => 'बिल की तारीख के कितने दिन बाद भुगतान करना है।';

  @override
  String get customerPaymentTermsInvalid => '0 से 365 दिन लिखें।';

  @override
  String customerTermsDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days दिन', one: '1 दिन');
    return '$_temp0';
  }

  @override
  String get customerOpeningBalance => 'पिछला बकाया';

  @override
  String get customerOpeningAmount => 'बकाया रकम';

  @override
  String get customerOpeningAsOf => 'इस तारीख तक';

  @override
  String get customerOpeningHelp => 'DispatchPay शुरू करने से पहले ग्राहक पर जो बकाया था।';

  @override
  String get customerOpeningAdd => 'जोड़ें';

  @override
  String get importsEmpty =>
      'अभी कोई इम्पोर्ट नहीं। CSV फ़ाइल से एक साथ कई प्रोडक्ट, ग्राहक, शुरुआती स्टॉक या बिल जोड़ें।';

  @override
  String get importsRecent => 'इस फ़ोन से हाल के इम्पोर्ट';

  @override
  String get importNew => 'नया इम्पोर्ट';

  @override
  String get importTitle => 'इम्पोर्ट';

  @override
  String get importRefresh => 'रीफ़्रेश करें';

  @override
  String get importTypeProducts => 'प्रोडक्ट';

  @override
  String get importTypeCustomers => 'ग्राहक';

  @override
  String get importTypeOpeningStock => 'शुरुआती स्टॉक';

  @override
  String get importTypeInvoices => 'बिल';

  @override
  String get importTypeProductsHelp => 'कीमत, दूसरे नाम और इकाइयों के साथ नए प्रोडक्ट';

  @override
  String get importTypeCustomersHelp => 'उधार और पिछले बकाये के साथ नए ग्राहक';

  @override
  String get importTypeOpeningStockHelp => 'शुरुआत में हर गोदाम में पहले से रखा स्टॉक';

  @override
  String get importTypeInvoicesHelp => 'आपके अकाउंटिंग सॉफ़्टवेयर के बिल';

  @override
  String get importTypeNotAllowed => 'आपको इन्हें इम्पोर्ट करने की अनुमति नहीं है।';

  @override
  String get importChooseType => 'आप क्या इम्पोर्ट कर रहे हैं?';

  @override
  String get importColumns => 'कॉलम';

  @override
  String get importColumnsHelp =>
      'पहली पंक्ति में कॉलम के नाम हों, किसी भी क्रम में। स्टार वाले कॉलम ज़रूरी हैं। रकम पैसे में लिखें; सूची को | से अलग करें।';

  @override
  String get importExample => 'उदाहरण';

  @override
  String get importCopyTemplate => 'कॉपी करें';

  @override
  String get importTemplateCopied => 'हेडर और उदाहरण कॉपी हो गए';

  @override
  String get importChooseFile => 'CSV फ़ाइल चुनें';

  @override
  String get importChangeFile => 'दूसरी फ़ाइल चुनें';

  @override
  String get importFileNotCsv => '.csv फ़ाइल चुनें।';

  @override
  String get importFileEmpty => 'यह फ़ाइल खाली है।';

  @override
  String get importFileTooLarge => 'यह फ़ाइल 2 MB से बड़ी है। इसे छोटी फ़ाइलों में बाँटें।';

  @override
  String importBytes(int count) {
    return '$count बाइट';
  }

  @override
  String importKilobytes(String size) {
    return '$size KB';
  }

  @override
  String get importStepCreating => 'इम्पोर्ट शुरू हो रहा है…';

  @override
  String get importStepUploading => 'फ़ाइल अपलोड हो रही है…';

  @override
  String get importStepValidating => 'फ़ाइल जाँच के लिए भेजी जा रही है…';

  @override
  String get importUploadAndCheck => 'अपलोड करें और जाँचें';

  @override
  String get importTryAgain => 'फिर से कोशिश करें';

  @override
  String get importNothingSavedYet => 'जाँची गई पंक्तियाँ देखकर इम्पोर्ट करने तक कुछ भी सेव नहीं होगा।';

  @override
  String get importStatusAwaitingUpload => 'फ़ाइल का इंतज़ार';

  @override
  String get importStatusValidating => 'जाँच हो रही है';

  @override
  String get importStatusValidated => 'इम्पोर्ट के लिए तैयार';

  @override
  String get importStatusInvalid => 'गलतियाँ हैं';

  @override
  String get importStatusCommitting => 'इम्पोर्ट हो रहा है';

  @override
  String get importStatusCommitted => 'इम्पोर्ट हो गया';

  @override
  String get importStatusFailed => 'नहीं हो पाया';

  @override
  String get importStatusUnknown => 'अज्ञात';

  @override
  String get importChecking => 'आपकी फ़ाइल की हर पंक्ति जाँची जा रही है…';

  @override
  String get importSaving => 'रिकॉर्ड सेव हो रहे हैं…';

  @override
  String get importCheckFailed => 'ताज़ा स्थिति नहीं मिल पाई। फिर से कोशिश करने के लिए नीचे खींचें।';

  @override
  String get importTotalRows => 'पंक्तियाँ';

  @override
  String get importErrorRows => 'गलती वाली पंक्तियाँ';

  @override
  String get importRows => 'पंक्तियाँ';

  @override
  String get importOnlyErrors => 'सिर्फ़ गलतियाँ';

  @override
  String get importLoadMore => 'और दिखाएँ';

  @override
  String importRowNumber(int number) {
    return 'पंक्ति $number';
  }

  @override
  String importRowErrorIn(String column, String message) {
    return '$column: $message';
  }

  @override
  String get importNotUploaded => 'फ़ाइल नहीं पहुँची और अपलोड लिंक की समय-सीमा खत्म हो गई। नया इम्पोर्ट शुरू करें।';

  @override
  String importReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सभी $count पंक्तियाँ तैयार हैं। इम्पोर्ट करने तक कुछ सेव नहीं होगा।',
      one: '1 पंक्ति तैयार है। इम्पोर्ट करने तक कुछ सेव नहीं होगा।',
    );
    return '$_temp0';
  }

  @override
  String importCommitRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पंक्तियाँ इम्पोर्ट करें',
      one: '1 पंक्ति इम्पोर्ट करें',
    );
    return '$_temp0';
  }

  @override
  String get importCommitTitle => 'ये पंक्तियाँ इम्पोर्ट करें?';

  @override
  String importCommitConfirm(int count, String type) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count पंक्तियाँ', one: '1 पंक्ति');
    return '$_temp0 $type में जोड़ी जाएँगी, सब एक साथ या कोई नहीं।';
  }

  @override
  String get importCommit => 'इम्पोर्ट करें';

  @override
  String importDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पंक्तियाँ इम्पोर्ट हो गईं।',
      one: '1 पंक्ति इम्पोर्ट हो गई।',
    );
    return '$_temp0';
  }

  @override
  String get importFixAndRetry => 'कुछ भी सेव नहीं हुआ। फ़ाइल ठीक करके नया इम्पोर्ट शुरू करें।';

  @override
  String get importDownloadErrors => 'गलती वाली पंक्तियाँ डाउनलोड करें';

  @override
  String get importCannotOpenLink => 'डाउनलोड लिंक नहीं खुल पाया।';

  @override
  String get importStartAgain => 'नया इम्पोर्ट शुरू करें';

  @override
  String get importFailFileMissing => 'अपलोड की गई फ़ाइल नहीं मिली।';

  @override
  String get importFailFileTooLarge => 'फ़ाइल 2 MB से बड़ी है।';

  @override
  String get importFailNotCsv => 'यह CSV फ़ाइल नहीं है।';

  @override
  String get importFailEncoding => 'फ़ाइल को UTF-8 CSV में सेव करके फिर कोशिश करें।';

  @override
  String get importFailHeader => 'पहली पंक्ति में कोई कॉलम नाम छूटा है, अनजाना है या दोहराया गया है।';

  @override
  String get importFailNoRows => 'हेडर के बाद फ़ाइल में कोई पंक्ति नहीं है।';

  @override
  String get importFailTooManyRows => 'फ़ाइल में 5,000 से ज़्यादा पंक्तियाँ हैं।';

  @override
  String get importFailRowErrors => 'कुछ पंक्तियों में गलतियाँ हैं।';

  @override
  String get importFailCommitConflict =>
      'कुछ पंक्तियाँ अब मौजूदा डेटा से मेल नहीं खातीं (जैसे, इस बीच वही SKU जुड़ गया)।';

  @override
  String get importFailAccessRevoked => 'इम्पोर्ट पूरा होने से पहले आपकी पहुँच बदल गई।';

  @override
  String get importFailProcessing => 'इम्पोर्ट प्रोसेस नहीं हो पाया। बाद में कोशिश करें।';

  @override
  String get importFailUnknown => 'इम्पोर्ट रुक गया।';

  @override
  String get importRowRequired => 'ज़रूरी है';

  @override
  String get importRowTooLong => 'बहुत लंबा है';

  @override
  String get importRowInvalidFormat => 'सही फ़ॉर्मेट में नहीं है';

  @override
  String get importRowInvalidNumber => 'सही संख्या नहीं है';

  @override
  String get importRowOutOfRange => 'सीमा से बाहर है';

  @override
  String get importRowInvalidUnit => 'अनजानी इकाई';

  @override
  String get importRowInvalidConversion => 'इकाई बदलाव गलत है';

  @override
  String get importRowDuplicateAlias => 'दूसरा नाम पहले से इस्तेमाल में है';

  @override
  String get importRowDuplicateInFile => 'इस फ़ाइल में दोहराया गया है';

  @override
  String get importRowAlreadyExists => 'पहले से मौजूद है';

  @override
  String get importRowPermissionRequired => 'इसकी अनुमति आपके पास नहीं है';

  @override
  String get importRowUnknownProduct => 'इस SKU का कोई प्रोडक्ट नहीं';

  @override
  String get importRowProductInactive => 'प्रोडक्ट बंद है';

  @override
  String get importRowUnknownGodown => 'इस नाम का कोई गोदाम नहीं';

  @override
  String get importRowGodownNotInScope => 'गोदाम आपकी पहुँच में नहीं है';

  @override
  String get importRowUnitNotConvertible => 'इस प्रोडक्ट के लिए इस इकाई का बदलाव नहीं है';

  @override
  String get importRowStockExists => 'यहाँ स्टॉक पहले से दर्ज है';

  @override
  String get importRowColumnCount => 'कॉलम की संख्या गलत है';

  @override
  String get importRowCoveredByOpeningBalance => 'तारीख ग्राहक के पिछले बकाये की तारीख पर या उससे पहले है';
}
