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
  String get navSectionSales => 'बिक्री';

  @override
  String get navSectionReceivables => 'इनवॉइस';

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
  String get homeNoTabs => 'जिन स्क्रीन की आपको अनुमति है, उन्हें मेनू से खोलें।';

  @override
  String get hubSeeAll => 'सभी देखें';

  @override
  String get hubHistoryPayments => 'प्राप्त भुगतान';

  @override
  String get hubHistoryInvoices => 'हाल के इनवॉइस';

  @override
  String get hubHistoryOrders => 'हाल के ऑर्डर';

  @override
  String get hubHistoryActivity => 'हाल की गतिविधि';

  @override
  String get accountTooltip => 'खाता';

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
  String get productBuyingPrice => 'खरीद मूल्य';

  @override
  String productBuyingPricePer(String unit) {
    return 'प्रति $unit खरीद मूल्य';
  }

  @override
  String get productBuyingPriceHelp => 'आपको यह कितने में पड़ता है। सिर्फ़ वही देख सकते हैं जिन्हें आप अनुमति दें।';

  @override
  String get productCostAbovePrice => 'खरीद मूल्य बेचने की कीमत से ज़्यादा है।';

  @override
  String get productBatchTracked => 'बैच और एक्सपायरी का हिसाब रखें';

  @override
  String get productBatchTrackedHelp => 'एक्सपायर होने वाले माल के लिए। स्टॉक न होने पर ही बदला जा सकता है।';

  @override
  String get productBatchTrackedHasStock => 'इस सामान का स्टॉक है, इसलिए बैच का हिसाब अभी नहीं बदला जा सकता।';

  @override
  String get batchesTitle => 'बैच';

  @override
  String get batchesOpenHelp => 'बैच नंबर और एक्सपायरी तारीख';

  @override
  String get batchesEmpty => 'अभी कोई बैच नहीं। माल आने पर बैच जुड़ते हैं।';

  @override
  String get batchNumber => 'बैच नंबर';

  @override
  String get batchExpiryDate => 'एक्सपायरी तारीख';

  @override
  String get batchManufactureDate => 'बनने की तारीख';

  @override
  String get batchNoDate => 'नहीं चुनी';

  @override
  String get batchClearDate => 'तारीख हटाएँ';

  @override
  String get batchExpired => 'एक्सपायर';

  @override
  String batchExpiresOn(String date) {
    return 'एक्सपायरी $date';
  }

  @override
  String batchMadeOn(String date) {
    return 'बना $date';
  }

  @override
  String batchCostPer(String amount, String unit) {
    return 'खरीद मूल्य $amount प्रति $unit';
  }

  @override
  String get batchEdit => 'बैच सुधारें';

  @override
  String get batchEditHelp => 'इस बैच का मौजूदा स्टॉक वहीं रहेगा।';

  @override
  String get batchNumberTaken => 'इस सामान का इसी नंबर का बैच पहले से है।';

  @override
  String get batchMadeAfterExpiry => 'बनने की तारीख एक्सपायरी के बाद की है।';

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
  String get importBatchTrackedHelp => 'batchTracked: एक्सपायरी वाले माल के लिए yes, नहीं तो no या खाली।';

  @override
  String get importBatchHelp =>
      'बैच वाले कॉलम सिर्फ़ बैच के हिसाब वाले सामान के लिए हैं; बाकी के लिए खाली छोड़ें। हर बैच की अलग पंक्ति, तारीख 2027-06-30 जैसी।';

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
  String get importRowInvalidBatch => 'बैच नंबर या तारीखें गलत हैं या नहीं हैं';

  @override
  String get importRowStockExists => 'यहाँ स्टॉक पहले से दर्ज है';

  @override
  String get importRowColumnCount => 'कॉलम की संख्या गलत है';

  @override
  String get importRowCoveredByOpeningBalance => 'तारीख ग्राहक के पिछले बकाये की तारीख पर या उससे पहले है';

  @override
  String get workersEmpty => 'अभी कोई कर्मचारी नहीं। इस बिज़नेस में काम के लिए किसी को ईमेल से बुलाएँ।';

  @override
  String get workerInvite => 'कर्मचारी बुलाएँ';

  @override
  String get workerInviteEmail => 'उनका ईमेल';

  @override
  String get workerInviteHelp => 'उन्हें एक लिंक वाला ईमेल मिलेगा। इसी ईमेल से साइन इन करने के बाद वे जुड़ेंगे।';

  @override
  String get workerInviteSentTitle => 'न्योता भेज दिया';

  @override
  String workerJoined(String date) {
    return '$date को जुड़े';
  }

  @override
  String get workerJoinedLabel => 'जुड़े';

  @override
  String get workerStatusActive => 'चालू';

  @override
  String get workerStatusSuspended => 'निलंबित';

  @override
  String get workerSuspendedNote => 'निलंबित: वे यह बिज़नेस नहीं खोल सकते। वापस लाने के लिए फिर से चालू करें।';

  @override
  String get workerPermissions => 'अनुमतियाँ';

  @override
  String get workerNoPermissions => 'अभी कोई अनुमति नहीं: वे सिर्फ़ होम स्क्रीन देख सकते हैं।';

  @override
  String get workerGodowns => 'गोदाम';

  @override
  String get workerAllGodowns => 'सभी गोदाम';

  @override
  String get workerNoGodowns => 'कोई गोदाम नहीं: वे स्टॉक, ऑर्डर या डिस्पैच पर काम नहीं कर सकते।';

  @override
  String workerGodownCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count गोदाम', one: '1 गोदाम');
    return '$_temp0';
  }

  @override
  String workerGodownsIntro(String email) {
    return '$email सिर्फ़ यहाँ चुने गए गोदामों में काम करेंगे, चाहे उनकी अनुमतियाँ कुछ भी हों।';
  }

  @override
  String get workerSuspend => 'निलंबित करें';

  @override
  String get workerSuspendTitle => 'इस कर्मचारी को निलंबित करें?';

  @override
  String workerSuspendConfirm(String email) {
    return '$email की इस बिज़नेस तक पहुँच तुरंत बंद हो जाएगी, खुले फ़ोन पर भी। उनके दूसरे बिज़नेस पर असर नहीं पड़ेगा।';
  }

  @override
  String get workerReactivate => 'फिर से चालू करें';

  @override
  String workerReactivateIntro(String email) {
    return 'चुनें कि वापस आने पर $email क्या कर सकेंगे। सिर्फ़ यहाँ चुनी गई अनुमतियाँ वापस मिलेंगी।';
  }

  @override
  String workerPermissionsIntro(String email) {
    return 'चुनें कि $email इस बिज़नेस में क्या कर सकते हैं। वे सिर्फ़ अपने गोदामों में काम करेंगे।';
  }

  @override
  String workerPermissionNeeds(String permission) {
    return 'साथ में मिलेगा: $permission';
  }

  @override
  String get workerPermissionsSelectAll => 'सभी अनुमतियाँ चुनें';

  @override
  String workerPermissionsSelectSection(String section) {
    return 'सभी चुनें: $section';
  }

  @override
  String workerPermissionsChosen(int chosen, int total) {
    return '$total में से $chosen चुनी गईं';
  }

  @override
  String get workerReviewChanges => 'बदलाव देखें';

  @override
  String get workerReviewTitle => 'बदलाव देखें';

  @override
  String workerReviewIntro(String email) {
    return '$email के लिए बदलाव:';
  }

  @override
  String get workerReviewAdded => 'दी जाएँगी';

  @override
  String get workerReviewRemoved => 'हटाई जाएँगी';

  @override
  String get workerReviewBack => 'वापस';

  @override
  String get workerReactivateReviewTitle => 'इन अनुमतियों के साथ फिर से चालू करें?';

  @override
  String workerReactivateReview(String email, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अनुमतियों के साथ',
      one: '1 अनुमति के साथ',
      zero: 'बिना किसी अनुमति के',
    );
    return '$email $_temp0 वापस आएँगे:';
  }

  @override
  String get permGroupMasterData => 'प्रोडक्ट, ग्राहक और गोदाम';

  @override
  String get permGroupStock => 'स्टॉक';

  @override
  String get permGroupOrders => 'ऑर्डर';

  @override
  String get permGroupDispatch => 'डिस्पैच और वापसी';

  @override
  String get permGroupReceivables => 'बिल और बकाया';

  @override
  String get permGroupPayments => 'भुगतान';

  @override
  String get permGroupOther => 'अन्य';

  @override
  String get permProductRead => 'प्रोडक्ट देखें';

  @override
  String get permProductManage => 'प्रोडक्ट जोड़ें और बदलें';

  @override
  String get permProductCostRead => 'खरीद मूल्य देखें और तय करें';

  @override
  String get permCustomerRead => 'ग्राहक देखें';

  @override
  String get permCustomerManage => 'ग्राहक जोड़ें और बदलें';

  @override
  String get permCustomerReceivablesRead => 'ग्राहक का उधार और बकाया देखें';

  @override
  String get permGodownManage => 'गोदाम जोड़ें और नाम बदलें';

  @override
  String get permImportManage => 'CSV फ़ाइल से इम्पोर्ट करें';

  @override
  String get permStockRead => 'स्टॉक देखें';

  @override
  String get permStockInward => 'आया हुआ स्टॉक दर्ज करें';

  @override
  String get permStockAdjust => 'स्टॉक ठीक करें';

  @override
  String get permOrderRead => 'ऑर्डर देखें';

  @override
  String get permOrderCreate => 'ऑर्डर बनाएँ';

  @override
  String get permOrderEdit => 'ऑर्डर बदलें';

  @override
  String get permOrderConfirm => 'ऑर्डर पक्का करें';

  @override
  String get permOrderCancel => 'ऑर्डर रद्द करें';

  @override
  String get permDispatchRead => 'डिस्पैच देखें';

  @override
  String get permDispatchCreate => 'डिस्पैच बनाएँ';

  @override
  String get permDispatchEdit => 'डिस्पैच बदलें';

  @override
  String get permDispatchConfirm => 'डिस्पैच पक्का करें';

  @override
  String get permDispatchCancel => 'डिस्पैच रद्द करें';

  @override
  String get permDispatchReverse => 'डिस्पैच उलटें';

  @override
  String get permReturnRecord => 'वापसी दर्ज करें';

  @override
  String get permInvoiceRead => 'बिल देखें';

  @override
  String get permInvoiceManage => 'बिल और क्रेडिट नोट संभालें';

  @override
  String get permReceivableAdjust => 'ग्राहक का बकाया ठीक करें';

  @override
  String get permPaymentRead => 'भुगतान देखें';

  @override
  String get permPaymentClaimSubmit => 'भुगतान दावा भेजें';

  @override
  String get permCashReceiptRecord => 'मिला नकद दर्ज करें';

  @override
  String get permCashReceiptReverse => 'नकद रसीद उलटें';

  @override
  String get permChequeManage => 'चेक संभालें';

  @override
  String get permStatementImport => 'बैंक स्टेटमेंट इम्पोर्ट करें';

  @override
  String get permAllocationManage => 'भुगतान को बिल से मिलाएँ';

  @override
  String get permAuditRead => 'बदलाव का इतिहास देखें';

  @override
  String get permReportRead => 'रिपोर्ट देखें';

  @override
  String get permExportCreate => 'डेटा एक्सपोर्ट करें';

  @override
  String get permReminderManage => 'रिमाइंडर भेजें';

  @override
  String get permVoiceCommandUse => 'आवाज़ से कमांड दें';

  @override
  String get commonDone => 'हो गया';

  @override
  String get workerInviteShareTitle => 'न्योता भेजें';

  @override
  String workerInviteEmailed(String email) {
    return 'हमने न्योते का लिंक $email पर ईमेल कर दिया है। आप इसे ख़ुद भी भेज सकते हैं।';
  }

  @override
  String workerInviteWaiting(String email) {
    return '$email अभी तक नहीं जुड़े हैं।';
  }

  @override
  String workerInviteExpires(String date) {
    return 'लिंक $date तक चलेगा';
  }

  @override
  String get workerInviteLink => 'न्योते का लिंक';

  @override
  String get workerInviteSendBy => 'लिंक भेजें';

  @override
  String get workerShareWhatsApp => 'WhatsApp';

  @override
  String get workerShareSms => 'SMS';

  @override
  String get workerShareEmail => 'ईमेल';

  @override
  String get workerShareCopy => 'लिंक कॉपी करें';

  @override
  String get workerShareMore => 'दूसरे ऐप';

  @override
  String get workerInviteLinkCopied => 'न्योते का लिंक कॉपी हो गया';

  @override
  String get workerInviteNoApp => 'इस फ़ोन पर इसे खोलने वाला कोई ऐप नहीं है। दूसरे ऐप या लिंक कॉपी करें आज़माएँ।';

  @override
  String workerInviteOnlyThem(String email) {
    return 'यह लिंक सिर्फ़ $email के काम आएगा। वे DispatchPay ऐप इंस्टॉल करें, इसी ईमेल से साइन इन करें, फिर लिंक खोलें या \"व्यवसाय से जुड़ें\" में पेस्ट करें।';
  }

  @override
  String get workerInviteNoAccessYet => 'जुड़ने के बाद, जब तक आप अनुमतियाँ न दें, वे कुछ नहीं कर पाएँगे।';

  @override
  String workerInviteSubject(String business) {
    return 'DispatchPay पर $business से जुड़ें';
  }

  @override
  String workerInviteMessage(String business, String email, String link, String date) {
    return 'आपको DispatchPay पर $business के साथ काम करने का न्योता मिला है।\n\n1. DispatchPay ऐप इंस्टॉल करें।\n2. $email से साइन इन करें।\n3. यह लिंक खोलें, या \"व्यवसाय से जुड़ें\" में पेस्ट करें:\n$link\n\nयह लिंक $date तक चलेगा।';
  }

  @override
  String get workerInvitesTitle => 'बाकी न्योते';

  @override
  String get workerInvitesEmpty => 'कोई न्योता बाकी नहीं।';

  @override
  String get workerInvitesHelp =>
      'इस फ़ोन से भेजे गए न्योते जिनसे अभी तक कोई नहीं जुड़ा। लिंक दोबारा भेजने के लिए किसी पर टैप करें।';

  @override
  String workerInvitesWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count न्योते बाकी', one: '1 न्योता बाकी');
    return '$_temp0';
  }

  @override
  String get workerInvitesWaitingHelp => 'लिंक दोबारा भेजने के लिए टैप करें';

  @override
  String get stockChange => 'स्टॉक बदलें';

  @override
  String get stockNoRead => 'आप यहाँ स्टॉक में बदलाव दर्ज कर सकते हैं, पर स्टॉक देखने की अनुमति आपके पास नहीं है।';

  @override
  String get stockEmpty => 'अभी कोई स्टॉक नहीं। शुरू करने के लिए आया हुआ स्टॉक या ओपनिंग स्टॉक दर्ज करें।';

  @override
  String get stockGodown => 'गोदाम';

  @override
  String get stockAllGodowns => 'सभी गोदाम';

  @override
  String get stockAnyProduct => 'कोई भी प्रोडक्ट';

  @override
  String get stockHideEmpty => 'शून्य स्टॉक छिपाएँ';

  @override
  String get stockHistory => 'स्टॉक का इतिहास';

  @override
  String get stockHistoryEmpty => 'अभी तक स्टॉक में कोई लेन-देन नहीं।';

  @override
  String get stockAllTypes => 'सभी';

  @override
  String get stockTypeOpening => 'ओपनिंग स्टॉक';

  @override
  String get stockTypeInward => 'आया';

  @override
  String get stockTypeAdjustment => 'ठीक किया';

  @override
  String get stockTypeDispatch => 'भेजा गया';

  @override
  String get stockTypeDispatchReversal => 'डिस्पैच वापस लिया';

  @override
  String get stockTypeReturn => 'वापस आया';

  @override
  String get stockReasonDamage => 'खराब हुआ';

  @override
  String get stockReasonLoss => 'खो गया';

  @override
  String get stockReasonTheft => 'चोरी हुआ';

  @override
  String get stockReasonExpiry => 'एक्सपायर हुआ';

  @override
  String get stockReasonCountCorrection => 'गिनती में सुधार';

  @override
  String get stockReasonOther => 'अन्य';

  @override
  String stockReferenceShown(String reference) {
    return 'संदर्भ $reference';
  }

  @override
  String stockEntered(String quantity) {
    return '$quantity के रूप में दर्ज';
  }

  @override
  String stockBalanceAfter(String quantity) {
    return 'बाकी $quantity';
  }

  @override
  String get stockInwardTitle => 'आया हुआ स्टॉक';

  @override
  String get stockInwardHelp => 'गोदाम में आया माल, जैसे किसी सप्लायर से।';

  @override
  String get stockOpeningTitle => 'ओपनिंग स्टॉक';

  @override
  String get stockOpeningHelp => 'DispatchPay शुरू करते समय गोदाम में जो माल पहले से था।';

  @override
  String get stockOpeningLongHelp =>
      'DispatchPay शुरू करते समय गोदाम में जो माल पहले से था। यह सिर्फ़ उस प्रोडक्ट के लिए है जिसका इस गोदाम में अभी कोई स्टॉक लेन-देन नहीं है; उसके बाद आया हुआ स्टॉक या स्टॉक ठीक करें इस्तेमाल करें।';

  @override
  String get stockAdjustTitle => 'स्टॉक ठीक करें';

  @override
  String get stockAdjustHelp => 'खराब, खोया, एक्सपायर या गलत गिना गया स्टॉक ठीक करें।';

  @override
  String get stockAdjustLongHelp =>
      'खराब, खोया, चोरी, एक्सपायर या गलत गिना गया स्टॉक ठीक करें। स्टॉक कभी शून्य से कम नहीं हो सकता।';

  @override
  String get stockNoGodowns =>
      'काम करने के लिए कोई गोदाम नहीं है। मालिक से गोदाम जोड़ने या आपको उसकी अनुमति देने को कहें।';

  @override
  String get stockReason => 'कारण';

  @override
  String get stockReference => 'बिल या संदर्भ नंबर';

  @override
  String get stockReferenceHelp => 'वैकल्पिक, जैसे सप्लायर का बिल नंबर';

  @override
  String get stockProducts => 'प्रोडक्ट';

  @override
  String get stockAddProduct => 'प्रोडक्ट जोड़ें';

  @override
  String get stockRemoveLine => 'सूची से हटाएँ';

  @override
  String get stockRemove => 'घटाएँ';

  @override
  String get stockAdd => 'बढ़ाएँ';

  @override
  String get stockQuantity => 'मात्रा';

  @override
  String get stockUnit => 'इकाई';

  @override
  String get stockNote => 'टिप्पणी (वैकल्पिक)';

  @override
  String get stockNoteNeeded => 'टिप्पणी (\"अन्य\" के लिए ज़रूरी)';

  @override
  String get stockReview => 'जाँचें';

  @override
  String get stockPost => 'स्टॉक सेव करें';

  @override
  String stockReviewGodown(String godown) {
    return 'गोदाम: $godown';
  }

  @override
  String stockReviewReason(String reason) {
    return 'कारण: $reason';
  }

  @override
  String get stockReviewFinal => 'सेव होने के बाद इसे बदला नहीं जा सकता। गलती को स्टॉक ठीक करके सुधारा जाता है।';

  @override
  String get stockPostedTitle => 'स्टॉक सेव हो गया';

  @override
  String get stockPostedNowHave => 'इस गोदाम में अब है:';

  @override
  String get stockGodownRequired => 'गोदाम चुनें।';

  @override
  String get stockReasonRequired => 'कारण चुनें।';

  @override
  String get stockNoteRequired => 'बताएँ कि क्या हुआ।';

  @override
  String get stockLinesRequired => 'कम से कम एक प्रोडक्ट जोड़ें।';

  @override
  String get stockQuantityInvalid => 'शून्य से ज़्यादा मात्रा डालें, ज़्यादा से ज़्यादा 6 दशमलव तक।';

  @override
  String get stockBatchChoose => 'बैच चुनें';

  @override
  String get stockBatchChooseRequired => 'बैच चुनें।';

  @override
  String get stockBatchRequired => 'बैच नंबर डालें।';

  @override
  String get stockBatchExpiryOffline => 'आप ऑफ़लाइन हैं: पैक पर छपी एक्सपायरी तारीख डालें।';

  @override
  String get stockProductUnknown => 'सामान इस फ़ोन पर नहीं है';

  @override
  String get stockBatchExpiryRequired => 'नए बैच के लिए एक्सपायरी तारीख ज़रूरी है।';

  @override
  String get stockBatchExpiryIfNew => 'नए बैच के लिए ज़रूरी';

  @override
  String stockBatchExisting(String date) {
    return 'मौजूदा बैच, एक्सपायरी $date';
  }

  @override
  String get stockBatchTwice => 'यह बैच सूची में पहले से है।';

  @override
  String stockBatchShown(String number) {
    return 'बैच $number';
  }

  @override
  String get stockBatchCostHelp => 'खाली छोड़ें तो सामान का खरीद मूल्य लगेगा।';

  @override
  String get stockByBatch => 'बैच के हिसाब से स्टॉक';

  @override
  String get stockByBatchEmpty => 'यहाँ किसी बैच का स्टॉक नहीं। सामान में बैच का हिसाब चालू करें, फिर माल दर्ज करें।';

  @override
  String get stockProductAlreadyAdded => 'यह प्रोडक्ट पहले से सूची में है।';

  @override
  String stockTooManyLines(int count) {
    return 'एक बार में ज़्यादा से ज़्यादा $count प्रोडक्ट।';
  }

  @override
  String stockReviewLine(String quantity, String product) {
    return '$product: $quantity';
  }

  @override
  String stockPostedLine(String sku, String quantity) {
    return '$sku: $quantity';
  }

  @override
  String get customerPickerTitle => 'ग्राहक चुनें';

  @override
  String get ordersSearchHint => 'ऑर्डर नंबर से खोजें';

  @override
  String get ordersEmpty => 'यहाँ कोई ऑर्डर नहीं।';

  @override
  String get ordersFilterOpen => 'देना बाकी';

  @override
  String get ordersFilterDrafts => 'ड्राफ़्ट';

  @override
  String get orderStatusDraft => 'ड्राफ़्ट';

  @override
  String get orderStatusConfirmed => 'पक्का';

  @override
  String get orderStatusPartlyDispatched => 'कुछ भेजा गया';

  @override
  String get orderStatusFulfilled => 'पूरा हुआ';

  @override
  String get orderStatusCancelled => 'रद्द';

  @override
  String get dispatchStatusReversed => 'वापस लिया';

  @override
  String get orderReasonCustomerRequest => 'ग्राहक ने कहा';

  @override
  String get orderReasonOutOfStock => 'स्टॉक नहीं है';

  @override
  String get orderReasonDuplicate => 'दोहरा ऑर्डर';

  @override
  String get orderReasonPricing => 'कीमत की समस्या';

  @override
  String get orderReasonOther => 'अन्य';

  @override
  String get orderDraftTitle => 'ड्राफ़्ट ऑर्डर';

  @override
  String get orderNew => 'नया ऑर्डर';

  @override
  String get orderEditTitle => 'ड्राफ़्ट बदलें';

  @override
  String get orderCustomer => 'ग्राहक';

  @override
  String get orderChooseCustomer => 'ग्राहक चुनें';

  @override
  String get orderCustomerRequired => 'ग्राहक चुनें।';

  @override
  String get orderGodown => 'कहाँ से भेजना है';

  @override
  String get orderRequestedDate => 'कब चाहिए';

  @override
  String get orderPromisedDate => 'कब का वादा';

  @override
  String get orderNoDate => 'तय नहीं';

  @override
  String orderPricePer(String unit) {
    return 'प्रति $unit कीमत';
  }

  @override
  String orderListPrice(String price) {
    return 'प्रोडक्ट की कीमत $price लेने के लिए खाली छोड़ें';
  }

  @override
  String get orderNoListPrice => 'इस प्रोडक्ट की कोई कीमत नहीं है; पक्का करने से पहले कीमत डालें';

  @override
  String get orderDiscount => 'छूट';

  @override
  String get orderTax => 'टैक्स';

  @override
  String get orderPriceInvalid => 'रुपये में रकम डालें, जैसे 28.50';

  @override
  String get orderPercentInvalid => '0 से 100 तक डालें';

  @override
  String get orderCharges => 'अतिरिक्त शुल्क';

  @override
  String get orderChargeLabel => 'शुल्क';

  @override
  String get orderChargeHint => 'जैसे भाड़ा';

  @override
  String get orderChargeAmount => 'रकम';

  @override
  String get orderChargeLabelRequired => 'शुल्क का नाम लिखें।';

  @override
  String get orderAddCharge => 'शुल्क जोड़ें';

  @override
  String get orderEstimate => 'अनुमानित कुल';

  @override
  String get orderEstimateUnknown => 'हर प्रोडक्ट की कीमत और मात्रा होने पर कुल दिखेगा।';

  @override
  String get orderDraftNote => 'पक्का होने तक ड्राफ़्ट से न कुछ रुकता है, न किसी पर कुछ बाकी होता है।';

  @override
  String get orderSaveDraft => 'ड्राफ़्ट सेव करें';

  @override
  String orderTooManyLines(int count) {
    return 'एक ऑर्डर में ज़्यादा से ज़्यादा $count प्रोडक्ट।';
  }

  @override
  String get orderEdit => 'बदलें';

  @override
  String get orderConfirm => 'पक्का करें';

  @override
  String get orderConfirmTitle => 'यह ऑर्डर पक्का करें?';

  @override
  String orderConfirmBody(String customer, String total) {
    return 'डिलीवरी के बाद $customer पर $total बाकी होगा। कीमतें अभी तय हो जाएँगी और ग्राहक की उधार सीमा जाँची जाएगी।';
  }

  @override
  String orderConfirmed(String number) {
    return 'ऑर्डर $number पक्का हुआ';
  }

  @override
  String get orderNeedsPriceTitle => 'कीमत नहीं है';

  @override
  String orderNeedsPrice(String products) {
    return 'इनकी कीमत डालें: $products। ड्राफ़्ट बदलकर कीमत जोड़ें।';
  }

  @override
  String get orderChangePromise => 'वादा और टिप्पणी';

  @override
  String get orderSaved => 'सेव हो गया';

  @override
  String get orderTotals => 'कुल';

  @override
  String get orderTotalUnknown => 'हर प्रोडक्ट की कीमत होने पर कुल दिखेगा।';

  @override
  String get orderAmount => 'रकम';

  @override
  String get orderTotal => 'कुल';

  @override
  String get orderNoPrice => 'कीमत नहीं';

  @override
  String orderAtPrice(String price) {
    return '$price पर';
  }

  @override
  String orderLineDiscount(String percent) {
    return '$percent% छूट';
  }

  @override
  String orderLineTax(String percent) {
    return '$percent% टैक्स';
  }

  @override
  String orderLineProgress(String dispatched, String cancelled, String left) {
    return 'भेजा $dispatched · रद्द $cancelled · बाकी $left';
  }

  @override
  String get orderCancellations => 'रद्द किया गया';

  @override
  String get orderDispatches => 'डिस्पैच';

  @override
  String get orderDispatchDraft => 'डिस्पैच ड्राफ़्ट';

  @override
  String get orderCancelTitle => 'मात्रा रद्द करें';

  @override
  String get orderCancelDraftTitle => 'ऑर्डर रद्द करें';

  @override
  String get orderCancelHelp =>
      'जो देना बाकी है उसे रद्द करें। जो भेजा जा चुका है वह वैसा ही रहेगा। कुछ बाकी न रहने पर ऑर्डर बंद हो जाएगा।';

  @override
  String get orderCancelDraftHelp => 'पूरा ड्राफ़्ट रद्द होगा।';

  @override
  String get orderCancelWarning => 'इसे वापस नहीं किया जा सकता।';

  @override
  String get orderCancelAction => 'रद्द करें';

  @override
  String get orderCancelled => 'रद्द हो गया';

  @override
  String get orderDispatchTitle => 'डिस्पैच बनाएँ';

  @override
  String get orderDispatchHelp =>
      'चुनी गई मात्रा का डिस्पैच ड्राफ़्ट बनेगा। डिस्पैच पक्का होने पर ही स्टॉक गोदाम से घटेगा।';

  @override
  String get orderDispatchAction => 'डिस्पैच बनाएँ';

  @override
  String get orderDispatchCreated => 'डिस्पैच ड्राफ़्ट बन गया। इसे डिस्पैच में पक्का करें।';

  @override
  String get orderEverythingLeft => 'जो कुछ बाकी है';

  @override
  String orderLeft(String quantity) {
    return 'बाकी: $quantity';
  }

  @override
  String get orderMoreThanLeft => 'बाकी से ज़्यादा';

  @override
  String get orderNothingChosen => 'कम से कम एक प्रोडक्ट की मात्रा डालें।';

  @override
  String get dispatchesSearchHint => 'डिस्पैच नंबर से खोजें';

  @override
  String get dispatchesEmpty => 'यहाँ कोई डिस्पैच नहीं।';

  @override
  String get dispatchStatusDispatched => 'भेजा गया';

  @override
  String get dispatchNew => 'नया डिस्पैच';

  @override
  String get dispatchEditTitle => 'डिस्पैच ड्राफ़्ट बदलें';

  @override
  String get dispatchDirectHelp =>
      'बिना ऑर्डर के भेजा गया माल। यह ड्राफ़्ट के रूप में सेव होता है; स्टॉक तभी घटता है जब डिस्पैच पक्का हो।';

  @override
  String get dispatchOrderEditHelp =>
      'मात्रा ऑर्डर में बाकी से ज़्यादा नहीं हो सकती। ऑर्डर के डिस्पैच में नया प्रोडक्ट नहीं जोड़ सकते।';

  @override
  String dispatchForOrder(String number) {
    return 'ऑर्डर $number के लिए';
  }

  @override
  String get dispatchDirect => 'बिना ऑर्डर के';

  @override
  String get dispatchDate => 'डिस्पैच की तारीख';

  @override
  String get dispatchDateDefault => 'जिस दिन पक्का हो';

  @override
  String get dispatchTransport => 'ट्रांसपोर्ट';

  @override
  String get dispatchVehicle => 'गाड़ी नंबर';

  @override
  String get dispatchDriver => 'ड्राइवर का नाम';

  @override
  String get dispatchDriverPhone => 'ड्राइवर का फ़ोन';

  @override
  String get dispatchTransportReference => 'एलआर या ट्रांसपोर्ट नंबर';

  @override
  String batchExpiredAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन पहले एक्सपायर',
      one: '1 दिन पहले एक्सपायर',
    );
    return '$_temp0';
  }

  @override
  String batchExpiresIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन में एक्सपायर',
      one: '1 दिन में एक्सपायर',
      zero: 'आज एक्सपायर',
    );
    return '$_temp0';
  }

  @override
  String get dispatchBatchesChoose => 'बैच चुनें';

  @override
  String get dispatchBatchesOffline =>
      'बैच चुनने के लिए इंटरनेट चाहिए। न चुनने पर सबसे पहले एक्सपायर होने वाले बैच लिए जाएँगे।';

  @override
  String get dispatchBatchesAuto => 'जल्दी एक्सपायर होने वाले पहले';

  @override
  String get dispatchBatchesUse => 'ये बैच लें';

  @override
  String get dispatchBatchesHelp =>
      'बताएँ किस बैच से कितना लेना है। या छोड़ दें: पक्का करने पर जल्दी एक्सपायर होने वाले बैच लिए जाएँगे।';

  @override
  String get dispatchBatchesNone => 'इस गोदाम में इस सामान के किसी बैच का स्टॉक नहीं है।';

  @override
  String get dispatchBatchesMustAddUp => 'बैचों का जोड़ सामान की मात्रा के बराबर होना चाहिए।';

  @override
  String get dispatchBatchesChosen => 'चुना गया';

  @override
  String dispatchBatchesOf(String chosen, String total) {
    return '$total में से $chosen';
  }

  @override
  String dispatchBatchAvailable(String quantity) {
    return 'स्टॉक में $quantity';
  }

  @override
  String dispatchBatchMoreThanStock(String quantity) {
    return 'अभी स्टॉक में सिर्फ़ $quantity';
  }

  @override
  String get dispatchBatchesPlanned => 'अभी पक्का करें तो जल्दी एक्सपायर होने वाले पहले:';

  @override
  String get dispatchBatchShort => 'चुने गए बैच का इस गोदाम में पूरा स्टॉक नहीं है। ड्राफ़्ट में दूसरे बैच चुनें।';

  @override
  String get dispatchExpiryNotice => 'कुछ बैच एक्सपायर हो गए हैं या जल्दी होने वाले हैं। नीचे सामान देखें।';

  @override
  String get dispatchBeforeBatches =>
      'यह माल शायद बैच का हिसाब शुरू होने से पहले भेजा गया था, इसलिए यहाँ स्टॉक में वापस नहीं जा सकता। वापसी दर्ज करें, उसे बट्टे खाते में डालें, फिर बैच के साथ नया स्टॉक दर्ज करें।';

  @override
  String returnBatchRestocked(String quantity) {
    return 'स्टॉक में वापस $quantity';
  }

  @override
  String get inspectBatchOrder => 'ऊपर दिए क्रम में बैचों में वापस जाएगा।';

  @override
  String get dispatchConfirmTitle => 'यह डिस्पैच पक्का करें?';

  @override
  String get dispatchConfirmHelp =>
      'स्टॉक अभी गोदाम से घटेगा और बिल बनेगा। पक्का डिस्पैच बदला नहीं जा सकता; गलती होने पर उसे वापस लिया जाता है।';

  @override
  String dispatchStockAfter(String now, String after) {
    return 'स्टॉक में $now, बाद में $after';
  }

  @override
  String get dispatchStockShort => 'स्टॉक कम है';

  @override
  String dispatchConfirmed(String number) {
    return 'डिस्पैच $number पक्का हुआ';
  }

  @override
  String get dispatchCancelTitle => 'डिस्पैच ड्राफ़्ट रद्द करें';

  @override
  String get dispatchCancelHelp => 'ड्राफ़्ट रद्द होगा; कोई स्टॉक नहीं हिला है। ऑर्डर में यह मात्रा बाकी रहेगी।';

  @override
  String get dispatchCancelled => 'डिस्पैच ड्राफ़्ट रद्द हुआ';

  @override
  String get dispatchReasonNotNeeded => 'ज़रूरत नहीं';

  @override
  String get dispatchReasonDuplicate => 'दोहरा';

  @override
  String get dispatchReasonWrongDetails => 'गलत जानकारी';

  @override
  String get reversalReasonWrongEntry => 'गलत एंट्री';

  @override
  String get reversalReasonWrongCustomer => 'गलत ग्राहक';

  @override
  String get reversalReasonWrongQuantity => 'गलत मात्रा';

  @override
  String get reversalReasonNotDelivered => 'डिलीवर नहीं हुआ';

  @override
  String get dispatchReverse => 'वापस लें';

  @override
  String get dispatchReverseTitle => 'डिस्पैच वापस लें';

  @override
  String get dispatchReverseHelp =>
      'गलती से दर्ज डिस्पैच के लिए: स्टॉक गोदाम में वापस आता है और ऑर्डर फिर खुल जाता है। ग्राहक जो माल लौटाए, उसे रिटर्न में दर्ज करें।';

  @override
  String get dispatchEverythingOut => 'ग्राहक के पास जो कुछ है';

  @override
  String get dispatchReversed => 'डिस्पैच वापस लिया गया';

  @override
  String dispatchReversibleUntil(String date) {
    return '$date तक वापस लिया जा सकता है';
  }

  @override
  String get dispatchWindowClosed => 'इस डिस्पैच को वापस लेने का समय निकल गया। इसकी जगह रिटर्न दर्ज करें।';

  @override
  String dispatchLineProgress(String reversed, String returned, String outstanding) {
    return 'वापस लिया $reversed · लौटाया $returned · ग्राहक के पास $outstanding';
  }

  @override
  String dispatchWithCustomer(String quantity) {
    return 'ग्राहक के पास: $quantity';
  }

  @override
  String get dispatchMoreThanWithCustomer => 'ग्राहक के पास इससे कम है';

  @override
  String get dispatchNothingOut => 'ग्राहक के पास कुछ बाकी नहीं।';

  @override
  String get dispatchReversals => 'वापसी';

  @override
  String get dispatchReturns => 'रिटर्न';

  @override
  String get dispatchHistory => 'इतिहास';

  @override
  String get dispatchOpenOrder => 'ऑर्डर खोलें';

  @override
  String historyLine(String action, String date) {
    return '$action · $date';
  }

  @override
  String get historyCreated => 'बनाया';

  @override
  String get historyEdited => 'बदला';

  @override
  String get historyConfirmed => 'पक्का किया';

  @override
  String get historyCancelled => 'रद्द किया';

  @override
  String get historyReversed => 'वापस लिया';

  @override
  String get historyReturnRecorded => 'रिटर्न दर्ज';

  @override
  String get historyInspected => 'जाँचा';

  @override
  String get returnRecord => 'रिटर्न दर्ज करें';

  @override
  String get returnHelp => 'ग्राहक ने जो माल लौटाया। जाँच के बाद ही यह स्टॉक में वापस जाता है।';

  @override
  String returnRecorded(String number) {
    return 'रिटर्न $number दर्ज हुआ';
  }

  @override
  String get creditNote => 'क्रेडिट नोट';

  @override
  String get creditNotePending => 'बाद में तय करें';

  @override
  String get creditNoteRequired => 'चाहिए';

  @override
  String get creditNoteNotRequired => 'नहीं चाहिए';

  @override
  String get returnsEmpty => 'यहाँ कोई रिटर्न नहीं।';

  @override
  String get returnStatusReceived => 'जाँच बाकी';

  @override
  String get returnStatusInspected => 'जाँचा गया';

  @override
  String get returnsPickDispatch => 'डिस्पैच चुनें';

  @override
  String get returnsNoDispatches => 'कोई पक्का डिस्पैच नहीं।';

  @override
  String get returnDraftTitle => 'रिटर्न';

  @override
  String returnForDispatch(String number) {
    return 'डिस्पैच $number';
  }

  @override
  String returnReceivedOn(String date) {
    return '$date को मिला';
  }

  @override
  String returnInspectedOn(String date) {
    return '$date को जाँचा';
  }

  @override
  String returnLineResult(String restocked, String writtenOff) {
    return 'स्टॉक में वापस $restocked · बट्टे खाते $writtenOff';
  }

  @override
  String get returnInspect => 'जाँचें';

  @override
  String get inspectTitle => 'रिटर्न जाँचें';

  @override
  String get inspectHelp =>
      'हर प्रोडक्ट में से कितना स्टॉक में वापस जा सकता है। बाकी कारण के साथ बट्टे खाते में जाता है।';

  @override
  String get inspectRestock => 'स्टॉक में वापस';

  @override
  String inspectReturned(String quantity) {
    return 'लौटाया $quantity';
  }

  @override
  String get inspectMoreThanReturned => 'लौटाए से ज़्यादा';

  @override
  String get inspectWriteOffReason => 'बाकी बट्टे खाते में क्यों';

  @override
  String get inspectWriteOffRequired => 'बाकी बट्टे खाते में डालने का कारण चुनें।';

  @override
  String get inspectFinal => 'सेव होने के बाद इसे बदला नहीं जा सकता।';

  @override
  String get inspectSave => 'जाँच सेव करें';

  @override
  String get inspectDone => 'रिटर्न जाँचा गया';

  @override
  String get inspectNote => 'जाँच का नोट (वैकल्पिक)';

  @override
  String get writeOffDefective => 'खराब';

  @override
  String get writeOffWrongItem => 'गलत सामान';

  @override
  String get settingsDispatch => 'डिस्पैच';

  @override
  String get settingsNearExpiry => 'एक्सपायरी चेतावनी';

  @override
  String get settingsNearExpiryHelp => 'एक्सपायरी से कितने दिन पहले बैच की चेतावनी मिले, डिस्पैच और रिपोर्ट में।';

  @override
  String get settingsNearExpiryInvalid => '0 से 3650 दिन डालें।';

  @override
  String settingsNearExpiryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन पहले',
      one: '1 दिन पहले',
      zero: 'एक्सपायरी के दिन',
    );
    return '$_temp0';
  }

  @override
  String get settingsReversalWindow => 'वापस लेने की समय सीमा';

  @override
  String get settingsReversalNoLimit => 'कोई सीमा नहीं';

  @override
  String settingsReversalDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
      one: '1 दिन',
      zero: 'अनुमति नहीं',
    );
    return '$_temp0';
  }

  @override
  String get settingsReversalHelp =>
      'डिस्पैच पक्का होने के कितने दिन बाद तक उसे वापस लिया जा सकता है। कोई सीमा न हो तो खाली छोड़ें।';

  @override
  String get settingsReversalDaysLabel => 'दिन';

  @override
  String get settingsReversalInvalid => '0 से 3650 दिन डालें, या खाली छोड़ें।';

  @override
  String get inspectNoteNeeded => 'जाँच का नोट (अन्य के लिए ज़रूरी)';

  @override
  String get invoicesSearchHint => 'बिल नंबर से खोजें';

  @override
  String get invoicesEmpty => 'यहाँ कोई बिल नहीं।';

  @override
  String get invoicesFilterOpen => 'बकाया';

  @override
  String get invoicesFilterOverdue => 'देय तिथि निकली';

  @override
  String get invoicesFilterReview => 'जाँच चाहिए';

  @override
  String get invoicesFilterSettled => 'चुकता';

  @override
  String get invoicesFilterPricePending => 'दाम बाकी';

  @override
  String invoiceDue(String date) {
    return '$date तक देय';
  }

  @override
  String get invoiceOutstanding => 'बकाया';

  @override
  String invoiceOutstandingShort(String amount) {
    return '$amount बकाया';
  }

  @override
  String get invoiceDate => 'बिल की तारीख';

  @override
  String get invoiceDueDate => 'देय तिथि';

  @override
  String get invoiceDueDefault => 'ग्राहक की भुगतान शर्तों से';

  @override
  String get invoiceGoods => 'माल';

  @override
  String get invoiceSource => 'दर्ज';

  @override
  String get invoiceSourceManual => 'डिस्पैचपे में';

  @override
  String get invoiceSourceExternal => 'दूसरे सिस्टम से, जैसे टैली';

  @override
  String get invoiceSourceImported => 'इम्पोर्ट किया';

  @override
  String get invoiceSourceDispatch => 'डिस्पैच से';

  @override
  String get invoiceSourceIssued => 'डिस्पैचपे में बनाया';

  @override
  String get invoiceReviewHelp =>
      'जुड़ा डिस्पैच वापस लिया गया। यह बिल जाँचें, ज़रूरत हो तो क्रेडिट नोट दें, फिर जाँच पूरी करें।';

  @override
  String get invoiceReviewResolve => 'जाँच पूरी करें';

  @override
  String get invoiceReviewNote => 'क्या किया गया';

  @override
  String get invoiceReviewNoteRequired => 'बताएँ क्या किया गया।';

  @override
  String get invoiceReviewed => 'जाँच पूरी हुई';

  @override
  String get invoiceLink => 'बिल जोड़ें';

  @override
  String get invoiceLinkHelp =>
      'इस डिस्पैच का बिल दर्ज करें (जैसे टैली में बना), या इस ग्राहक का पहले से दर्ज बिल चुनें।';

  @override
  String invoiceWorth(String goods, String discount, String tax) {
    return 'ऑर्डर के दाम से: माल $goods, छूट $discount, टैक्स $tax';
  }

  @override
  String get invoiceLinkNew => 'नया बिल';

  @override
  String get invoiceLinkExisting => 'पहले का बिल';

  @override
  String get invoiceNumber => 'बिल नंबर';

  @override
  String get invoiceNumberRequired => 'बिल नंबर डालें।';

  @override
  String get invoiceGoodsAmount => 'माल की रकम';

  @override
  String get invoiceDiscountAmount => 'छूट';

  @override
  String get invoiceTaxAmount => 'टैक्स';

  @override
  String get invoiceAmountInvalid => 'रुपये में रकम डालें, जैसे 28.50';

  @override
  String get invoiceChoose => 'बिल चुनें';

  @override
  String get invoiceChooseRequired => 'बिल चुनें।';

  @override
  String invoiceLinked(String number) {
    return 'बिल $number जुड़ गया';
  }

  @override
  String get invoiceLinkedInvoices => 'जुड़े बिल';

  @override
  String get invoiceNumberTaken =>
      'इस नंबर का बिल दूसरी जानकारी के साथ पहले से दर्ज है। उसे \"पहले का बिल\" में चुनें।';

  @override
  String get invoicesNoneToPick => 'इस ग्राहक का कोई बकाया बिल नहीं।';

  @override
  String get creditNotesTab => 'क्रेडिट नोट';

  @override
  String get adjustmentsTab => 'समायोजन';

  @override
  String get creditsPending => 'मंज़ूरी बाकी';

  @override
  String get creditApproved => 'मंज़ूर';

  @override
  String get creditRejected => 'नामंज़ूर';

  @override
  String get creditNotesEmpty => 'यहाँ कोई क्रेडिट नोट नहीं।';

  @override
  String get adjustmentsEmpty => 'यहाँ कोई समायोजन नहीं।';

  @override
  String get creditNoteNew => 'नया क्रेडिट नोट';

  @override
  String get adjustmentNew => 'नया समायोजन';

  @override
  String get creditReasonSalesReturn => 'माल वापसी';

  @override
  String get creditReasonPriceCorrection => 'दाम सुधार';

  @override
  String get creditReasonQualityClaim => 'गुणवत्ता शिकायत';

  @override
  String get creditReasonScheme => 'स्कीम';

  @override
  String get adjustmentTds => 'टीडीएस';

  @override
  String get adjustmentWriteOff => 'बट्टे खाते';

  @override
  String get adjustmentRoundOff => 'राउंड ऑफ़';

  @override
  String get creditOnAccount => 'खाते पर (बिना बिल)';

  @override
  String get creditInvoice => 'बिल';

  @override
  String get creditDate => 'तारीख';

  @override
  String get creditToday => 'आज';

  @override
  String get creditType => 'प्रकार';

  @override
  String get creditNoteHelp => 'मंज़ूरी के बाद ग्राहक का बकाया घटाता है। बिल पर यह बकाया से ज़्यादा नहीं हो सकता।';

  @override
  String get adjustmentHelp =>
      'कटा हुआ टीडीएस, दी गई छूट, राउंड ऑफ़ या बट्टे खाते की रकम के लिए। मंज़ूरी के बाद गिना जाता है।';

  @override
  String get adjustmentNoteNeeded => 'नोट (बट्टे खाते के लिए ज़रूरी)';

  @override
  String get creditAmountInvalid => 'शून्य से ज़्यादा रकम रुपये में डालें।';

  @override
  String creditForReturn(String number) {
    return 'रिटर्न $number के लिए';
  }

  @override
  String creditCreated(String number) {
    return '$number मंज़ूरी के लिए भेजा';
  }

  @override
  String get creditApprove => 'मंज़ूर करें';

  @override
  String get creditReject => 'नामंज़ूर करें';

  @override
  String creditApproveTitle(String number) {
    return '$number मंज़ूर करें?';
  }

  @override
  String creditApproveBody(String customer, String amount) {
    return '$customer का बकाया $amount कम होगा।';
  }

  @override
  String creditRejectTitle(String number) {
    return '$number नामंज़ूर करें?';
  }

  @override
  String get creditRejectBody => 'यह कभी नहीं गिना जाएगा।';

  @override
  String get creditOwnNeedsOther => 'आपकी बनाई चीज़ कोई और मंज़ूर करेगा।';

  @override
  String creditCreatedOn(String date) {
    return '$date को बनाया';
  }

  @override
  String get creditDecisionNote => 'फ़ैसले का नोट';

  @override
  String get statementTitle => 'खाता विवरण';

  @override
  String get statementFrom => 'से';

  @override
  String get statementTo => 'तक';

  @override
  String get statementFromStart => 'शुरू से';

  @override
  String get statementClosing => 'अंतिम बकाया';

  @override
  String statementBalance(String amount) {
    return 'बकाया $amount';
  }

  @override
  String get statementEmpty => 'इस अवधि में कोई एंट्री नहीं।';

  @override
  String statementTotals(String debit, String credit) {
    return 'नामे $debit · जमा $credit';
  }

  @override
  String statementAdjustment(String type) {
    return '$type समायोजन';
  }

  @override
  String get chargeOnTotal => 'कुल पर';

  @override
  String get chargePerUnit => 'प्रति यूनिट';

  @override
  String get chargeRate => 'प्रति यूनिट दर';

  @override
  String chargeComputed(String amount, String quantities) {
    return '$quantities पर = $amount';
  }

  @override
  String get chargeNoQuantities => 'पहले प्रोडक्ट की मात्रा डालें।';

  @override
  String get auditActivity => 'गतिविधि';

  @override
  String get auditEmpty => 'अभी कोई बदलाव दर्ज नहीं है।';

  @override
  String get auditSeeAll => 'पूरी गतिविधि देखें';

  @override
  String get auditLoadFailed => 'गतिविधि लोड नहीं हो सकी।';

  @override
  String get auditRecordHistory => 'इस रिकॉर्ड के सभी बदलाव';

  @override
  String auditEventTitle(String resource, String action) {
    return '$resource: $action';
  }

  @override
  String auditEventTitleNamed(String resource, String name, String action) {
    return '$resource $name: $action';
  }

  @override
  String auditByLine(String who, String when) {
    return '$who · $when';
  }

  @override
  String get auditByYou => 'आप';

  @override
  String get auditByMember => 'टीम का एक सदस्य';

  @override
  String get auditBySystem => 'DispatchPay (अपने-आप)';

  @override
  String auditBySystemFor(String name) {
    return 'अपने-आप, $name के लिए';
  }

  @override
  String get auditWho => 'किसने';

  @override
  String get auditWhen => 'कब';

  @override
  String get auditHow => 'कैसे';

  @override
  String get auditStartedBy => 'शुरू किया';

  @override
  String get auditApprovedBy => 'मंज़ूर किया';

  @override
  String get auditChanges => 'बदलाव';

  @override
  String get auditNoChanges => 'इस बदलाव में किसी फ़ील्ड का ब्योरा नहीं है।';

  @override
  String auditChange(String before, String after) {
    return '$before → $after';
  }

  @override
  String get auditNoValue => '(कुछ नहीं)';

  @override
  String get auditSourceManual => 'ऐप में';

  @override
  String get auditSourceVoice => 'आवाज़ से';

  @override
  String get auditSourceImport => 'इम्पोर्ट से';

  @override
  String get auditSourceSync => 'ऑफ़लाइन सिंक';

  @override
  String get auditSourceSystem => 'अपने-आप';

  @override
  String get auditResourceOrder => 'ऑर्डर';

  @override
  String get auditResourceDispatch => 'डिस्पैच';

  @override
  String get auditResourceReturn => 'वापसी';

  @override
  String get auditResourceInvoice => 'इनवॉइस';

  @override
  String get auditResourceStockEntry => 'स्टॉक एंट्री';

  @override
  String get auditResourceStockMovement => 'स्टॉक मूवमेंट';

  @override
  String get auditResourceBusiness => 'बिज़नेस';

  @override
  String get auditResourceProduct => 'प्रोडक्ट';

  @override
  String get auditResourceProductBatch => 'सामान का बैच';

  @override
  String get auditResourceCustomer => 'ग्राहक';

  @override
  String get auditResourceGodown => 'गोदाम';

  @override
  String get auditResourceWorker => 'कर्मचारी';

  @override
  String get auditResourceInvitation => 'आमंत्रण';

  @override
  String get auditResourceImport => 'इम्पोर्ट';

  @override
  String get auditResourceCreditNote => 'क्रेडिट नोट';

  @override
  String get auditResourceAdjustment => 'एडजस्टमेंट';

  @override
  String get auditActionApproved => 'मंज़ूर हुआ';

  @override
  String get auditActionRejected => 'नामंज़ूर हुआ';

  @override
  String get auditActionSuspended => 'निलंबित किया';

  @override
  String get auditActionReactivated => 'फिर से चालू किया';

  @override
  String get auditActionInvited => 'आमंत्रित किया';

  @override
  String get auditActionJoined => 'जुड़ गए';

  @override
  String get auditActionPermissionsChanged => 'अनुमतियाँ बदलीं';

  @override
  String get auditActionGodownsChanged => 'गोदाम बदले';

  @override
  String get auditActionAliasAdded => 'दूसरा नाम जोड़ा';

  @override
  String get auditActionConversionsChanged => 'यूनिट कन्वर्ज़न बदले';

  @override
  String get auditActionCheckStarted => 'जाँच शुरू हुई';

  @override
  String get auditActionChecked => 'जाँच पूरी हुई';

  @override
  String get auditActionImportStarted => 'इम्पोर्ट शुरू हुआ';

  @override
  String get auditActionImported => 'इम्पोर्ट हुआ';

  @override
  String get auditActionStockReceived => 'स्टॉक आया';

  @override
  String get auditActionOpeningStock => 'शुरुआती स्टॉक';

  @override
  String get auditActionAdjusted => 'एडजस्ट किया';

  @override
  String get auditActionRecorded => 'दर्ज किया';

  @override
  String get auditActionDispatched => 'माल भेजा';

  @override
  String get auditActionDispatchReversed => 'डिस्पैच पलटा';

  @override
  String get auditActionDispatchLinked => 'डिस्पैच जोड़ा';

  @override
  String get auditActionFlagged => 'जाँच के लिए चिह्नित';

  @override
  String get auditActionReviewCleared => 'जाँच पूरी';

  @override
  String get auditActionOpeningBalance => 'शुरुआती बकाया';

  @override
  String get auditActionSettingsChanged => 'सेटिंग्स बदलीं';

  @override
  String get featureBank => 'बैंक';

  @override
  String get importTypeBankStatement => 'बैंक स्टेटमेंट';

  @override
  String get importTypeBankStatementHelp => 'एक बैंक खाते में आया पैसा, बैंक की CSV फ़ाइल से।';

  @override
  String get linkOpenFailed => 'फ़ाइल नहीं खुल सकी। फिर से कोशिश करें।';

  @override
  String get invoiceOpeningBalance => 'शुरुआती बकाया';

  @override
  String get payMethodUpi => 'UPI';

  @override
  String get payMethodBankTransfer => 'बैंक ट्रांसफ़र';

  @override
  String get payMethodCheque => 'चेक';

  @override
  String get payMethodCash => 'नकद';

  @override
  String get payMethodOther => 'अन्य';

  @override
  String get claimStatusSubmitted => 'खुला';

  @override
  String get claimStatusReceived => 'मिल गया';

  @override
  String get claimStatusWithdrawn => 'वापस लिया';

  @override
  String get proofStatusAwaitingUpload => 'अपलोड हो रहा है';

  @override
  String get proofStatusPendingScan => 'जाँच हो रही है';

  @override
  String get proofStatusAvailable => 'तैयार';

  @override
  String get proofStatusRejected => 'अस्वीकृत';

  @override
  String get proofStatusExpired => 'अपलोड नहीं हुआ';

  @override
  String get cashStatusSettled => 'मिल गया';

  @override
  String get cashStatusReversed => 'रद्द';

  @override
  String get chequeStatusPending => 'बाकी';

  @override
  String get chequeStatusCleared => 'क्लियर';

  @override
  String get chequeStatusReturned => 'लौटा';

  @override
  String get bankCreditNeedsReview => 'जाँच ज़रूरी';

  @override
  String get bankCreditUnassigned => 'ग्राहक नहीं चुना';

  @override
  String get bankCreditAssigned => 'ग्राहक को दिया';

  @override
  String get bankCreditLinked => 'चेक का पैसा';

  @override
  String get bankCreditDuplicate => 'दोहराया';

  @override
  String get paySourceCash => 'नकद';

  @override
  String get paySourceCheque => 'चेक';

  @override
  String get paySourceBank => 'बैंक जमा';

  @override
  String get payEvidenceNone => 'कोई दावा नहीं';

  @override
  String get payEvidenceClaimed => 'दावा किया';

  @override
  String get payEvidenceVerified => 'पुष्टि हुई';

  @override
  String get payCaptureReceived => 'पैसा मिला';

  @override
  String get payCapturePending => 'क्लियर होना बाकी';

  @override
  String get payCaptureCleared => 'क्लियर';

  @override
  String get payCaptureReturned => 'लौटा';

  @override
  String get paySettled => 'जमा हुआ';

  @override
  String get payUnsettled => 'जमा नहीं हुआ';

  @override
  String get payReversed => 'रद्द';

  @override
  String get payAllocatedFull => 'पूरा लगाया';

  @override
  String get payAllocatedPartial => 'कुछ लगाया';

  @override
  String get payAllocatedNone => 'नहीं लगाया';

  @override
  String bankAccountLabel(String name, String last4) {
    return '$name ••$last4';
  }

  @override
  String get payReason => 'कारण';

  @override
  String get payReasonRequired => 'कारण लिखें।';

  @override
  String get payStatus => 'स्थिति';

  @override
  String get payApplied => 'इनवॉइस पर लगाया';

  @override
  String get payUnapplied => 'अभी लगाना बाकी';

  @override
  String get payAppliedTo => 'इन पर लगाया';

  @override
  String get payReversedOn => 'रद्द करने की तारीख';

  @override
  String get payReversedBy => 'किसने';

  @override
  String get payAnySettlement => 'कोई भी';

  @override
  String payOpenRecord(String kind) {
    return '$kind खोलें';
  }

  @override
  String paySettlementTitle(String number) {
    return 'भुगतान $number';
  }

  @override
  String get paymentsEmpty => 'अभी कोई पैसा दर्ज नहीं है।';

  @override
  String get paymentAnswersClaim => 'किस दावे का पैसा';

  @override
  String get paymentNoClaim => 'कोई नहीं';

  @override
  String get shareOverOutstanding => 'इस इनवॉइस के बकाया से ज़्यादा।';

  @override
  String get sharesTitle => 'इनवॉइस पर लगाएँ (वैकल्पिक)';

  @override
  String get sharesHelp => 'जो अभी नहीं लगाएँगे, वह ग्राहक के खाते में रहेगा और बाद में लगाया जा सकेगा।';

  @override
  String get sharesRemove => 'हटाएँ';

  @override
  String sharesOver(String amount) {
    return 'कुल मिलाकर $amount से ज़्यादा।';
  }

  @override
  String sharesLeft(String amount) {
    return '$amount बाद में लगाने के लिए बचा।';
  }

  @override
  String get sharesAdd => 'इनवॉइस जोड़ें';

  @override
  String get claimsHelp => 'दावा ग्राहक का कहना है कि उन्होंने भुगतान किया। पैसा आने तक इससे उनका बकाया कम नहीं होता।';

  @override
  String get claimsEmpty => 'यहाँ कोई दावा नहीं।';

  @override
  String get claimsNoneToPick => 'इस ग्राहक का इस तरह के भुगतान का कोई खुला दावा नहीं है।';

  @override
  String get claimChoose => 'दावा चुनें';

  @override
  String get claimNew => 'नया दावा';

  @override
  String get claimMethod => 'भुगतान का तरीका';

  @override
  String get claimReference => 'रेफ़रेंस';

  @override
  String get claimReferenceNeeded => 'रेफ़रेंस (UTR या चेक नंबर)';

  @override
  String get claimReferenceHelp => 'जैसा बैंक ऐप या चेक पर लिखा है।';

  @override
  String get claimReferenceRequired => 'इस तरह के भुगतान का रेफ़रेंस डालें।';

  @override
  String get claimPaidOn => 'भुगतान की तारीख';

  @override
  String get claimInvoices => 'कौन से इनवॉइस (वैकल्पिक)';

  @override
  String get claimInvoicesHelp => 'पैसा लगाने वाले के लिए संकेत; अभी कुछ नहीं लगाया जाता।';

  @override
  String get claimSubmit => 'दावा भेजें';

  @override
  String get claimNotMoney => 'यह सिर्फ़ दावा है। पैसा दर्ज होने पर ही ग्राहक का बकाया बदलेगा।';

  @override
  String get claimSubmittedBy => 'किसने भेजा';

  @override
  String get claimWithdrawTitle => 'यह दावा वापस लें?';

  @override
  String get claimWithdrawBody => 'यह इतिहास में रहेगा, पर कोई पैसा इससे नहीं जुड़ेगा।';

  @override
  String get claimWithdraw => 'वापस लें';

  @override
  String get claimWithdrawn => 'दावा वापस लिया गया।';

  @override
  String get claimWithdrawNote => 'वापस लेने का कारण';

  @override
  String get proofsTitle => 'स्क्रीनशॉट';

  @override
  String get proofsEmpty => 'अभी कोई स्क्रीनशॉट नहीं।';

  @override
  String get proofAdd => 'स्क्रीनशॉट जोड़ें';

  @override
  String get proofAdded => 'स्क्रीनशॉट जोड़ा गया।';

  @override
  String proofRejectedBecause(String reason) {
    return 'अस्वीकृत: $reason';
  }

  @override
  String get cashEmpty => 'यहाँ कोई नकद रसीद नहीं।';

  @override
  String get cashNew => 'नकद दर्ज करें';

  @override
  String get cashHelp => 'नकद दर्ज होते ही ग्राहक के बकाया में गिना जाता है।';

  @override
  String get cashReceivedOn => 'मिलने की तारीख';

  @override
  String get cashReceivedBy => 'किसने लिया';

  @override
  String get cashRecord => 'नकद दर्ज करें';

  @override
  String cashReverseTitle(String number) {
    return '$number रद्द करें?';
  }

  @override
  String cashReverseBody(String amount) {
    return '$amount अब नहीं गिना जाएगा और इससे लगाया गया सब हट जाएगा।';
  }

  @override
  String get cashReverse => 'रद्द करें';

  @override
  String get cashReversed => 'नकद रसीद रद्द की गई।';

  @override
  String get cashReversalTitle => 'रद्दीकरण';

  @override
  String get chequesEmpty => 'यहाँ कोई चेक नहीं।';

  @override
  String get chequeNew => 'चेक दर्ज करें';

  @override
  String get chequeHelp => 'चेक क्लियर होने पर ही ग्राहक के बकाया में गिना जाता है।';

  @override
  String get chequeRecord => 'चेक दर्ज करें';

  @override
  String get chequeNumber => 'चेक नंबर';

  @override
  String chequeNumberShort(String number) {
    return 'चेक $number';
  }

  @override
  String get chequeNumberInvalid => '6 अंकों का चेक नंबर डालें।';

  @override
  String get chequeDate => 'चेक की तारीख';

  @override
  String get chequeDateChoose => 'चेक पर लिखी तारीख चुनें';

  @override
  String get chequeDateRequired => 'चेक पर लिखी तारीख चुनें।';

  @override
  String get chequeBank => 'बैंक (वैकल्पिक)';

  @override
  String get chequeBranch => 'शाखा (वैकल्पिक)';

  @override
  String get chequeStale => 'पुराना';

  @override
  String get chequeStaleNote => 'यह चेक तीन महीने से पुराना है; बैंक शायद इसे न ले।';

  @override
  String get chequePostDated => 'आगे की तारीख का चेक: तारीख अभी आनी है।';

  @override
  String get chequePendingNote => 'बैंक का इंतज़ार। पैसा खाते में आने पर इसे क्लियर करें।';

  @override
  String get chequePresentation => 'कितनी बार जमा किया';

  @override
  String get chequeClear => 'क्लियर करें';

  @override
  String chequeClearHelp(String customer, String amount, String number) {
    return '$customer का $amount का चेक $number खाते में आ गया।';
  }

  @override
  String get chequeCleared => 'चेक क्लियर हुआ।';

  @override
  String get chequeClearedOn => 'क्लियर होने की तारीख';

  @override
  String get chequeClearedBy => 'किसने क्लियर किया';

  @override
  String get chequeBankReference => 'बैंक रेफ़रेंस';

  @override
  String get chequeReferenceRequired => 'जमा का बैंक रेफ़रेंस डालें।';

  @override
  String chequeClearanceTitle(int presentation) {
    return 'क्लियर (बार $presentation)';
  }

  @override
  String get chequeReturn => 'लौटा';

  @override
  String get chequeReturnTitle => 'लौटा हुआ दर्ज करें?';

  @override
  String get chequeReturnBody => 'बैंक ने चेक बिना भुगतान के लौटा दिया।';

  @override
  String get chequeReturnClearedBody =>
      'बैंक ने क्लियर होने के बाद चेक लौटा दिया। इसका पैसा अब नहीं गिना जाएगा और इससे लगाया गया सब हट जाएगा।';

  @override
  String get chequeReturned => 'चेक लौटा हुआ दर्ज किया गया।';

  @override
  String get chequeReturnedOn => 'लौटने की तारीख';

  @override
  String chequeReturnedTitle(int presentation) {
    return 'लौटा (बार $presentation)';
  }

  @override
  String get chequeRepresent => 'फिर से जमा करें';

  @override
  String get chequeRepresented => 'चेक फिर से बाकी में है।';

  @override
  String get bankAccounts => 'खाते';

  @override
  String get bankAccount => 'बैंक खाता';

  @override
  String get bankAccountsEmpty => 'अभी कोई बैंक खाता नहीं। मालिक इन्हें जोड़ते हैं।';

  @override
  String get bankAccountsEmptyOwner => 'अभी कोई बैंक खाता नहीं। वे खाते जोड़ें जिनमें ग्राहक पैसा भेजते हैं।';

  @override
  String get bankAdd => 'खाता जोड़ें';

  @override
  String get bankAccountName => 'नाम';

  @override
  String get bankNameRequired => 'खाते का नाम डालें।';

  @override
  String get bankLast4 => 'आखिरी 4 अंक (वैकल्पिक)';

  @override
  String get bankLast4Invalid => 'ठीक 4 अंक डालें।';

  @override
  String get bankArchive => 'संग्रहित करें';

  @override
  String get bankArchiveTitle => 'यह खाता संग्रहित करें?';

  @override
  String bankArchiveBody(String account) {
    return '$account में नए स्टेटमेंट नहीं आ सकेंगे। उसकी जमा राशियाँ बनी रहेंगी।';
  }

  @override
  String get bankArchived => 'खाता संग्रहित किया गया।';

  @override
  String get bankArchivedLabel => 'संग्रहित';

  @override
  String get bankImportStatement => 'स्टेटमेंट आयात करें';

  @override
  String get bankImportHelp =>
      'खाता और बैंक से डाउनलोड की गई CSV स्टेटमेंट चुनें। हर जमा राशि ग्राहक को देने लायक पैसा बनेगी; जाँची गई पंक्तियाँ आयात करने तक कुछ सेव नहीं होता।';

  @override
  String get bankImportNoAccount => 'पहले एक बैंक खाता जोड़ें।';

  @override
  String get bankResultCredits => 'जमा राशियाँ';

  @override
  String get bankResultNeedsReview => 'जाँच ज़रूरी';

  @override
  String get bankResultCheques => 'चेक से मिलीं';

  @override
  String get bankResultDebits => 'निकासी (छोड़ी गई)';

  @override
  String get bankResultSkipped => 'छोड़ी गई पंक्तियाँ';

  @override
  String get bankCreditsEmpty => 'यहाँ कोई बैंक जमा नहीं।';

  @override
  String get bankNoCustomer => 'ग्राहक नहीं चुना';

  @override
  String get bankTxnDate => 'जमा होने की तारीख';

  @override
  String get bankReviewedBy => 'किसने जाँचा';

  @override
  String get bankPaymentsTitle => 'भुगतान';

  @override
  String bankNeedsReviewNote(String reason) {
    return 'यह किसी दूसरी जमा राशि को दोहरा सकती है: $reason';
  }

  @override
  String get bankUnassignedNote => 'यह पैसा उस ग्राहक को दें जिसने भेजा।';

  @override
  String get bankConfirm => 'दोहराया नहीं';

  @override
  String get bankConfirmTitle => 'यह जमा राशि रखें?';

  @override
  String get bankConfirmBody => 'यह अलग पैसा है, ग्राहक का इंतज़ार कर रहा है।';

  @override
  String get bankConfirmed => 'जमा राशि रखी गई।';

  @override
  String get bankMarkDuplicate => 'दोहराया';

  @override
  String get bankMarkedDuplicate => 'दोहराया हुआ चिह्नित किया।';

  @override
  String get bankChooseOriginal => 'यह किस जमा राशि को दोहराती है?';

  @override
  String get bankAssign => 'ग्राहक को दें';

  @override
  String bankAssignHelp(String amount, String reference) {
    return '$amount रेफ़रेंस $reference के साथ जमा हुए।';
  }

  @override
  String get bankAssigned => 'ग्राहक को दिया गया।';

  @override
  String get bankUnassign => 'वापस लें';

  @override
  String get bankUnassignTitle => 'यह पैसा वापस लें?';

  @override
  String bankUnassignBody(String customer) {
    return 'यह $customer के लिए नहीं गिना जाएगा और इससे लगाया गया सब हट जाएगा।';
  }

  @override
  String get bankUnassigned => 'पैसा वापस लिया गया।';

  @override
  String get errorDuplicatePaymentReference => 'इस रेफ़रेंस का दावा पहले से है।';

  @override
  String get errorProofLimitReached => 'इस दावे में पहले ही सबसे ज़्यादा स्क्रीनशॉट हैं।';

  @override
  String get errorInvalidClaimState => 'यह दावा बदल गया है। रीफ़्रेश करके फिर कोशिश करें।';

  @override
  String get errorInvalidPaymentState => 'यह पैसा बदल गया है। रीफ़्रेश करके फिर कोशिश करें।';

  @override
  String get errorOverAllocation => 'यह लगाने के लिए बचे पैसे से, या किसी इनवॉइस के बकाया से ज़्यादा है।';

  @override
  String get errorInvalidChequeState => 'यह चेक बदल गया है। रीफ़्रेश करके फिर कोशिश करें।';

  @override
  String get errorDuplicateCheque => 'यह चेक पहले से दर्ज है।';

  @override
  String get errorDuplicateBankReference => 'यह बैंक रेफ़रेंस पहले से इस्तेमाल हुआ है।';

  @override
  String get errorDuplicateBankAccount => 'इस नाम का खाता पहले से है।';

  @override
  String get errorInvalidCreditState => 'यह बैंक जमा बदल गई है। रीफ़्रेश करके फिर कोशिश करें।';

  @override
  String get matchTitle => 'इनवॉइस पर लगाएँ';

  @override
  String get matchOpen => 'इनवॉइस पर लगाएँ';

  @override
  String get matchLeft => 'लगाना बाकी';

  @override
  String get matchNotAllocatable => 'यह पैसा पुष्टि और जमा होने के बाद ही लगाया जा सकता है (जैसे चेक क्लियर होने पर)।';

  @override
  String get matchAllApplied => 'यह सारा पैसा लगाया जा चुका है।';

  @override
  String get matchSuggestions => 'सुझाए गए इनवॉइस';

  @override
  String get matchNoSuggestions => 'कोई इनवॉइस साफ़ नहीं दिखता। हाथ से लगाएँ।';

  @override
  String get matchStrong => 'पक्का मेल';

  @override
  String get matchWeak => 'कमज़ोर मेल';

  @override
  String get matchWeakNote => 'सिर्फ़ रकम मिलती है। लगाने से पहले ग्राहक से पूछ लें।';

  @override
  String get matchRuleClaimHint => 'ग्राहक ने यह इनवॉइस बताया';

  @override
  String get matchRuleInvoiceReference => 'रेफ़रेंस में यह इनवॉइस है';

  @override
  String get matchRuleOldestOpen => 'सबसे पुराना खुला इनवॉइस';

  @override
  String get matchRuleAmountEqual => 'रकम बराबर';

  @override
  String matchDue(String date) {
    return 'देय $date';
  }

  @override
  String matchSuggested(String amount) {
    return 'सुझाव: $amount';
  }

  @override
  String get matchApprove => 'लगाएँ';

  @override
  String get matchApproveTitle => 'इस इनवॉइस पर लगाएँ?';

  @override
  String matchApproveBody(String invoice) {
    return 'इस पैसे में से कितना $invoice पर लगेगा?';
  }

  @override
  String matchAtMost(String amount) {
    return 'ज़्यादा से ज़्यादा $amount।';
  }

  @override
  String get matchApproved => 'इनवॉइस पर लगाया गया।';

  @override
  String get matchReject => 'यह नहीं';

  @override
  String get matchRejectTitle => 'यह सुझाव ठुकराएँ?';

  @override
  String matchRejectBody(String invoice) {
    return 'जब तक कुछ बदले नहीं, $invoice इस पैसे के लिए फिर नहीं सुझाया जाएगा।';
  }

  @override
  String get matchRejected => 'सुझाव ठुकराया गया।';

  @override
  String matchRejectedBecause(String reason) {
    return 'ठुकराया: $reason';
  }

  @override
  String get matchByHand => 'हाथ से लगाएँ';

  @override
  String get matchDecisions => 'फ़ैसले';

  @override
  String matchDecisionApproved(String invoice) {
    return '$invoice पर लगाया';
  }

  @override
  String matchDecisionRejected(String invoice) {
    return '$invoice ठुकराया';
  }

  @override
  String allocateHelp(String customer, String amount) {
    return '$customer के पास लगाने के लिए $amount हैं। इनवॉइस और हर एक पर रकम चुनें; बाकी बाद के लिए रहेगा।';
  }

  @override
  String get allocateOn => 'लगाने की तारीख';

  @override
  String get allocateApply => 'लगाएँ';

  @override
  String get allocateNothing => 'कम से कम एक इनवॉइस जोड़ें।';

  @override
  String get allocateDone => 'इनवॉइस पर लगाया गया।';

  @override
  String get allocationsEmpty => 'यहाँ कुछ नहीं लगाया गया।';

  @override
  String get allocationActive => 'लगाया';

  @override
  String allocationFrom(String number) {
    return '$number से';
  }

  @override
  String get allocationToInvoice => 'इनवॉइस';

  @override
  String get allocationFromMoney => 'मिला पैसा';

  @override
  String get allocationHow => 'कैसे';

  @override
  String get allocationBy => 'किसने';

  @override
  String get allocationSourceReceipt => 'पैसा दर्ज करते समय';

  @override
  String get allocationSourceManual => 'हाथ से';

  @override
  String get allocationSourceMatching => 'सुझाव से';

  @override
  String get allocationReverse => 'वापस लें';

  @override
  String get allocationReverseTitle => 'इसे वापस लें?';

  @override
  String allocationReverseBody(String invoice) {
    return '$invoice पर इतनी रकम फिर बकाया हो जाएगी, और पैसा फिर लगाने के लिए रहेगा।';
  }

  @override
  String get allocationReversed => 'वापस लिया गया।';

  @override
  String get advancesTitle => 'अग्रिम';

  @override
  String get advancesHelp => 'ग्राहक का वह पैसा और क्रेडिट नोट जो अभी किसी इनवॉइस पर नहीं लगे।';

  @override
  String get advancesEmpty => 'लगाने के लिए कुछ बाकी नहीं।';

  @override
  String get advanceTypePayment => 'पैसा';

  @override
  String advanceOf(String amount) {
    return '$amount में से';
  }

  @override
  String get invoicePaid => 'भुगतान हुआ';

  @override
  String get invoicePaymentsApplied => 'लगाए गए भुगतान';

  @override
  String get statementCheque => 'चेक';

  @override
  String get statementReceiptReversed => 'भुगतान रद्द';

  @override
  String get errorInvalidAllocationState => 'यह पहले ही वापस लिया जा चुका है। देखने के लिए रीफ़्रेश करें।';

  @override
  String get voiceHelp =>
      'बोलें या टाइप करें कि क्या करना है, जैसे “रमेश से पाँच हज़ार कैश मिले”। आप जाँच कर पक्का करें, तभी कुछ होगा।';

  @override
  String get voiceHindi => 'हिंदी';

  @override
  String get voiceEnglish => 'अंग्रेज़ी';

  @override
  String get voiceTranscript => 'क्या करना है';

  @override
  String get voiceTranscriptHint => 'शर्मा जी को कल 10 कार्टन लक्स भेजना';

  @override
  String get voiceEmpty => 'पहले लिखें कि क्या करना है।';

  @override
  String get voiceSend => 'भेजें';

  @override
  String get voiceRecent => 'हाल के';

  @override
  String get voiceStatusReceived => 'पढ़ा जा रहा है';

  @override
  String get voiceStatusNeedsClarification => 'जवाब चाहिए';

  @override
  String get voiceStatusReady => 'पक्का करने को तैयार';

  @override
  String get voiceStatusAnswered => 'जवाब मिला';

  @override
  String get voiceStatusNeedsSplit => 'कई काम एक साथ';

  @override
  String get voiceStatusUnsupported => 'समर्थित नहीं';

  @override
  String get voiceStatusFailed => 'विफल';

  @override
  String get voiceStatusExecuted => 'हो गया';

  @override
  String get voiceStatusCancelled => 'रद्द';

  @override
  String get voiceStatusExpired => 'समय खत्म';

  @override
  String get voiceIntentCreateOrder => 'नया ऑर्डर';

  @override
  String get voiceIntentCreateDispatch => 'माल भेजना';

  @override
  String get voiceIntentCashReceipt => 'नकद मिला';

  @override
  String get voiceIntentPaymentClaim => 'भुगतान दावा';

  @override
  String get voiceIntentUnknown => 'वॉइस कमांड';

  @override
  String get voiceEffectOrder => 'पक्का करने पर एक ड्राफ़्ट ऑर्डर बनेगा। ऑर्डर पक्का करने से पहले आप उसे बदल सकते हैं।';

  @override
  String get voiceEffectDispatch => 'पक्का करने पर एक ड्राफ़्ट डिस्पैच बनेगा। स्टॉक तभी घटेगा जब डिस्पैच पक्का होगा।';

  @override
  String get voiceEffectCash => 'पक्का करने पर यह नकद ग्राहक से मिला दर्ज होगा।';

  @override
  String get voiceEffectClaim => 'पक्का करने पर ग्राहक का दावा दर्ज होगा। यह मिला हुआ पैसा नहीं है।';

  @override
  String voiceEffectOther(String action) {
    return 'पक्का करने पर यह होगा: $action।';
  }

  @override
  String get voiceNothingYet => 'अभी कुछ नहीं हुआ है।';

  @override
  String get voiceAnswerFirst => 'पहले नीचे के सवालों के जवाब दें।';

  @override
  String get voiceOpenItems => 'सवाल';

  @override
  String voiceHeard(String words) {
    return 'सुना “$words”';
  }

  @override
  String get voiceReasonMultiple => 'एक से ज़्यादा मेल';

  @override
  String get voiceReasonNotFound => 'नहीं मिला';

  @override
  String get voiceReasonMissing => 'बताया नहीं गया';

  @override
  String get voiceReasonConfirmUnit => 'इकाई पक्की करें';

  @override
  String get voiceRestate => 'इसे यहाँ ठीक नहीं किया जा सकता। रद्द करके फिर से बोलें, या हाथ से दर्ज करें।';

  @override
  String get voiceRestateItems =>
      'कोई आइटम सुनाई नहीं दिया। शब्दों में आइटम जोड़ें (जैसे “10 किलो चावल”) और फिर भेजें।';

  @override
  String get voiceNoMatch => 'आपके रिकॉर्ड में कोई मिलान नहीं मिला।';

  @override
  String get voiceAddCustomer => 'यह ग्राहक जोड़ें';

  @override
  String get voiceAddProduct => 'यह प्रोडक्ट जोड़ें';

  @override
  String get voiceNotInListCustomer => 'सूची में नहीं है? ग्राहक जोड़ें';

  @override
  String get voiceNotInListProduct => 'सूची में नहीं है? प्रोडक्ट जोड़ें';

  @override
  String voiceAdded(String name) {
    return '$name जोड़ा गया। इसे इस्तेमाल करने के लिए कमांड दोबारा पढ़वाएँ।';
  }

  @override
  String get voiceReadAgain => 'दोबारा पढ़ें';

  @override
  String get voiceAskToAdd => 'मालिक से इसे जोड़ने को कहें, फिर कमांड दोबारा भेजें।';

  @override
  String get voiceAnswer => 'जवाब सेव करें';

  @override
  String get voiceConfirm => 'पक्का करें';

  @override
  String get voiceCancel => 'कमांड रद्द करें';

  @override
  String get voiceKeep => 'रहने दें';

  @override
  String get voiceCancelTitle => 'यह कमांड रद्द करें?';

  @override
  String get voiceCancelBody => 'कुछ भी नहीं बनेगा।';

  @override
  String get voiceCancelled => 'कमांड रद्द हुई।';

  @override
  String get voiceCancelledNote => 'यह कमांड रद्द हुई। कुछ नहीं बना।';

  @override
  String get voiceReading => 'आपकी बात समझी जा रही है…';

  @override
  String get voiceCheckAgain => 'फिर देखें';

  @override
  String voiceExpires(String time) {
    return '$time से पहले पक्का करें।';
  }

  @override
  String get voiceProposalChanged => 'प्रस्ताव बदल गया। यह नया वाला है।';

  @override
  String get voiceDone => 'हो गया। यह बना है।';

  @override
  String get voiceCreated => 'इस कमांड से बना';

  @override
  String get voiceAnswerTitle => 'जवाब';

  @override
  String get voiceNoAnswer => 'जवाब पढ़ा नहीं जा सका। बाद में कोशिश करें।';

  @override
  String get voiceSplit => 'इसमें एक से ज़्यादा काम थे। एक बार में एक बात कहें।';

  @override
  String get voiceUnsupported => 'यह अभी आवाज़ से नहीं हो सकता।';

  @override
  String get voiceExpired => 'यह कमांड बहुत देर रुकी रही और खत्म हो गई। कुछ नहीं बना।';

  @override
  String get voiceFailed => 'यह कमांड समझी नहीं जा सकी। कुछ नहीं बना।';

  @override
  String get voiceEditResend => 'बदलकर फिर भेजें';

  @override
  String get voiceOrByHand => 'या मेनू से हाथ से दर्ज करें।';

  @override
  String get errorInvalidVoiceState => 'यह कमांड आगे बढ़ चुकी है। देखने के लिए रीफ़्रेश करें।';

  @override
  String get speechSpeak => 'बोलें';

  @override
  String get speechDiscard => 'हटाएँ';

  @override
  String speechListening(int seconds) {
    return 'सुन रहे हैं… $seconds सेकंड। बोल लें तो हो गया दबाएँ।';
  }

  @override
  String get speechTranscribing => 'आपकी बात इसी फ़ोन पर लिखी जा रही है…';

  @override
  String get speechPreparing => 'बोलने की सुविधा तैयार हो रही है…';

  @override
  String get speechTooShort => 'यह बहुत छोटा था। थोड़ा ज़्यादा बोलकर फिर कोशिश करें।';

  @override
  String get speechNothingHeard => 'कुछ सुनाई नहीं दिया। फ़ोन के पास बोलकर फिर कोशिश करें, या टाइप करें।';

  @override
  String get speechFailed => 'बोली गई बात लिखी नहीं जा सकी। फिर कोशिश करें या टाइप करें।';

  @override
  String get speechUnsupported => 'इस फ़ोन पर बोलने की सुविधा नहीं है। क्या करना है, टाइप करें।';

  @override
  String get speechMicTitle => 'माइक्रोफ़ोन इस्तेमाल करें?';

  @override
  String get speechMicBody =>
      'DispatchPay सिर्फ़ तभी सुनता है जब आप कोई निर्देश बोलते हैं। आपकी आवाज़ इसी फ़ोन पर लिखी जाती है। रिकॉर्डिंग कहीं भेजी नहीं जाती और रखी भी नहीं जाती।';

  @override
  String get speechContinue => 'आगे बढ़ें';

  @override
  String get speechNotNow => 'अभी नहीं';

  @override
  String get speechMicBlocked =>
      'DispatchPay के लिए माइक्रोफ़ोन बंद है। निर्देश बोलने के लिए सेटिंग में इसे चालू करें, या टाइप करें।';

  @override
  String get speechOpenSettings => 'सेटिंग खोलें';

  @override
  String get speechDownloadTitle => 'बोलने की सुविधा एक बार डाउनलोड करें?';

  @override
  String speechDownloadBody(String size) {
    return 'बोलने के लिए एक बार $size डाउनलोड करना होगा। उसके बाद यह इस फ़ोन पर बिना इंटरनेट के चलेगा।';
  }

  @override
  String get speechMobileData => 'आप मोबाइल डेटा पर हैं। हो सके तो Wi-Fi इस्तेमाल करें।';

  @override
  String get speechDownload => 'डाउनलोड करें';

  @override
  String speechDownloading(int percent) {
    return 'बोलने की सुविधा डाउनलोड हो रही है… $percent%';
  }

  @override
  String get speechDamaged => 'डाउनलोड खराब था, इसलिए हटा दिया गया। फिर कोशिश करें।';

  @override
  String get speechDownloadFailed => 'डाउनलोड रुक गया। फिर कोशिश करें; यह वहीं से आगे चलेगा।';

  @override
  String get speechStoppedInBackground => 'ऐप छोड़ने से रिकॉर्डिंग रुक गई। कुछ भी रखा नहीं गया।';

  @override
  String get speechSettings => 'बोलने की सेटिंग';

  @override
  String get speechModelsHelp =>
      'चुनें कि बोली गई बात कैसे लिखी जाए। ज़्यादा सटीक विकल्प बड़े होते हैं और ज़्यादा समय लेते हैं। सब कुछ इसी फ़ोन पर चलता है।';

  @override
  String get speechModelFast => 'तेज़';

  @override
  String get speechModelBalanced => 'संतुलित';

  @override
  String get speechModelAccurate => 'सबसे सटीक';

  @override
  String speechMegabytes(int count) {
    return '$count MB';
  }

  @override
  String get speechDownloaded => 'डाउनलोड हो चुका';

  @override
  String get speechDelete => 'डाउनलोड हटाएँ';

  @override
  String get speechDeleted => 'हटा दिया गया।';

  @override
  String get invoicePricePendingTitle => 'दाम बाकी हैं';

  @override
  String invoicePricePendingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लाइनों का दाम अभी नहीं है',
      one: '1 लाइन का दाम अभी नहीं है',
    );
    return '$_temp0। हर लाइन का दाम भरने तक इस बिल पर कुछ बकाया नहीं है।';
  }

  @override
  String get invoiceAddPrices => 'दाम भरें';

  @override
  String get invoiceLineNoPrice => 'दाम अभी नहीं';

  @override
  String invoiceLineQuantityPrice(String quantity, String unit, String price) {
    return '$quantity $unit × $price';
  }

  @override
  String invoiceLineRates(String discount, String tax) {
    return 'छूट $discount% · टैक्स $tax%';
  }

  @override
  String get invoicePriceTitle => 'दाम भरें';

  @override
  String get invoicePriceHelp =>
      'दाम हर लाइन की इकाई के हिसाब से हैं। हर लाइन का दाम भरते ही बिल बकाया हो जाता है; उसके बाद यह सिर्फ़ क्रेडिट नोट और एडजस्टमेंट से बदलता है।';

  @override
  String get invoicePriceRequired => 'दाम भरें';

  @override
  String get invoicePriceSave => 'दाम सेव करें';

  @override
  String get invoicePricesSaved => 'दाम सेव हुए';

  @override
  String invoiceNowOwed(String number) {
    return 'बिल $number के दाम भर गए, अब यह बकाया है';
  }

  @override
  String get invoiceTotalZero => 'कुल शून्य नहीं हो सकता';

  @override
  String get invoiceNew => 'नया बिल';

  @override
  String get invoiceIssueHelp =>
      'डिस्पैच के बिलों जैसा नंबर मिलता है। बिना दाम वाली लाइन प्रोडक्ट का दाम लेती है; प्रोडक्ट का भी दाम न हो तो बिल दाम का इंतज़ार करता है।';

  @override
  String get invoiceIssue => 'बिल बनाएँ';

  @override
  String invoiceIssued(String number) {
    return 'बिल $number बना';
  }

  @override
  String get invoiceDueFromTerms => 'भुगतान शर्तों से';

  @override
  String get invoiceDueBeforeDate => 'देय तिथि बिल की तारीख से पहले नहीं हो सकती';

  @override
  String get invoiceFromDispatch => 'डिस्पैच पक्का होते ही अपने-आप बिल बना।';

  @override
  String get creditSourceReturn => 'रिटर्न से बना';

  @override
  String get creditReturnedGoods => 'लौटाया माल';

  @override
  String get creditReprice => 'दाम बदलें';

  @override
  String get creditRepriceHelp =>
      'लौटाए हर सामान का दाम उसकी बिल लाइन से लिया गया है। क्रेडिट नोट मंज़ूर होने तक यहाँ दाम बदलें; रकम उसी हिसाब से बदलेगी।';

  @override
  String get creditRepriced => 'दाम बदले';

  @override
  String get returnCreditNoteBuilt => 'इस माल के लिए क्रेडिट नोट बना';

  @override
  String get inspectCreditNoteAuto =>
      'सेव करते ही लौटाए माल का क्रेडिट नोट बिल के दामों से बनेगा और मंज़ूरी का इंतज़ार करेगा।';

  @override
  String get notificationsAll => 'सभी';

  @override
  String get notificationsUnread => 'बिना पढ़े';

  @override
  String get notificationsEmpty => 'कोई सूचना नहीं।';

  @override
  String get notificationsUnreadEmpty => 'कोई बिना पढ़ी सूचना नहीं।';

  @override
  String get notificationsMarkAllRead => 'सब पढ़ा हुआ करें';

  @override
  String notificationsMarkedAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सूचनाएँ पढ़ी हुई की गईं',
      one: '1 सूचना पढ़ी हुई की गई',
      zero: 'कुछ भी बिना पढ़ा नहीं था',
    );
    return '$_temp0';
  }

  @override
  String notificationsUnreadTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बिना पढ़ी सूचनाएँ',
      one: '1 बिना पढ़ी सूचना',
    );
    return '$_temp0';
  }

  @override
  String reportsAsOf(String date) {
    return '$date तक';
  }

  @override
  String get reportsAsOfToday => 'आज तक';

  @override
  String get reportsToday => 'आज';

  @override
  String get reportSummaryTab => 'सारांश';

  @override
  String get reportAgingTab => 'बकाया की उम्र';

  @override
  String get reportNearExpiryTab => 'जल्दी एक्सपायर';

  @override
  String get nearExpiryDefaultDays => 'सेटिंग वाले दिन';

  @override
  String nearExpiryWithin(int days) {
    return '$days दिन के अंदर';
  }

  @override
  String get nearExpiryExpiredBatches => 'एक्सपायर बैच';

  @override
  String get nearExpirySoonBatches => 'जल्दी एक्सपायर होने वाले';

  @override
  String get nearExpiryExpiredValue => 'एक्सपायर माल की कीमत';

  @override
  String get nearExpirySoonValue => 'जल्दी एक्सपायर माल की कीमत';

  @override
  String nearExpiryHelp(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'स्टॉक के बैच जो एक्सपायर हो चुके हैं या $days दिन में होंगे।',
      one: 'स्टॉक के बैच जो एक्सपायर हो चुके हैं या 1 दिन में होंगे।',
      zero: 'स्टॉक के बैच जो एक्सपायर हो चुके हैं या उसी दिन होंगे।',
    );
    return '$_temp0';
  }

  @override
  String get nearExpiryEmpty => 'चिंता वाला कोई बैच नहीं।';

  @override
  String get exportsNearExpiryHelp => 'सेटिंग वाले एक्सपायरी चेतावनी के दिन, आपके सभी गोदामों के लिए।';

  @override
  String get reportUnmatchedTab => 'बिना मिलान की रकम';

  @override
  String get reportSummaryHelp =>
      'दिन के अंत में ग्राहकों पर कितना बकाया है। जिन बिलों के दाम बाकी हैं, वे इसमें नहीं हैं।';

  @override
  String get reportTotalOutstanding => 'कुल बकाया';

  @override
  String get reportOverdueAmount => 'देय तिथि निकली';

  @override
  String get reportOpenInvoices => 'बकाया बिल';

  @override
  String get reportOverdueInvoices => 'देय तिथि निकले बिल';

  @override
  String get reportCustomersOwing => 'बकाया वाले ग्राहक';

  @override
  String get agingNotDue => 'अभी देय नहीं';

  @override
  String get aging1To30 => '1–30 दिन देर';

  @override
  String get aging31To60 => '31–60 दिन देर';

  @override
  String get aging61To90 => '61–90 दिन देर';

  @override
  String get agingOver90 => '90 दिन से ज़्यादा देर';

  @override
  String get agingAllCustomers => 'सभी ग्राहक';

  @override
  String agingOpenInvoices(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count बकाया बिल', one: '1 बकाया बिल');
    return '$_temp0';
  }

  @override
  String get agingEmpty => 'किसी ग्राहक पर कुछ बकाया नहीं।';

  @override
  String get unmatchedHelp => 'मिली या दावा की गई रकम जो अभी बिलों से नहीं मिलाई गई।';

  @override
  String get unmatchedPayments => 'भुगतान जो अभी लगाए नहीं गए';

  @override
  String get unmatchedBankCredits => 'बिना ग्राहक वाले बैंक क्रेडिट';

  @override
  String get unmatchedClaims => 'खुले भुगतान दावे';

  @override
  String get unmatchedNone => 'कुछ नहीं।';

  @override
  String unmatchedUnappliedOf(String unapplied, String amount) {
    return '$amount में से $unapplied नहीं लगाए';
  }

  @override
  String get reportExport => 'CSV एक्सपोर्ट';

  @override
  String get exportsHelp => 'रिपोर्ट की स्प्रेडशीट फ़ाइलें, जो पीछे बनती हैं। हर फ़ाइल 7 दिन रखी जाती है।';

  @override
  String get exportsReport => 'रिपोर्ट';

  @override
  String get exportsCreate => 'एक्सपोर्ट बनाएँ';

  @override
  String get exportsStarted => 'एक्सपोर्ट शुरू हुआ';

  @override
  String get exportsRecent => 'इस फ़ोन से एक्सपोर्ट';

  @override
  String get exportsEmpty => 'अभी कोई एक्सपोर्ट नहीं।';

  @override
  String get exportStatusQueued => 'इंतज़ार में';

  @override
  String get exportStatusRunning => 'बन रहा है';

  @override
  String get exportStatusReady => 'तैयार';

  @override
  String get exportStatusFailed => 'नहीं बना';

  @override
  String get exportStatusExpired => 'समय खत्म';

  @override
  String get exportDownload => 'डाउनलोड';

  @override
  String exportRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count पंक्तियाँ', one: '1 पंक्ति');
    return '$_temp0';
  }

  @override
  String get exportKept => 'कब तक रखी जाएगी';

  @override
  String get exportWorking => 'फ़ाइल बन रही है। यह पेज अपने-आप अपडेट होगा।';

  @override
  String get exportExpiredHelp => 'फ़ाइल अब नहीं रखी है। रिपोर्ट दोबारा एक्सपोर्ट करें।';

  @override
  String get exportFailedAccess => 'फ़ाइल नहीं बनी: अब आप रिपोर्ट एक्सपोर्ट नहीं कर सकते।';

  @override
  String get exportFailedHelp => 'फ़ाइल नहीं बन सकी।';

  @override
  String get exportAgain => 'दोबारा एक्सपोर्ट करें';

  @override
  String get exportOpenFailed => 'फ़ाइल नहीं खुल सकी।';

  @override
  String get reportsAsOfLabel => 'किस तारीख तक';

  @override
  String get exportFile => 'फ़ाइल';

  @override
  String get remindersHelp =>
      'रिमाइंडर SMS से सिर्फ़ उन ग्राहकों को जाते हैं जिन्होंने हाँ कहा है। ग्राहक की सहमति उनके पेज पर दर्ज करें।';

  @override
  String get remindersQuietHours => 'शांत समय';

  @override
  String remindersQuietBetween(String start, String end) {
    return '$start से $end तक कोई रिमाइंडर नहीं';
  }

  @override
  String get remindersNoQuiet => 'कोई शांत समय नहीं: रिमाइंडर कभी भी जा सकते हैं';

  @override
  String get remindersQuietHelp =>
      'शांत समय में बनने वाले रिमाइंडर उसके ख़त्म होने तक रुकते हैं। एक ग्राहक को दिन में ज़्यादा से ज़्यादा एक SMS जाता है।';

  @override
  String get remindersRules => 'नियम';

  @override
  String get remindersRuleNew => 'नया नियम';

  @override
  String get remindersRulesEmpty => 'अभी कोई नियम नहीं। रिमाइंडर भेजना शुरू करने के लिए एक नियम जोड़ें।';

  @override
  String get remindersRuleOn => 'चालू';

  @override
  String get remindersRuleOff => 'बंद';

  @override
  String remindersMinAmount(String amount) {
    return 'सिर्फ़ जब $amount या ज़्यादा बकाया हो';
  }

  @override
  String get reminderOnDueDate => 'नियत तारीख को';

  @override
  String reminderDaysBefore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count दिन पहले', one: '1 दिन पहले');
    return '$_temp0';
  }

  @override
  String reminderDaysAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count दिन बाद', one: '1 दिन बाद');
    return '$_temp0';
  }

  @override
  String get quietHoursOn => 'शांत समय रखें';

  @override
  String get quietHoursFrom => 'कब से';

  @override
  String get quietHoursUntil => 'कब तक';

  @override
  String get quietHoursSameTime => 'दो अलग समय चुनें, या शांत समय बंद करें।';

  @override
  String get reminderRuleNew => 'नया रिमाइंडर नियम';

  @override
  String get reminderRuleEdit => 'रिमाइंडर नियम बदलें';

  @override
  String get reminderRuleName => 'नाम';

  @override
  String get reminderRuleOffsets => 'नियत तारीख से दिन';

  @override
  String get reminderRuleOffsetsHelp =>
      'ज़्यादा से ज़्यादा 10, कॉमा से अलग। नियत तारीख से पहले के दिनों के लिए माइनस लगाएँ, जैसे -3, 0, 7, 15।';

  @override
  String get reminderRuleOffsetsInvalid => '-30 से 365 तक 1 से 10 पूरे दिन लिखें, कॉमा से अलग।';

  @override
  String get reminderRuleTemplate => 'SMS टेम्पलेट ID';

  @override
  String get reminderRuleTemplateHelp =>
      'आपके SMS प्रदाता से DLT में दर्ज टेम्पलेट ID। संदेश में customer, amount, invoice, dueDate और business आ सकते हैं।';

  @override
  String get reminderRuleTemplateInvalid => 'सिर्फ़ अक्षर, अंक, बिंदु, अंडरस्कोर और हाइफ़न लिखें।';

  @override
  String get reminderRuleMinAmount => 'कम से कम बकाया राशि';

  @override
  String get reminderRuleMinAmountHelp => 'इससे कम बकाया होने पर रिमाइंडर नहीं जाता। किसी भी राशि के लिए खाली छोड़ें।';

  @override
  String get reminderRuleActive => 'इस नियम के रिमाइंडर भेजें';

  @override
  String get reminderRuleSendsAs =>
      'सेव करने के बाद, इस नियम के रिमाइंडर आपके नाम से जाते हैं, जब तक आपके पास रिमाइंडर भेजने की अनुमति है।';

  @override
  String get reminderRuleSaved => 'नियम सेव हुआ';

  @override
  String get deliveriesTitle => 'रिमाइंडर संदेश';

  @override
  String get deliveriesHelp => 'क्या भेजा गया, क्या रुका है और क्या छोड़ा गया';

  @override
  String get deliveriesEmpty => 'कोई रिमाइंडर संदेश नहीं।';

  @override
  String get deliveryStatusPlanned => 'तय';

  @override
  String get deliveryStatusHeld => 'रुका है';

  @override
  String get deliveryStatusSending => 'भेजा जा रहा';

  @override
  String get deliveryStatusRetrying => 'फिर से कोशिश';

  @override
  String get deliveryStatusSent => 'भेजा गया';

  @override
  String get deliveryStatusDead => 'नहीं पहुँचा';

  @override
  String get deliveryStatusSkipped => 'छोड़ा गया';

  @override
  String get deliveryReasonQuietHours => 'शांत समय ख़त्म होने का इंतज़ार';

  @override
  String get deliveryReasonDailyLimit => 'इस ग्राहक को आज एक SMS जा चुका है';

  @override
  String get deliveryReasonRuleOff => 'नियम बंद है';

  @override
  String get deliveryReasonNoPermission => 'नियम आख़िरी बार सेव करने वाला अब रिमाइंडर नहीं भेज सकता';

  @override
  String get deliveryReasonInvoiceClosed => 'इनवॉइस अब खुला नहीं है';

  @override
  String get deliveryReasonPaid => 'भुगतान हो चुका';

  @override
  String get deliveryReasonBelowMinimum => 'नियम की कम से कम राशि से कम बकाया';

  @override
  String get deliveryReasonNoConsent => 'ग्राहक ने SMS रिमाइंडर के लिए हाँ नहीं कहा है';

  @override
  String get deliveryReasonNoPhone => 'ग्राहक का कोई फ़ोन नंबर नहीं है';

  @override
  String get deliveryReasonInvalidPhone => 'फ़ोन नंबर सही भारतीय मोबाइल नंबर नहीं है';

  @override
  String get deliveryAttemptRetryable => 'नहीं गया, फिर कोशिश होगी';

  @override
  String get deliveryAttemptFailed => 'नहीं गया';

  @override
  String get deliveryPlannedFor => 'किस दिन के लिए';

  @override
  String get deliverySentAt => 'भेजा गया';

  @override
  String get deliveryNextTry => 'अगली कोशिश';

  @override
  String get deliveryProviderStatus => 'प्रदाता की स्थिति';

  @override
  String get deliveryError => 'गड़बड़ी';

  @override
  String deliveryAttempts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कोशिशें',
      one: '1 कोशिश',
      zero: 'अभी कोई कोशिश नहीं',
    );
    return '$_temp0';
  }

  @override
  String get consentTitle => 'SMS रिमाइंडर';

  @override
  String get consentNone => 'अभी पूछा नहीं: कोई रिमाइंडर नहीं जाता';

  @override
  String get consentOptedIn => 'SMS रिमाइंडर के लिए हाँ कहा';

  @override
  String get consentOptedOut => 'मना किया: कोई रिमाइंडर नहीं जाता';

  @override
  String get consentSourceVerbal => 'बोलकर बताया';

  @override
  String get consentSourceWritten => 'लिखकर दिया';

  @override
  String get consentSourceApp => 'ऐप में';

  @override
  String get consentNoPhone => 'इस ग्राहक का कोई फ़ोन नंबर नहीं है, इसलिए SMS नहीं जा सकता।';

  @override
  String get consentOptIn => 'ग्राहक ने हाँ कहा';

  @override
  String get consentOptOut => 'रिमाइंडर बंद करें';

  @override
  String get consentOptInTitle => 'ग्राहक ने SMS रिमाइंडर के लिए हाँ कहा';

  @override
  String get consentHow => 'उन्होंने कैसे हाँ कहा?';

  @override
  String get consentOptOutTitle => 'SMS रिमाइंडर बंद करें?';

  @override
  String get consentOptOutBody => 'इस ग्राहक को अब कोई रिमाइंडर नहीं जाएगा, पहले से तय रिमाइंडर भी नहीं।';

  @override
  String get syncCmdOrderCreate => 'नया ऑर्डर ड्राफ़्ट';

  @override
  String get syncCmdOrderUpdate => 'ऑर्डर ड्राफ़्ट में बदलाव';

  @override
  String get syncCmdDispatchCreate => 'नया डिस्पैच ड्राफ़्ट';

  @override
  String get syncCmdDispatchConfirm => 'डिस्पैच पक्का करना';

  @override
  String get syncCmdStockInward => 'स्टॉक आवक';

  @override
  String get syncCmdReturnRecord => 'वापसी दर्ज करना';

  @override
  String get syncCmdReturnInspect => 'वापसी की जाँच';

  @override
  String get syncCmdVoice => 'आवाज़ से आदेश';

  @override
  String get syncDependencyFailed => 'इसी रिकॉर्ड का पहले का बदलाव स्वीकार नहीं हुआ।';

  @override
  String get syncOnline => 'ऑनलाइन';

  @override
  String get syncOffline => 'ऑफ़लाइन';

  @override
  String get syncNotDownloaded => 'इस फ़ोन पर अभी कुछ सेव नहीं है। ऑनलाइन होने पर डाउनलोड होगा।';

  @override
  String get syncDownloaded => 'इस फ़ोन पर सेव है';

  @override
  String syncLastSynced(String time) {
    return 'आख़िरी सिंक $time';
  }

  @override
  String get syncNow => 'अभी सिंक करें';

  @override
  String get syncDownloadAgain => 'फिर से डाउनलोड करें';

  @override
  String get syncDownloadAgainBody =>
      'इस फ़ोन पर सेव कॉपी की जगह नई कॉपी आएगी। भेजे जाने के इंतज़ार वाले काम बने रहेंगे।';

  @override
  String get syncHelp =>
      'ऑर्डर, डिस्पैच, वापसी, प्रोडक्ट, ग्राहक और गोदाम इस फ़ोन पर सेव रहते हैं, ताकि ऑफ़लाइन भी आप उन्हें देख सकें और काम कर सकें। स्टॉक बैलेंस, इनवॉइस और भुगतान के लिए इंटरनेट चाहिए।';

  @override
  String get syncQueue => 'भेजे जाने के इंतज़ार में';

  @override
  String get syncQueueEmpty => 'कुछ इंतज़ार में नहीं है। इस फ़ोन पर किया सब कुछ सर्वर तक पहुँच गया है।';

  @override
  String get syncStatusPending => 'सिंक का इंतज़ार';

  @override
  String get syncStatusHeld => 'पहले के बदलाव का इंतज़ार';

  @override
  String get syncStatusRejected => 'स्वीकार नहीं हुआ';

  @override
  String get syncStatusConflict => 'देखना ज़रूरी';

  @override
  String get syncCorrect => 'ठीक करके फिर से भेजें';

  @override
  String get syncCorrectHelp => 'इसे भरा हुआ खोलता है, ताकि आप गलती ठीक कर सकें।';

  @override
  String get syncRetry => 'फिर से भेजें';

  @override
  String get syncRetryHelp => 'सर्वर पर अभी जैसा रिकॉर्ड है, उस पर इसे फिर से भेजता है।';

  @override
  String get syncDiscard => 'इसे छोड़ दें';

  @override
  String get syncDiscardHelp => 'इसे इस फ़ोन से हटाता है। इसका कुछ भी सर्वर तक नहीं पहुँचेगा।';

  @override
  String get syncBannerOffline => 'ऑफ़लाइन: इस फ़ोन पर सेव जानकारी दिख रही है।';

  @override
  String syncBannerPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count काम भेजे जाने के इंतज़ार में हैं।',
      one: '1 काम भेजे जाने के इंतज़ार में है।',
    );
    return '$_temp0';
  }

  @override
  String syncBannerFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count काम स्वीकार नहीं हुए।',
      one: '1 काम स्वीकार नहीं हुआ।',
    );
    return '$_temp0';
  }

  @override
  String get syncPendingChip => 'सिंक का इंतज़ार';

  @override
  String get syncPendingBanner => 'इस फ़ोन पर सेव है, अभी सर्वर पर नहीं। सिंक होने तक यह पूरा नहीं हुआ है।';

  @override
  String get syncFailedBanner => 'ऑफ़लाइन किया एक बदलाव सर्वर ने स्वीकार नहीं किया। इसे देखने के लिए सिंक खोलें।';

  @override
  String get syncQueuedOffline => 'इस फ़ोन पर सेव हुआ। ऑनलाइन होने पर भेजा जाएगा।';

  @override
  String get syncNotOnPhone => 'यह इस फ़ोन पर सेव नहीं है। देखने के लिए इंटरनेट से जुड़ें।';

  @override
  String get syncOpen => 'सिंक खोलें';

  @override
  String get payDashSubtitle => 'अपने सभी भुगतान देखें और संभालें';

  @override
  String payDashPeriodDays(int days) {
    return 'पिछले $days दिन';
  }

  @override
  String get payDashReceived => 'कुल प्राप्त';

  @override
  String get payDashOutstanding => 'बकाया';

  @override
  String get payDashOverdue => 'देय तिथि पार';

  @override
  String payDashOverdueInvoices(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count इनवॉइस', one: '1 इनवॉइस');
    return '$_temp0';
  }

  @override
  String get payDashUnapplied => 'बिना मिलान की रकम';

  @override
  String get payDashViewDetails => 'विवरण देखें';

  @override
  String payDashTrend(String change, int days) {
    return 'पिछले $days दिनों से $change';
  }

  @override
  String get payDashPartial => 'पुराने भुगतान शामिल नहीं';

  @override
  String get payDashUnavailable => 'लोड नहीं हुआ। फिर से कोशिश करने के लिए टैप करें।';

  @override
  String get payDashActionRecord => 'भुगतान दर्ज करें';

  @override
  String get payDashActionClaim => 'भुगतान दावा';

  @override
  String get payDashActionCheque => 'चेक जोड़ें';

  @override
  String get payDashActionBank => 'बैंक ट्रांसफ़र';

  @override
  String get payDashRecent => 'हाल के भुगतान';

  @override
  String get payDashReminderTitle => 'भुगतान रिमाइंडर';

  @override
  String payDashReminderBody(String amount, String customer) {
    return '$customer का $amount देय तिथि पार कर चुका है';
  }

  @override
  String get payDashView => 'देखें';

  @override
  String get payDashToday => 'आज';

  @override
  String get payDashYesterday => 'कल';

  @override
  String get payListTitle => 'सभी भुगतान';

  @override
  String get payListSubtitle => 'हर नकद रसीद, चेक और बैंक क्रेडिट';

  @override
  String payListSettlementChip(String state) {
    return 'निपटान: $state';
  }

  @override
  String get payFactClaim => 'दावा';

  @override
  String get payFactMoney => 'पैसा';

  @override
  String get payFactSettlement => 'निपटान';

  @override
  String get payFactApplied => 'इनवॉइस';

  @override
  String get payDetailsTitle => 'विवरण';

  @override
  String get payStatusReceived => 'प्राप्त';

  @override
  String get dashQuickActions => 'त्वरित काम';

  @override
  String get dashPartial => 'पुराने रिकॉर्ड शामिल नहीं';

  @override
  String dashVsPrevious(int days) {
    return 'पिछले $days दिनों की तुलना में';
  }

  @override
  String get salesDashSubtitle => 'अपने ऑर्डर, डिस्पैच और रिटर्न संभालें';

  @override
  String get salesDashTotalOrders => 'कुल ऑर्डर';

  @override
  String get salesDashDispatched => 'डिस्पैच हुए';

  @override
  String get salesDashTotalSales => 'कुल बिक्री';

  @override
  String get salesDashNewOrder => 'नया ऑर्डर';

  @override
  String get salesDashDispatchOrder => 'ऑर्डर डिस्पैच करें';

  @override
  String get salesDashProcessReturn => 'रिटर्न दर्ज करें';

  @override
  String get salesDashSalesReport => 'बिक्री रिपोर्ट';

  @override
  String salesDashOrderNumber(String number) {
    return 'ऑर्डर $number';
  }

  @override
  String get salesDashGrowth => 'बिक्री में बढ़त';

  @override
  String get salesDashViewInsights => 'रिपोर्ट देखें';

  @override
  String get homeGreetingMorning => 'सुप्रभात';

  @override
  String get homeGreetingAfternoon => 'नमस्कार';

  @override
  String get homeGreetingEvening => 'शुभ संध्या';

  @override
  String get homeOverviewTitle => 'यह रहा आपके व्यापार का हाल';

  @override
  String get homeOrdersToConfirm => 'पुष्टि के लिए ऑर्डर';

  @override
  String get homeInvoicesDue => 'बकाया इनवॉइस';

  @override
  String get homeDispatchesPending => 'बाकी डिस्पैच';

  @override
  String get homeReturnsToInspect => 'जाँच के लिए रिटर्न';

  @override
  String get homeQuickCreateInvoice => 'इनवॉइस बनाएँ';

  @override
  String get homeQuickReceivePayment => 'भुगतान लें';

  @override
  String get homeQuickDispatch => 'डिस्पैच';

  @override
  String get homeInventoryTitle => 'स्टॉक और गोदाम';

  @override
  String get homeInStock => 'स्टॉक में';

  @override
  String get homeOutOfStock => 'स्टॉक खत्म';

  @override
  String get homeCustomerPayments => 'ग्राहकों के भुगतान';

  @override
  String get homeWithinDue => 'देय तिथि के भीतर';

  @override
  String get homeTotalReceivables => 'कुल लेना बाकी';

  @override
  String homeReceivedInPeriod(int days) {
    return 'पिछले $days दिनों में मिला';
  }

  @override
  String get navMore => 'और';

  @override
  String get moreSubtitle => 'सभी सुविधाएँ और सेटिंग्स';

  @override
  String get moreGrowTitle => 'अपना व्यापार बढ़ाएँ';

  @override
  String get moreGrowBody => 'DispatchPay से अपना थोक व्यापार संभालें';

  @override
  String get moreExplore => 'सुविधाएँ देखें';

  @override
  String get moreGroupBusiness => 'व्यापार प्रबंधन';

  @override
  String get moreGroupReports => 'रिपोर्ट और जानकारी';

  @override
  String get moreGroupSettings => 'सेटिंग्स और अन्य';

  @override
  String get moreHelp => 'मदद और सहायता';

  @override
  String get moreAbout => 'जानकारी';

  @override
  String get moreAboutBody => 'थोक व्यापार के लिए ऑर्डर, डिस्पैच, इनवॉइस और भुगतान।';

  @override
  String get moreNeedHelp => 'मदद चाहिए?';

  @override
  String get moreNeedHelpBody => 'हमारी सहायता टीम आपकी मदद के लिए है';

  @override
  String get moreContactUs => 'संपर्क करें';

  @override
  String get hintGodowns => 'गोदाम संभालें';

  @override
  String get hintProducts => 'उत्पाद संभालें';

  @override
  String get hintCustomers => 'ग्राहक देखें और संभालें';

  @override
  String get hintWorkers => 'अपनी टीम संभालें';

  @override
  String get hintStock => 'स्टॉक और उसकी आवाजाही';

  @override
  String get hintImports => 'फ़ाइलों से डेटा लाएँ';

  @override
  String get hintOwnershipTransfer => 'व्यापार नए मालिक को सौंपें';

  @override
  String get hintInvoices => 'बिल और बकाया';

  @override
  String get hintInvoiceIssuance => 'नया इनवॉइस बनाएँ';

  @override
  String get hintCreditNotes => 'क्रेडिट, छूट और TDS';

  @override
  String get hintReports => 'व्यापार रिपोर्ट';

  @override
  String get hintExports => 'रिपोर्ट डाउनलोड करें';

  @override
  String get hintReminders => 'ग्राहकों को भुगतान याद दिलाएँ';

  @override
  String get hintAudit => 'सभी गतिविधियाँ देखें';

  @override
  String get hintSettings => 'ऐप की पसंद';

  @override
  String get hintOfflineSync => 'बिना इंटरनेट काम करें';

  @override
  String get hintHelp => 'मदद लें';

  @override
  String get hintAbout => 'ऐप की जानकारी';

  @override
  String get hintSignOut => 'साइन आउट करें';

  @override
  String get drawerAllFeatures => 'सभी सुविधाएँ';

  @override
  String drawerAbout(String app) {
    return '$app के बारे में';
  }

  @override
  String get homePricePending => 'कीमत बाकी';

  @override
  String get homeOverdueInvoices => 'देय तिथि पार इनवॉइस';

  @override
  String get cashListSubtitle => 'ग्राहकों से मिली नकद';

  @override
  String get chequeListSubtitle => 'मिले चेक और उनकी क्लियरिंग';

  @override
  String get bankListSubtitle => 'बैंक स्टेटमेंट से आई जमा राशि';

  @override
  String get claimsListSubtitle => 'ग्राहकों के बताए भुगतान';

  @override
  String get allocationsListSubtitle => 'बिलों पर लगाई गई रकम';

  @override
  String get moneyCardCashUnapplied => 'बिना लगाई नकद';

  @override
  String get moneyCardChequeUnapplied => 'बिना लगाए चेक';

  @override
  String get moneyCardBankUnapplied => 'बिना लगाई बैंक रकम';

  @override
  String get moneyCardUnassigned => 'बिना ग्राहक की जमा';

  @override
  String get moneyCardOpenClaims => 'खुले दावे';

  @override
  String moneyCountRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count रिकॉर्ड', one: '1 रिकॉर्ड');
    return '$_temp0';
  }

  @override
  String moneyCountClaims(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count दावे', one: '1 दावा');
    return '$_temp0';
  }

  @override
  String moneyCountCredits(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count जमा', one: '1 जमा');
    return '$_temp0';
  }

  @override
  String get ordersListSubtitle => 'ग्राहकों के ऑर्डर';

  @override
  String get dispatchesListSubtitle => 'ग्राहकों को भेजा गया माल';

  @override
  String get returnsListSubtitle => 'ग्राहकों का लौटाया माल';

  @override
  String get invoicesListSubtitle => 'हर बिल पर ग्राहकों का बकाया';

  @override
  String get creditsListSubtitle => 'बिलों पर क्रेडिट नोट और समायोजन';

  @override
  String get statementCardBilled => 'बिल की गई रकम';

  @override
  String get statementCardCredited => 'भुगतान और क्रेडिट';

  @override
  String get chequeDetailsTitle => 'चेक का विवरण';

  @override
  String get invoiceAmountsTitle => 'राशि';

  @override
  String get customersCardOwing => 'बकाया वाले ग्राहक';

  @override
  String get customersListSubtitle => 'जिन्हें आप बेचते हैं';

  @override
  String get productsListSubtitle => 'आप क्या बेचते हैं, दाम और इकाई के साथ';

  @override
  String get godownsListSubtitle => 'आपका स्टॉक कहाँ रखा है';

  @override
  String get stockListSubtitle => 'हर गोदाम में मौजूद स्टॉक';

  @override
  String get customerDetailsTitle => 'संपर्क विवरण';

  @override
  String get workersListSubtitle => 'आपके व्यवसाय में काम करने वाले लोग';

  @override
  String get workersCardTotal => 'कर्मचारी';

  @override
  String get workersCardInvites => 'बाकी निमंत्रण';

  @override
  String get remindersCardActive => 'चालू नियम';

  @override
  String get importsListSubtitle => 'फ़ाइल से ग्राहक, उत्पाद और स्टॉक लाएँ';

  @override
  String get importsCardOnPhone => 'इस फ़ोन से शुरू किए';

  @override
  String get importFileTitle => 'फ़ाइल';

  @override
  String get reportsListSubtitle => 'बकाया, देरी और बिना मिलान का पैसा';

  @override
  String get exportsCardOnPhone => 'इस फ़ोन से शुरू किए';

  @override
  String get exportsNewTitle => 'नया एक्सपोर्ट';

  @override
  String get auditListSubtitle => 'किसने क्या बदला, और कब';

  @override
  String get auditCardTotal => 'मिले बदलाव';

  @override
  String get businessCardTotal => 'व्यवसाय';

  @override
  String get businessCardOwned => 'आपके अपने';

  @override
  String get syncCardWaiting => 'भेजने के लिए बाकी';

  @override
  String get syncCardFailed => 'देखने की ज़रूरत';

  @override
  String get voiceCardOnPhone => 'इस फ़ोन से भेजे';

  @override
  String get voiceSayTitle => 'बोलें या लिखें';

  @override
  String get voiceIntentQueryOutstanding => 'कितना बकाया है';

  @override
  String get voiceIntentQueryStock => 'कितना स्टॉक है';

  @override
  String get voiceIntentQueryOrder => 'ऑर्डर की स्थिति';

  @override
  String get voiceAnswerNone => 'दिखाने को कुछ नहीं।';

  @override
  String get voiceAnswerYes => 'हाँ';

  @override
  String get voiceAnswerNo => 'नहीं';

  @override
  String get errorUpdateRequired => 'ऐप का यह वर्ज़न अब काम नहीं करता। जारी रखने के लिए अपडेट करें।';

  @override
  String get updateRequiredTitle => 'अपडेट ज़रूरी है';

  @override
  String get updateRequiredBody => 'ऐप का यह वर्ज़न अब काम नहीं करता। काम जारी रखने के लिए इसे अपडेट करें।';

  @override
  String get updateRequiredSafe => 'सिंक होने वाले बदलाव इस फ़ोन में रहते हैं और अपडेट के बाद सिंक हो जाएँगे।';

  @override
  String get updateNow => 'अभी अपडेट करें';

  @override
  String get updateAvailableTitle => 'नया अपडेट उपलब्ध है';

  @override
  String get updateAvailableBody => 'ऐप का नया वर्ज़न तैयार है।';

  @override
  String get updateLater => 'बाद में';
}
