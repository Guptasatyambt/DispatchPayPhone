// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'DispatchPay';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String get commonClose => 'Close';

  @override
  String get commonOk => 'OK';

  @override
  String get commonEmpty => 'Nothing here yet';

  @override
  String commonReference(String id) {
    return 'Reference: $id';
  }

  @override
  String get futureUpdateBadge => 'Future update';

  @override
  String get futureUpdateTitle => 'Future update';

  @override
  String futureUpdateMessage(String feature) {
    return 'This is a future update. $feature will be available in an upcoming version of DispatchPay.';
  }

  @override
  String futureUpdateInline(String feature) {
    return '$feature is a future update.';
  }

  @override
  String get pendingScreenMessage => 'This screen is being built and arrives in a later milestone of this release.';

  @override
  String get navSectionOverview => 'Overview';

  @override
  String get navSectionMasterData => 'Master data';

  @override
  String get navSectionInventory => 'Inventory';

  @override
  String get navSectionSales => 'Sales';

  @override
  String get navSectionReceivables => 'Invoices';

  @override
  String get navSectionPayments => 'Payments';

  @override
  String get navSectionTeam => 'Team';

  @override
  String get navSectionInsights => 'Insights';

  @override
  String get navSectionAccount => 'Account';

  @override
  String get featureHome => 'Home';

  @override
  String get featureGodowns => 'Godowns';

  @override
  String get featureProducts => 'Products';

  @override
  String get featureCustomers => 'Customers';

  @override
  String get featureImports => 'Imports';

  @override
  String get featureStock => 'Stock';

  @override
  String get featureOrders => 'Orders';

  @override
  String get featureDispatches => 'Dispatches';

  @override
  String get featureReturns => 'Returns';

  @override
  String get featureInvoices => 'Invoices';

  @override
  String get featureCreditNotes => 'Credit notes and adjustments';

  @override
  String get featureWorkers => 'Workers';

  @override
  String get featureAudit => 'Activity history';

  @override
  String get featureSettings => 'Settings';

  @override
  String get featureOwnershipTransfer => 'Ownership transfer';

  @override
  String get featurePaymentClaims => 'Payment claims';

  @override
  String get featureCashReceipts => 'Cash receipts';

  @override
  String get featureCheques => 'Cheques';

  @override
  String get featurePayments => 'Payments';

  @override
  String get featureAllocations => 'Payment allocation';

  @override
  String get featureInvoiceIssuance => 'Create invoices';

  @override
  String get featureVoiceCommands => 'Voice commands';

  @override
  String get featureOfflineSync => 'Offline sync';

  @override
  String get featureReports => 'Reports';

  @override
  String get featureExports => 'Exports';

  @override
  String get featureReminders => 'Payment reminders';

  @override
  String get featureNotifications => 'Notifications';

  @override
  String get homeWelcome => 'Welcome to DispatchPay';

  @override
  String get homeVoiceTooltip => 'Voice command';

  @override
  String get homeNoTabs => 'Use the menu to open the screens you have access to.';

  @override
  String get hubSeeAll => 'See all';

  @override
  String get hubHistoryPayments => 'Payments received';

  @override
  String get hubHistoryInvoices => 'Recent invoices';

  @override
  String get hubHistoryOrders => 'Recent orders';

  @override
  String get hubHistoryActivity => 'Recent activity';

  @override
  String get accountTooltip => 'Account';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSystem => 'Phone language';

  @override
  String get settingsAbout => 'About';

  @override
  String get settingsEnvironment => 'Environment';

  @override
  String get settingsServer => 'Server';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageHindi => 'हिन्दी';

  @override
  String get signInTitle => 'Sign in';

  @override
  String get signInSendCode => 'Send code';

  @override
  String get signInCodeTitle => 'Enter the code';

  @override
  String signInCodeSentTo(String email) {
    return 'We emailed a 6-digit code to $email. Check your spam folder if it is not in your inbox.';
  }

  @override
  String get signInCodeLabel => '6-digit code';

  @override
  String get signInVerify => 'Verify and sign in';

  @override
  String signInResendIn(String time) {
    return 'Resend code in $time';
  }

  @override
  String get signInResend => 'Resend code';

  @override
  String get signInCodeResent => 'A new code has been sent.';

  @override
  String signInAttemptsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Incorrect code. $count attempts left.',
      one: 'Incorrect code. 1 attempt left.',
    );
    return '$_temp0';
  }

  @override
  String get signInAttemptsExhausted => 'Too many incorrect codes. Request a new code.';

  @override
  String get signInCodeExpired => 'This code has expired. Request a new code.';

  @override
  String signInBlockedFor(String time) {
    return 'Too many attempts. Try again in $time.';
  }

  @override
  String get signInVerifying => 'Signing you in…';

  @override
  String get signInLanguageTooltip => 'Change language';

  @override
  String get errorInvalidOtp => 'That code isn\'t correct, or it has expired.';

  @override
  String get settingsAccount => 'Account';

  @override
  String get settingsSignOut => 'Sign out';

  @override
  String get settingsSignOutAll => 'Sign out of all devices';

  @override
  String get signOutConfirmTitle => 'Sign out?';

  @override
  String get signOutConfirmMessage => 'You\'ll need your mobile number and a new code to sign in again.';

  @override
  String get signOutAllConfirmTitle => 'Sign out of all devices?';

  @override
  String get signOutAllConfirmMessage =>
      'Every phone signed in to your account, including this one, will be signed out.';

  @override
  String get errorNetwork => 'Can\'t reach the server. Check your internet connection and try again.';

  @override
  String get errorTimeout => 'The server took too long to respond. Try again.';

  @override
  String get errorSessionExpired => 'Your session has ended. Please sign in again.';

  @override
  String get errorAccessDenied => 'You don\'t have permission to do this. Ask the business owner for access.';

  @override
  String get errorMembershipSuspended => 'Your access to this business is suspended. Contact the business owner.';

  @override
  String get errorNotFound => 'This record doesn\'t exist, or you can\'t access it.';

  @override
  String get errorValidation => 'Some details are not valid. Check the highlighted fields.';

  @override
  String get errorBusinessNotSelected => 'Select a business first.';

  @override
  String get errorConflict => 'This conflicts with existing data.';

  @override
  String get errorVersionConflict => 'Someone else changed this record. Review the latest version and try again.';

  @override
  String get errorIdempotencyKeyReused =>
      'This action was already submitted with different details. Review it and submit again.';

  @override
  String errorRateLimited(int seconds) {
    return 'Too many attempts. Try again in $seconds seconds.';
  }

  @override
  String get errorRateLimitedNoTime => 'Too many attempts. Please wait a little and try again.';

  @override
  String get errorServer => 'Something went wrong on the server. Try again later.';

  @override
  String get errorUnexpected => 'Something went wrong. Try again.';

  @override
  String get errorAlreadyMember => 'This mobile number is already a member of the business.';

  @override
  String get errorInvitationAlreadyUsed => 'This invitation has already been used.';

  @override
  String get errorInvitationSuperseded => 'A newer invitation was sent. Use the latest invitation.';

  @override
  String get errorInvitationExpired => 'This invitation has expired. Ask the owner to invite you again.';

  @override
  String get errorFileNotUploaded => 'The file hasn\'t been uploaded yet.';

  @override
  String get errorProductInactive => 'This product is inactive.';

  @override
  String get errorInsufficientStock => 'Not enough stock in this godown.';

  @override
  String get errorOpeningStockExists =>
      'This product already has stock movements in this godown, so opening stock can\'t be added.';

  @override
  String get errorInvalidOrderState => 'This order can\'t be changed in its current state.';

  @override
  String get errorQuantityExceedsRemaining => 'The quantity is more than what remains.';

  @override
  String get errorCreditLimitExceeded => 'This would exceed the customer\'s credit limit.';

  @override
  String get errorInvalidDispatchState => 'This dispatch can\'t be changed in its current state.';

  @override
  String get errorReversalWindowClosed => 'The reversal period for this dispatch has ended. Record a return instead.';

  @override
  String get errorInvalidReturnState => 'This return has already been inspected.';

  @override
  String get errorInvalidApprovalState => 'This has already been approved or rejected.';

  @override
  String get errorOverAdjustment => 'The amount is more than what is outstanding on the invoice.';

  @override
  String get businessListTitle => 'Your businesses';

  @override
  String get businessListEmpty =>
      'You\'re not part of any business yet. Create your own, or join one with an invite from its owner.';

  @override
  String get businessRoleOwner => 'Owner';

  @override
  String get businessRoleWorker => 'Worker';

  @override
  String get businessSuspended => 'Suspended. Ask the owner to give you access again.';

  @override
  String get businessCreate => 'Create a business';

  @override
  String get businessJoin => 'Join with an invite';

  @override
  String get businessSwitch => 'Switch business';

  @override
  String get businessNameLabel => 'Business name';

  @override
  String get businessNameHelp => 'You\'ll be the owner. You can invite workers later.';

  @override
  String get businessNameRequired => 'Enter the business name.';

  @override
  String get businessCreateAction => 'Create';

  @override
  String get businessLost => 'You no longer have access to that business.';

  @override
  String businessAwaitingAccess(String business) {
    return 'You\'ve joined $business. The owner hasn\'t given you access to anything yet. Ask them to set your permissions.';
  }

  @override
  String get joinTitle => 'Join a business';

  @override
  String get joinHelp => 'Paste the invite link or code the business owner sent you.';

  @override
  String get joinFromLinkHelp => 'You opened an invite link. Join this business?';

  @override
  String get joinLinkLabel => 'Invite link or code';

  @override
  String get joinPaste => 'Paste';

  @override
  String get joinAction => 'Join';

  @override
  String get joinRequired => 'Paste the invite link or code.';

  @override
  String get joinNotFound =>
      'This invite wasn\'t found, or it was sent to a different email. Make sure you signed in with the email the owner invited.';

  @override
  String joinSuccess(String business) {
    return 'You joined $business.';
  }

  @override
  String get settingsBusiness => 'Business';

  @override
  String get signInEmailTitle => 'Sign in or sign up';

  @override
  String get signInEmailHelp =>
      'Enter your email. We\'ll send you a 6-digit code. New to DispatchPay? This creates your account.';

  @override
  String get signInEmailLabel => 'Email';

  @override
  String get signInEmailInvalid => 'Enter a valid email address.';

  @override
  String get signInChangeEmail => 'Change email';

  @override
  String get profileMobileTitle => 'Add your mobile number';

  @override
  String get profileMobileHelp =>
      'Businesses you work with use it to reach you. It is needed before you can use a business.';

  @override
  String get profileMobileLabel => 'Mobile number';

  @override
  String get profileMobileInvalid => 'Enter a valid 10-digit Indian mobile number.';

  @override
  String get profileMobileSave => 'Continue';

  @override
  String get profileMobileSaved => 'Mobile number saved.';

  @override
  String get errorProfileIncomplete => 'Add your mobile number first.';

  @override
  String get settingsEmail => 'Email';

  @override
  String get settingsMobile => 'Mobile number';

  @override
  String get settingsChange => 'Change';

  @override
  String get mdClearSearch => 'Clear search';

  @override
  String get mdRequired => 'Required';

  @override
  String get mdEdit => 'Edit';

  @override
  String get mdAliases => 'Other names';

  @override
  String get mdAliasesEmpty => 'No other names yet.';

  @override
  String get mdAliasAdd => 'Add name';

  @override
  String get mdAliasLabel => 'Other name';

  @override
  String get mdAliasHelp => 'A name people also use for it, so searches and voice orders find it.';

  @override
  String get mdAmountInvalid => 'Enter an amount in rupees, like 1250.50';

  @override
  String mdMatched(String aliases) {
    return 'Matched: $aliases';
  }

  @override
  String get godownAdd => 'Add godown';

  @override
  String get godownNameLabel => 'Godown name';

  @override
  String get godownRename => 'Rename godown';

  @override
  String get godownsEmpty => 'No godowns yet.';

  @override
  String get productsSearchHint => 'Search by name, SKU or other name';

  @override
  String get productsShowInactive => 'Show inactive';

  @override
  String get productsEmpty => 'No products found.';

  @override
  String get productAdd => 'Add product';

  @override
  String get productEdit => 'Edit product';

  @override
  String get productSku => 'SKU';

  @override
  String get productSkuInvalid => 'Use letters, digits and . _ / - (up to 64), starting with a letter or digit.';

  @override
  String get productName => 'Name';

  @override
  String get productBaseUnit => 'Base unit';

  @override
  String get productBaseUnitHelp => 'Stock is counted in this unit. It cannot be changed later.';

  @override
  String get productBaseUnitFixed => 'The base unit cannot be changed.';

  @override
  String get productBrand => 'Brand';

  @override
  String get productPackSize => 'Pack size';

  @override
  String get productPackSizeHelp => 'For example 500 g or 1 L';

  @override
  String get productPrice => 'Price';

  @override
  String productPricePer(String unit) {
    return 'Price per $unit';
  }

  @override
  String productPerUnit(String unit) {
    return 'per $unit';
  }

  @override
  String get productStatusActive => 'Active';

  @override
  String get productStatusInactive => 'Inactive';

  @override
  String get productUnits => 'Other units';

  @override
  String productConversionLine(String unit, String quantity) {
    return '1 $unit = $quantity';
  }

  @override
  String get productDeactivate => 'Deactivate';

  @override
  String get productActivate => 'Activate again';

  @override
  String productDeactivateConfirm(String name) {
    return 'Deactivate $name? It will no longer appear when picking products for new orders. Its history stays.';
  }

  @override
  String get productBuyingPrice => 'Buying price';

  @override
  String productBuyingPricePer(String unit) {
    return 'Buying price per $unit';
  }

  @override
  String get productBuyingPriceHelp => 'What it costs you. Only people you allow can see it.';

  @override
  String get productCostAbovePrice => 'The buying price is above the selling price.';

  @override
  String get productBatchTracked => 'Track batches and expiry';

  @override
  String get productBatchTrackedHelp => 'For goods that expire. Can only be changed while there is no stock.';

  @override
  String get productBatchTrackedHasStock => 'This product has stock, so batch tracking cannot be changed now.';

  @override
  String get batchesTitle => 'Batches';

  @override
  String get batchesOpenHelp => 'Batch numbers and expiry dates';

  @override
  String get batchesEmpty => 'No batches yet. They are added when you receive stock.';

  @override
  String get batchNumber => 'Batch number';

  @override
  String get batchExpiryDate => 'Expiry date';

  @override
  String get batchManufactureDate => 'Manufacture date';

  @override
  String get batchNoDate => 'Not set';

  @override
  String get batchClearDate => 'Clear date';

  @override
  String get batchExpired => 'Expired';

  @override
  String batchExpiresOn(String date) {
    return 'Expires $date';
  }

  @override
  String batchMadeOn(String date) {
    return 'Made $date';
  }

  @override
  String batchCostPer(String amount, String unit) {
    return 'Buying price $amount per $unit';
  }

  @override
  String get batchEdit => 'Correct batch';

  @override
  String get batchEditHelp => 'Stock already in this batch stays where it is.';

  @override
  String get batchNumberTaken => 'This product already has a batch with this number.';

  @override
  String get batchMadeAfterExpiry => 'The manufacture date is after the expiry date.';

  @override
  String get productPickerTitle => 'Choose a product';

  @override
  String get conversionsTitle => 'Other units';

  @override
  String conversionsHelp(String unit) {
    return 'How many $unit are in one of each other unit. For example 1 BOX = 12 $unit.';
  }

  @override
  String conversionsEmpty(String unit) {
    return 'Counted only in $unit.';
  }

  @override
  String get conversionUnit => 'Unit';

  @override
  String get conversionFactor => 'Equals';

  @override
  String get conversionAdd => 'Add unit';

  @override
  String get conversionRemove => 'Remove unit';

  @override
  String get conversionFactorInvalid => 'Enter a number above 0 with up to 6 decimals.';

  @override
  String get conversionDuplicate => 'This unit is already listed.';

  @override
  String get customersSearchHint => 'Search by name, username, phone or other name';

  @override
  String get customersEmpty => 'No customers found.';

  @override
  String get customerAdd => 'Add customer';

  @override
  String get customerEdit => 'Edit customer';

  @override
  String get customerUsername => 'Username';

  @override
  String get customerUsernameHelp => 'A short unique name, like sharma-stores';

  @override
  String get customerUsernameInvalid => 'Use 3–40 letters, digits and . _ -, starting with a letter or digit.';

  @override
  String get customerName => 'Name';

  @override
  String get customerContactPerson => 'Contact person';

  @override
  String get customerPhone => 'Phone';

  @override
  String get customerPhoneInvalid => 'Enter a phone number of 6–20 digits.';

  @override
  String get customerAddress => 'Address';

  @override
  String get customerCredit => 'Credit';

  @override
  String get customerCreditLimit => 'Credit limit';

  @override
  String get customerCreditLimitHelp => 'Leave empty for no limit.';

  @override
  String get customerNoCreditLimit => 'No limit';

  @override
  String get customerPaymentTerms => 'Payment terms (days)';

  @override
  String get customerPaymentTermsHelp => 'Days after the invoice date that payment is due.';

  @override
  String get customerPaymentTermsInvalid => 'Enter 0 to 365 days.';

  @override
  String customerTermsDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days days', one: '1 day');
    return '$_temp0';
  }

  @override
  String get customerOpeningBalance => 'Opening balance';

  @override
  String get customerOpeningAmount => 'Amount owed';

  @override
  String get customerOpeningAsOf => 'As of';

  @override
  String get customerOpeningHelp => 'What the customer already owed before you started using DispatchPay.';

  @override
  String get customerOpeningAdd => 'Add';

  @override
  String get importsEmpty =>
      'No imports yet. Add many products, customers, opening stock or invoices at once from a CSV file.';

  @override
  String get importsRecent => 'Recent imports on this phone';

  @override
  String get importNew => 'New import';

  @override
  String get importTitle => 'Import';

  @override
  String get importRefresh => 'Refresh';

  @override
  String get importTypeProducts => 'Products';

  @override
  String get importTypeCustomers => 'Customers';

  @override
  String get importTypeOpeningStock => 'Opening stock';

  @override
  String get importTypeInvoices => 'Invoices';

  @override
  String get importTypeProductsHelp => 'New products with price, other names and units';

  @override
  String get importTypeCustomersHelp => 'New customers with credit and opening balance';

  @override
  String get importTypeOpeningStockHelp => 'Stock already in each godown when you start';

  @override
  String get importTypeInvoicesHelp => 'Invoices from your accounting software';

  @override
  String get importTypeNotAllowed => 'You don\'t have permission to import these.';

  @override
  String get importChooseType => 'What are you importing?';

  @override
  String get importColumns => 'Columns';

  @override
  String get importBatchTrackedHelp => 'batchTracked: yes for goods with an expiry date, otherwise no or empty.';

  @override
  String get importBatchHelp =>
      'Only batch-tracked products need the batch columns; leave them empty for others. Use one row per batch and dates like 2027-06-30.';

  @override
  String get importColumnsHelp =>
      'The first row must name the columns, in any order. Starred columns are required. Amounts are in paise; separate lists with |.';

  @override
  String get importExample => 'Example';

  @override
  String get importCopyTemplate => 'Copy';

  @override
  String get importTemplateCopied => 'Header and example copied';

  @override
  String get importChooseFile => 'Choose CSV file';

  @override
  String get importChangeFile => 'Choose another file';

  @override
  String get importFileNotCsv => 'Choose a .csv file.';

  @override
  String get importFileEmpty => 'This file is empty.';

  @override
  String get importFileTooLarge => 'This file is over 2 MB. Split it into smaller files.';

  @override
  String importBytes(int count) {
    return '$count bytes';
  }

  @override
  String importKilobytes(String size) {
    return '$size KB';
  }

  @override
  String get importStepCreating => 'Starting the import…';

  @override
  String get importStepUploading => 'Uploading the file…';

  @override
  String get importStepValidating => 'Asking for the file to be checked…';

  @override
  String get importUploadAndCheck => 'Upload and check';

  @override
  String get importTryAgain => 'Try again';

  @override
  String get importNothingSavedYet => 'Nothing is saved until you review the checked rows and import them.';

  @override
  String get importStatusAwaitingUpload => 'Waiting for file';

  @override
  String get importStatusValidating => 'Checking';

  @override
  String get importStatusValidated => 'Ready to import';

  @override
  String get importStatusInvalid => 'Has errors';

  @override
  String get importStatusCommitting => 'Importing';

  @override
  String get importStatusCommitted => 'Imported';

  @override
  String get importStatusFailed => 'Failed';

  @override
  String get importStatusUnknown => 'Unknown';

  @override
  String get importChecking => 'Checking every row of your file…';

  @override
  String get importSaving => 'Saving the records…';

  @override
  String get importCheckFailed => 'Couldn\'t get the latest status. Pull down to try again.';

  @override
  String get importTotalRows => 'Rows';

  @override
  String get importErrorRows => 'Rows with errors';

  @override
  String get importRows => 'Rows';

  @override
  String get importOnlyErrors => 'Only errors';

  @override
  String get importLoadMore => 'Load more';

  @override
  String importRowNumber(int number) {
    return 'Row $number';
  }

  @override
  String importRowErrorIn(String column, String message) {
    return '$column: $message';
  }

  @override
  String get importNotUploaded => 'The file never arrived, and its upload link has expired. Start a new import.';

  @override
  String importReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'All $count rows are ready. Nothing is saved until you import them.',
      one: '1 row is ready. Nothing is saved until you import it.',
    );
    return '$_temp0';
  }

  @override
  String importCommitRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Import $count rows', one: 'Import 1 row');
    return '$_temp0';
  }

  @override
  String get importCommitTitle => 'Import these rows?';

  @override
  String importCommitConfirm(int count, String type) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count rows', one: '1 row');
    return '$_temp0 will be added to $type, all together or not at all.';
  }

  @override
  String get importCommit => 'Import';

  @override
  String importDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rows imported.',
      one: '1 row imported.',
    );
    return '$_temp0';
  }

  @override
  String get importFixAndRetry => 'Nothing was saved. Fix the file and start a new import.';

  @override
  String get importDownloadErrors => 'Download rows with errors';

  @override
  String get importCannotOpenLink => 'Couldn\'t open the download link.';

  @override
  String get importStartAgain => 'Start a new import';

  @override
  String get importFailFileMissing => 'The uploaded file could not be found.';

  @override
  String get importFailFileTooLarge => 'The file is over 2 MB.';

  @override
  String get importFailNotCsv => 'The file is not a CSV file.';

  @override
  String get importFailEncoding => 'Save the file as UTF-8 CSV and try again.';

  @override
  String get importFailHeader => 'The first row has a missing, unknown or repeated column name.';

  @override
  String get importFailNoRows => 'The file has no rows after the header.';

  @override
  String get importFailTooManyRows => 'The file has more than 5,000 rows.';

  @override
  String get importFailRowErrors => 'Some rows have errors.';

  @override
  String get importFailCommitConflict =>
      'Some rows no longer fit current data (for example, a SKU was added meanwhile).';

  @override
  String get importFailAccessRevoked => 'Your access changed before the import finished.';

  @override
  String get importFailProcessing => 'The import could not be processed. Try again later.';

  @override
  String get importFailUnknown => 'The import stopped.';

  @override
  String get importRowRequired => 'required';

  @override
  String get importRowTooLong => 'too long';

  @override
  String get importRowInvalidFormat => 'not in the right format';

  @override
  String get importRowInvalidNumber => 'not a valid number';

  @override
  String get importRowOutOfRange => 'out of range';

  @override
  String get importRowInvalidUnit => 'unknown unit';

  @override
  String get importRowInvalidConversion => 'invalid unit conversion';

  @override
  String get importRowDuplicateAlias => 'other name already used';

  @override
  String get importRowDuplicateInFile => 'repeated in this file';

  @override
  String get importRowAlreadyExists => 'already exists';

  @override
  String get importRowPermissionRequired => 'you don\'t have permission for this';

  @override
  String get importRowUnknownProduct => 'no product with this SKU';

  @override
  String get importRowProductInactive => 'product is inactive';

  @override
  String get importRowUnknownGodown => 'no godown with this name';

  @override
  String get importRowGodownNotInScope => 'godown not in your access';

  @override
  String get importRowUnitNotConvertible => 'unit has no conversion for this product';

  @override
  String get importRowInvalidBatch => 'batch number or dates are missing or wrong';

  @override
  String get importRowStockExists => 'stock already recorded here';

  @override
  String get importRowColumnCount => 'wrong number of columns';

  @override
  String get importRowCoveredByOpeningBalance => 'dated on or before the customer\'s opening balance';

  @override
  String get workersEmpty => 'No workers yet. Invite someone by email to work in this business.';

  @override
  String get workerInvite => 'Invite worker';

  @override
  String get workerInviteEmail => 'Their email';

  @override
  String get workerInviteHelp => 'They get an email with a link. They join after signing in with this email.';

  @override
  String get workerInviteSentTitle => 'Invitation sent';

  @override
  String workerJoined(String date) {
    return 'Joined $date';
  }

  @override
  String get workerJoinedLabel => 'Joined';

  @override
  String get workerStatusActive => 'Active';

  @override
  String get workerStatusSuspended => 'Suspended';

  @override
  String get workerSuspendedNote => 'Suspended: they can\'t open this business. Reactivate to let them back in.';

  @override
  String get workerPermissions => 'Permissions';

  @override
  String get workerNoPermissions => 'No permissions yet: they can only see the home screen.';

  @override
  String get workerGodowns => 'Godowns';

  @override
  String get workerAllGodowns => 'All godowns';

  @override
  String get workerNoGodowns => 'No godowns: they can\'t work on stock, orders or dispatches.';

  @override
  String workerGodownCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count godowns', one: '1 godown');
    return '$_temp0';
  }

  @override
  String workerGodownsIntro(String email) {
    return '$email works only in the godowns ticked here, whatever their permissions.';
  }

  @override
  String get workerSuspend => 'Suspend';

  @override
  String get workerSuspendTitle => 'Suspend this worker?';

  @override
  String workerSuspendConfirm(String email) {
    return '$email loses access to this business right away, even on a phone already open. Their other businesses are not affected.';
  }

  @override
  String get workerReactivate => 'Reactivate';

  @override
  String workerReactivateIntro(String email) {
    return 'Choose what $email may do when they come back. Only the permissions ticked here are given back.';
  }

  @override
  String workerPermissionsIntro(String email) {
    return 'Choose what $email may do in this business. They work only in their godowns.';
  }

  @override
  String workerPermissionNeeds(String permission) {
    return 'Also gives: $permission';
  }

  @override
  String get workerPermissionsSelectAll => 'Select all permissions';

  @override
  String workerPermissionsSelectSection(String section) {
    return 'Select all: $section';
  }

  @override
  String workerPermissionsChosen(int chosen, int total) {
    return '$chosen of $total chosen';
  }

  @override
  String get workerReviewChanges => 'Review changes';

  @override
  String get workerReviewTitle => 'Review changes';

  @override
  String workerReviewIntro(String email) {
    return 'Changes for $email:';
  }

  @override
  String get workerReviewAdded => 'Given';

  @override
  String get workerReviewRemoved => 'Taken away';

  @override
  String get workerReviewBack => 'Back';

  @override
  String get workerReactivateReviewTitle => 'Reactivate with these permissions?';

  @override
  String workerReactivateReview(String email, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count permissions',
      one: '1 permission',
      zero: 'no permissions',
    );
    return '$email comes back with $_temp0:';
  }

  @override
  String get permGroupMasterData => 'Products, customers and godowns';

  @override
  String get permGroupStock => 'Stock';

  @override
  String get permGroupOrders => 'Orders';

  @override
  String get permGroupDispatch => 'Dispatch and returns';

  @override
  String get permGroupReceivables => 'Invoices and receivables';

  @override
  String get permGroupPayments => 'Payments';

  @override
  String get permGroupOther => 'Other';

  @override
  String get permProductRead => 'See products';

  @override
  String get permProductManage => 'Add and edit products';

  @override
  String get permProductCostRead => 'See and set buying prices';

  @override
  String get permCustomerRead => 'See customers';

  @override
  String get permCustomerManage => 'Add and edit customers';

  @override
  String get permCustomerReceivablesRead => 'See customer credit and dues';

  @override
  String get permGodownManage => 'Add and rename godowns';

  @override
  String get permImportManage => 'Import from CSV files';

  @override
  String get permStockRead => 'See stock';

  @override
  String get permStockInward => 'Record stock received';

  @override
  String get permStockAdjust => 'Adjust stock';

  @override
  String get permOrderRead => 'See orders';

  @override
  String get permOrderCreate => 'Create orders';

  @override
  String get permOrderEdit => 'Edit orders';

  @override
  String get permOrderConfirm => 'Confirm orders';

  @override
  String get permOrderCancel => 'Cancel orders';

  @override
  String get permDispatchRead => 'See dispatches';

  @override
  String get permDispatchCreate => 'Create dispatches';

  @override
  String get permDispatchEdit => 'Edit dispatches';

  @override
  String get permDispatchConfirm => 'Confirm dispatches';

  @override
  String get permDispatchCancel => 'Cancel dispatches';

  @override
  String get permDispatchReverse => 'Reverse dispatches';

  @override
  String get permReturnRecord => 'Record returns';

  @override
  String get permInvoiceRead => 'See invoices';

  @override
  String get permInvoiceManage => 'Manage invoices and credit notes';

  @override
  String get permReceivableAdjust => 'Adjust customer dues';

  @override
  String get permPaymentRead => 'See payments';

  @override
  String get permPaymentClaimSubmit => 'Submit payment claims';

  @override
  String get permCashReceiptRecord => 'Record cash received';

  @override
  String get permCashReceiptReverse => 'Reverse cash receipts';

  @override
  String get permChequeManage => 'Manage cheques';

  @override
  String get permStatementImport => 'Import bank statements';

  @override
  String get permAllocationManage => 'Match payments to invoices';

  @override
  String get permAuditRead => 'See change history';

  @override
  String get permReportRead => 'See reports';

  @override
  String get permExportCreate => 'Export data';

  @override
  String get permReminderManage => 'Send reminders';

  @override
  String get permVoiceCommandUse => 'Use voice commands';

  @override
  String get commonDone => 'Done';

  @override
  String get workerInviteShareTitle => 'Share invitation';

  @override
  String workerInviteEmailed(String email) {
    return 'We emailed the invite link to $email. You can also send it yourself.';
  }

  @override
  String workerInviteWaiting(String email) {
    return '$email has not joined yet.';
  }

  @override
  String workerInviteExpires(String date) {
    return 'Link works until $date';
  }

  @override
  String get workerInviteLink => 'Invite link';

  @override
  String get workerInviteSendBy => 'Send the link by';

  @override
  String get workerShareWhatsApp => 'WhatsApp';

  @override
  String get workerShareSms => 'SMS';

  @override
  String get workerShareEmail => 'Email';

  @override
  String get workerShareCopy => 'Copy link';

  @override
  String get workerShareMore => 'More apps';

  @override
  String get workerInviteLinkCopied => 'Invite link copied';

  @override
  String get workerInviteNoApp => 'No app on this phone can open that. Try More apps or Copy link.';

  @override
  String workerInviteOnlyThem(String email) {
    return 'Only $email can use this link. They install DispatchPay, sign in with this email, then open the link or paste it in Join a business.';
  }

  @override
  String get workerInviteNoAccessYet => 'Once they join, they can do nothing until you give them permissions.';

  @override
  String workerInviteSubject(String business) {
    return 'Join $business on DispatchPay';
  }

  @override
  String workerInviteMessage(String business, String email, String link, String date) {
    return 'You\'re invited to work with $business on DispatchPay.\n\n1. Install the DispatchPay app.\n2. Sign in with $email.\n3. Open this link, or paste it in Join a business:\n$link\n\nThe link works until $date.';
  }

  @override
  String get workerInvitesTitle => 'Invitations waiting';

  @override
  String get workerInvitesEmpty => 'No invitations waiting.';

  @override
  String get workerInvitesHelp =>
      'Invitations sent from this phone that nobody has used yet. Tap one to send its link again.';

  @override
  String workerInvitesWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invitations waiting',
      one: '1 invitation waiting',
    );
    return '$_temp0';
  }

  @override
  String get workerInvitesWaitingHelp => 'Tap to share the link again';

  @override
  String get stockChange => 'Change stock';

  @override
  String get stockNoRead => 'You can record stock changes here, but you don\'t have permission to see stock levels.';

  @override
  String get stockEmpty => 'No stock yet. Receive stock or add opening stock to start.';

  @override
  String get stockGodown => 'Godown';

  @override
  String get stockAllGodowns => 'All godowns';

  @override
  String get stockAnyProduct => 'Any product';

  @override
  String get stockHideEmpty => 'Hide zero stock';

  @override
  String get stockHistory => 'Stock history';

  @override
  String get stockHistoryEmpty => 'No stock movements yet.';

  @override
  String get stockAllTypes => 'All';

  @override
  String get stockTypeOpening => 'Opening stock';

  @override
  String get stockTypeInward => 'Received';

  @override
  String get stockTypeAdjustment => 'Adjusted';

  @override
  String get stockTypeDispatch => 'Dispatched';

  @override
  String get stockTypeDispatchReversal => 'Dispatch reversed';

  @override
  String get stockTypeReturn => 'Returned';

  @override
  String get stockReasonDamage => 'Damaged';

  @override
  String get stockReasonLoss => 'Lost';

  @override
  String get stockReasonTheft => 'Stolen';

  @override
  String get stockReasonExpiry => 'Expired';

  @override
  String get stockReasonCountCorrection => 'Count correction';

  @override
  String get stockReasonOther => 'Other';

  @override
  String stockReferenceShown(String reference) {
    return 'Ref. $reference';
  }

  @override
  String stockEntered(String quantity) {
    return 'entered as $quantity';
  }

  @override
  String stockBalanceAfter(String quantity) {
    return 'Balance $quantity';
  }

  @override
  String get stockInwardTitle => 'Receive stock';

  @override
  String get stockInwardHelp => 'Goods that arrived at a godown, for example from a supplier.';

  @override
  String get stockOpeningTitle => 'Opening stock';

  @override
  String get stockOpeningHelp => 'What a godown already had when you started using DispatchPay.';

  @override
  String get stockOpeningLongHelp =>
      'What a godown already had when you started using DispatchPay. Only for a product with no stock history in this godown yet; after that, use Receive stock or Adjust stock.';

  @override
  String get stockAdjustTitle => 'Adjust stock';

  @override
  String get stockAdjustHelp => 'Correct stock that was damaged, lost, expired or miscounted.';

  @override
  String get stockAdjustLongHelp =>
      'Correct stock that was damaged, lost, stolen, expired or miscounted. Stock can never go below zero.';

  @override
  String get stockNoGodowns => 'There is no godown to work in. Ask the owner to add one or give you access.';

  @override
  String get stockReason => 'Reason';

  @override
  String get stockReference => 'Bill or reference number';

  @override
  String get stockReferenceHelp => 'Optional, e.g. the supplier\'s bill number';

  @override
  String get stockProducts => 'Products';

  @override
  String get stockAddProduct => 'Add product';

  @override
  String get stockRemoveLine => 'Remove from list';

  @override
  String get stockRemove => 'Remove';

  @override
  String get stockAdd => 'Add';

  @override
  String get stockQuantity => 'Quantity';

  @override
  String get stockUnit => 'Unit';

  @override
  String get stockNote => 'Note (optional)';

  @override
  String get stockNoteNeeded => 'Note (needed for Other)';

  @override
  String get stockReview => 'Review';

  @override
  String get stockPost => 'Save stock';

  @override
  String stockReviewGodown(String godown) {
    return 'Godown: $godown';
  }

  @override
  String stockReviewReason(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get stockReviewFinal => 'Once saved, this can\'t be edited. A mistake is corrected with an adjustment.';

  @override
  String get stockPostedTitle => 'Stock saved';

  @override
  String get stockPostedNowHave => 'This godown now has:';

  @override
  String get stockGodownRequired => 'Choose a godown.';

  @override
  String get stockReasonRequired => 'Choose a reason.';

  @override
  String get stockNoteRequired => 'Say what happened.';

  @override
  String get stockLinesRequired => 'Add at least one product.';

  @override
  String get stockQuantityInvalid => 'Enter a quantity above zero, with at most 6 decimals.';

  @override
  String get stockBatchChoose => 'Choose a batch';

  @override
  String get stockBatchChooseRequired => 'Choose the batch.';

  @override
  String get stockBatchRequired => 'Enter the batch number.';

  @override
  String get stockBatchExpiryOffline => 'You are offline: enter the expiry date printed on the pack.';

  @override
  String get stockProductUnknown => 'Product not on this phone';

  @override
  String get stockBatchExpiryRequired => 'A new batch needs an expiry date.';

  @override
  String get stockBatchExpiryIfNew => 'Needed for a new batch';

  @override
  String stockBatchExisting(String date) {
    return 'Existing batch, expires $date';
  }

  @override
  String get stockBatchTwice => 'This batch is already in the list.';

  @override
  String stockBatchShown(String number) {
    return 'Batch $number';
  }

  @override
  String get stockBatchCostHelp => 'Leave empty to use the product\'s buying price.';

  @override
  String get stockByBatch => 'Stock by batch';

  @override
  String get stockByBatchEmpty => 'No batch stock here. Turn on batch tracking for a product, then receive stock.';

  @override
  String get stockProductAlreadyAdded => 'This product is already in the list.';

  @override
  String stockTooManyLines(int count) {
    return 'At most $count products at a time.';
  }

  @override
  String stockReviewLine(String quantity, String product) {
    return '$quantity  $product';
  }

  @override
  String stockPostedLine(String sku, String quantity) {
    return '$sku: $quantity';
  }

  @override
  String get customerPickerTitle => 'Choose a customer';

  @override
  String get ordersSearchHint => 'Search by order number';

  @override
  String get ordersEmpty => 'No orders here.';

  @override
  String get ordersFilterOpen => 'To deliver';

  @override
  String get ordersFilterDrafts => 'Drafts';

  @override
  String get orderStatusDraft => 'Draft';

  @override
  String get orderStatusConfirmed => 'Confirmed';

  @override
  String get orderStatusPartlyDispatched => 'Partly dispatched';

  @override
  String get orderStatusFulfilled => 'Fulfilled';

  @override
  String get orderStatusCancelled => 'Cancelled';

  @override
  String get dispatchStatusReversed => 'Reversed';

  @override
  String get orderReasonCustomerRequest => 'Customer asked';

  @override
  String get orderReasonOutOfStock => 'Out of stock';

  @override
  String get orderReasonDuplicate => 'Duplicate order';

  @override
  String get orderReasonPricing => 'Price problem';

  @override
  String get orderReasonOther => 'Other';

  @override
  String get orderDraftTitle => 'Draft order';

  @override
  String get orderNew => 'New order';

  @override
  String get orderEditTitle => 'Edit draft';

  @override
  String get orderCustomer => 'Customer';

  @override
  String get orderChooseCustomer => 'Choose a customer';

  @override
  String get orderCustomerRequired => 'Choose a customer.';

  @override
  String get orderGodown => 'Dispatch from';

  @override
  String get orderRequestedDate => 'Wanted on';

  @override
  String get orderPromisedDate => 'Promised for';

  @override
  String get orderNoDate => 'Not set';

  @override
  String orderPricePer(String unit) {
    return 'Price per $unit';
  }

  @override
  String orderListPrice(String price) {
    return 'Leave empty to use the product price, $price';
  }

  @override
  String get orderNoListPrice => 'This product has no price; enter one before confirming';

  @override
  String get orderDiscount => 'Discount';

  @override
  String get orderTax => 'Tax';

  @override
  String get orderPriceInvalid => 'Enter an amount in rupees, e.g. 28.50';

  @override
  String get orderPercentInvalid => 'Enter 0 to 100';

  @override
  String get orderCharges => 'Extra charges';

  @override
  String get orderChargeLabel => 'Charge';

  @override
  String get orderChargeHint => 'e.g. Freight';

  @override
  String get orderChargeAmount => 'Amount';

  @override
  String get orderChargeLabelRequired => 'Name the charge.';

  @override
  String get orderAddCharge => 'Add charge';

  @override
  String get orderEstimate => 'Estimated total';

  @override
  String get orderEstimateUnknown => 'The total shows once every product has a price and quantity.';

  @override
  String get orderDraftNote => 'A draft reserves nothing and nobody owes anything until it is confirmed.';

  @override
  String get orderSaveDraft => 'Save draft';

  @override
  String orderTooManyLines(int count) {
    return 'At most $count products in an order.';
  }

  @override
  String get orderEdit => 'Edit';

  @override
  String get orderConfirm => 'Confirm';

  @override
  String get orderConfirmTitle => 'Confirm this order?';

  @override
  String orderConfirmBody(String customer, String total) {
    return '$customer will owe $total once it is delivered. Prices are fixed now, and the customer\'s credit limit is checked.';
  }

  @override
  String orderConfirmed(String number) {
    return 'Order $number confirmed';
  }

  @override
  String get orderNeedsPriceTitle => 'Prices missing';

  @override
  String orderNeedsPrice(String products) {
    return 'Set a price for: $products. Edit the draft to add it.';
  }

  @override
  String get orderChangePromise => 'Promise and note';

  @override
  String get orderSaved => 'Saved';

  @override
  String get orderTotals => 'Totals';

  @override
  String get orderTotalUnknown => 'The total shows once every product has a price.';

  @override
  String get orderAmount => 'Amount';

  @override
  String get orderTotal => 'Total';

  @override
  String get orderNoPrice => 'No price';

  @override
  String orderAtPrice(String price) {
    return 'at $price';
  }

  @override
  String orderLineDiscount(String percent) {
    return '$percent% off';
  }

  @override
  String orderLineTax(String percent) {
    return '$percent% tax';
  }

  @override
  String orderLineProgress(String dispatched, String cancelled, String left) {
    return 'Sent $dispatched · Cancelled $cancelled · Left $left';
  }

  @override
  String get orderCancellations => 'Cancelled';

  @override
  String get orderDispatches => 'Dispatches';

  @override
  String get orderDispatchDraft => 'Dispatch draft';

  @override
  String get orderCancelTitle => 'Cancel quantities';

  @override
  String get orderCancelDraftTitle => 'Cancel order';

  @override
  String get orderCancelHelp =>
      'Cancel what is still to be delivered. What was already dispatched stays. Once nothing is left, the order closes.';

  @override
  String get orderCancelDraftHelp => 'The whole draft is cancelled.';

  @override
  String get orderCancelWarning => 'This can\'t be undone.';

  @override
  String get orderCancelAction => 'Cancel';

  @override
  String get orderCancelled => 'Cancelled';

  @override
  String get orderDispatchTitle => 'Create dispatch';

  @override
  String get orderDispatchHelp =>
      'Creates a dispatch draft for what is chosen. Stock only leaves the godown when the dispatch is confirmed.';

  @override
  String get orderDispatchAction => 'Create dispatch';

  @override
  String get orderDispatchCreated => 'Dispatch draft created. Confirm it under Dispatches.';

  @override
  String get orderEverythingLeft => 'Everything that is left';

  @override
  String orderLeft(String quantity) {
    return 'Left: $quantity';
  }

  @override
  String get orderMoreThanLeft => 'More than is left';

  @override
  String get orderNothingChosen => 'Enter a quantity for at least one product.';

  @override
  String get dispatchesSearchHint => 'Search by dispatch number';

  @override
  String get dispatchesEmpty => 'No dispatches here.';

  @override
  String get dispatchStatusDispatched => 'Dispatched';

  @override
  String get dispatchNew => 'New dispatch';

  @override
  String get dispatchEditTitle => 'Edit dispatch draft';

  @override
  String get dispatchDirectHelp =>
      'Goods sent without an order. It is saved as a draft; stock leaves only when the dispatch is confirmed.';

  @override
  String get dispatchOrderEditHelp =>
      'Quantities can\'t be more than the order has left. Products can\'t be added to an order\'s dispatch.';

  @override
  String dispatchForOrder(String number) {
    return 'For order $number';
  }

  @override
  String get dispatchDirect => 'Without an order';

  @override
  String get dispatchDate => 'Dispatch date';

  @override
  String get dispatchDateDefault => 'The day it is confirmed';

  @override
  String get dispatchTransport => 'Transport';

  @override
  String get dispatchVehicle => 'Vehicle number';

  @override
  String get dispatchDriver => 'Driver name';

  @override
  String get dispatchDriverPhone => 'Driver phone';

  @override
  String get dispatchTransportReference => 'LR or transport reference';

  @override
  String batchExpiredAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Expired $days days ago',
      one: 'Expired 1 day ago',
    );
    return '$_temp0';
  }

  @override
  String batchExpiresIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Expires in $days days',
      one: 'Expires in 1 day',
      zero: 'Expires today',
    );
    return '$_temp0';
  }

  @override
  String get dispatchBatchesChoose => 'Choose batches';

  @override
  String get dispatchBatchesOffline =>
      'Choosing batches needs internet. Without a choice, the soonest expiring ones are taken.';

  @override
  String get dispatchBatchesAuto => 'Soonest expiry first';

  @override
  String get dispatchBatchesUse => 'Use these batches';

  @override
  String get dispatchBatchesHelp =>
      'Say how much to take from each batch. Or leave it: the batches that expire soonest are taken when you confirm.';

  @override
  String get dispatchBatchesNone => 'This godown has no stock in any batch of this product.';

  @override
  String get dispatchBatchesMustAddUp => 'The batches must add up to the line\'s quantity.';

  @override
  String get dispatchBatchesChosen => 'Chosen';

  @override
  String dispatchBatchesOf(String chosen, String total) {
    return '$chosen of $total';
  }

  @override
  String dispatchBatchAvailable(String quantity) {
    return 'In stock $quantity';
  }

  @override
  String dispatchBatchMoreThanStock(String quantity) {
    return 'Only $quantity in stock now';
  }

  @override
  String get dispatchBatchesPlanned => 'If confirmed now, soonest expiry first:';

  @override
  String get dispatchBatchShort =>
      'A chosen batch does not have enough stock in this godown. Edit the draft and choose other batches.';

  @override
  String get dispatchExpiryNotice => 'Some batches have expired or expire soon. See the products below.';

  @override
  String get dispatchBeforeBatches =>
      'These goods may have been sent before their product tracked batches, so they can\'t go back into stock here. Record a return, write them off, then receive them as new stock with a batch.';

  @override
  String returnBatchRestocked(String quantity) {
    return 'Back in stock $quantity';
  }

  @override
  String get inspectBatchOrder => 'Goes back into the batches in the order shown.';

  @override
  String get dispatchConfirmTitle => 'Confirm this dispatch?';

  @override
  String get dispatchConfirmHelp =>
      'Stock leaves the godown now and the invoice is created. A confirmed dispatch can\'t be edited; a mistake is reversed.';

  @override
  String dispatchStockAfter(String now, String after) {
    return 'In stock $now, after $after';
  }

  @override
  String get dispatchStockShort => 'Not enough stock';

  @override
  String dispatchConfirmed(String number) {
    return 'Dispatch $number confirmed';
  }

  @override
  String get dispatchCancelTitle => 'Cancel dispatch draft';

  @override
  String get dispatchCancelHelp =>
      'The draft is cancelled; no stock has moved. What it was for stays open on the order.';

  @override
  String get dispatchCancelled => 'Dispatch draft cancelled';

  @override
  String get dispatchReasonNotNeeded => 'Not needed';

  @override
  String get dispatchReasonDuplicate => 'Duplicate';

  @override
  String get dispatchReasonWrongDetails => 'Wrong details';

  @override
  String get reversalReasonWrongEntry => 'Wrong entry';

  @override
  String get reversalReasonWrongCustomer => 'Wrong customer';

  @override
  String get reversalReasonWrongQuantity => 'Wrong quantity';

  @override
  String get reversalReasonNotDelivered => 'Not delivered';

  @override
  String get dispatchReverse => 'Reverse';

  @override
  String get dispatchReverseTitle => 'Reverse dispatch';

  @override
  String get dispatchReverseHelp =>
      'For a dispatch entered by mistake: the stock comes back into the godown and the order reopens. Goods the customer sends back are recorded as a return.';

  @override
  String get dispatchEverythingOut => 'Everything still with the customer';

  @override
  String get dispatchReversed => 'Dispatch reversed';

  @override
  String dispatchReversibleUntil(String date) {
    return 'Can be reversed until $date';
  }

  @override
  String get dispatchWindowClosed => 'The time to reverse this dispatch has passed. Record a return instead.';

  @override
  String dispatchLineProgress(String reversed, String returned, String outstanding) {
    return 'Reversed $reversed · Returned $returned · With customer $outstanding';
  }

  @override
  String dispatchWithCustomer(String quantity) {
    return 'With customer: $quantity';
  }

  @override
  String get dispatchMoreThanWithCustomer => 'More than the customer has';

  @override
  String get dispatchNothingOut => 'Nothing is left with the customer.';

  @override
  String get dispatchReversals => 'Reversals';

  @override
  String get dispatchReturns => 'Returns';

  @override
  String get dispatchHistory => 'History';

  @override
  String get dispatchOpenOrder => 'Open order';

  @override
  String historyLine(String action, String date) {
    return '$action · $date';
  }

  @override
  String get historyCreated => 'Created';

  @override
  String get historyEdited => 'Edited';

  @override
  String get historyConfirmed => 'Confirmed';

  @override
  String get historyCancelled => 'Cancelled';

  @override
  String get historyReversed => 'Reversed';

  @override
  String get historyReturnRecorded => 'Return recorded';

  @override
  String get historyInspected => 'Inspected';

  @override
  String get returnRecord => 'Record return';

  @override
  String get returnHelp => 'Goods the customer sent back. They go back into stock only after they are inspected.';

  @override
  String returnRecorded(String number) {
    return 'Return $number recorded';
  }

  @override
  String get creditNote => 'Credit note';

  @override
  String get creditNotePending => 'Decide later';

  @override
  String get creditNoteRequired => 'Needed';

  @override
  String get creditNoteNotRequired => 'Not needed';

  @override
  String get returnsEmpty => 'No returns here.';

  @override
  String get returnStatusReceived => 'To inspect';

  @override
  String get returnStatusInspected => 'Inspected';

  @override
  String get returnsPickDispatch => 'Choose a dispatch';

  @override
  String get returnsNoDispatches => 'No confirmed dispatches.';

  @override
  String get returnDraftTitle => 'Return';

  @override
  String returnForDispatch(String number) {
    return 'Dispatch $number';
  }

  @override
  String returnReceivedOn(String date) {
    return 'Received $date';
  }

  @override
  String returnInspectedOn(String date) {
    return 'Inspected $date';
  }

  @override
  String returnLineResult(String restocked, String writtenOff) {
    return 'Back in stock $restocked · Written off $writtenOff';
  }

  @override
  String get returnInspect => 'Inspect';

  @override
  String get inspectTitle => 'Inspect return';

  @override
  String get inspectHelp =>
      'For each product, how much is fit to go back into stock. The rest is written off, with a reason.';

  @override
  String get inspectRestock => 'Back to stock';

  @override
  String inspectReturned(String quantity) {
    return 'Returned $quantity';
  }

  @override
  String get inspectMoreThanReturned => 'More than was returned';

  @override
  String get inspectWriteOffReason => 'Why the rest is written off';

  @override
  String get inspectWriteOffRequired => 'Choose why the rest is written off.';

  @override
  String get inspectFinal => 'Once saved, this can\'t be changed.';

  @override
  String get inspectSave => 'Save inspection';

  @override
  String get inspectDone => 'Return inspected';

  @override
  String get inspectNote => 'Inspection note (optional)';

  @override
  String get writeOffDefective => 'Defective';

  @override
  String get writeOffWrongItem => 'Wrong item';

  @override
  String get settingsDispatch => 'Dispatch';

  @override
  String get settingsNearExpiry => 'Expiry warning';

  @override
  String get settingsNearExpiryHelp =>
      'How many days before its expiry date a batch is warned about, on dispatches and in the near-expiry report.';

  @override
  String get settingsNearExpiryInvalid => 'Enter 0 to 3650 days.';

  @override
  String settingsNearExpiryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days before',
      one: '1 day before',
      zero: 'On the expiry date',
    );
    return '$_temp0';
  }

  @override
  String get settingsReversalWindow => 'Reversal window';

  @override
  String get settingsReversalNoLimit => 'No limit';

  @override
  String settingsReversalDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
      zero: 'Not allowed',
    );
    return '$_temp0';
  }

  @override
  String get settingsReversalHelp =>
      'How many days after confirming a dispatch it can still be reversed. Leave empty for no limit.';

  @override
  String get settingsReversalDaysLabel => 'Days';

  @override
  String get settingsReversalInvalid => 'Enter 0 to 3650 days, or leave empty.';

  @override
  String get inspectNoteNeeded => 'Inspection note (needed for Other)';

  @override
  String get invoicesSearchHint => 'Search by invoice number';

  @override
  String get invoicesEmpty => 'No invoices here.';

  @override
  String get invoicesFilterOpen => 'Open';

  @override
  String get invoicesFilterOverdue => 'Overdue';

  @override
  String get invoicesFilterReview => 'Needs review';

  @override
  String get invoicesFilterSettled => 'Settled';

  @override
  String get invoicesFilterPricePending => 'Needs prices';

  @override
  String invoiceDue(String date) {
    return 'Due $date';
  }

  @override
  String get invoiceOutstanding => 'Outstanding';

  @override
  String invoiceOutstandingShort(String amount) {
    return '$amount due';
  }

  @override
  String get invoiceDate => 'Invoice date';

  @override
  String get invoiceDueDate => 'Due date';

  @override
  String get invoiceDueDefault => 'From the customer\'s payment terms';

  @override
  String get invoiceGoods => 'Goods';

  @override
  String get invoiceSource => 'Recorded';

  @override
  String get invoiceSourceManual => 'In DispatchPay';

  @override
  String get invoiceSourceExternal => 'From another system, e.g. Tally';

  @override
  String get invoiceSourceImported => 'Imported';

  @override
  String get invoiceSourceDispatch => 'From a dispatch';

  @override
  String get invoiceSourceIssued => 'Issued in DispatchPay';

  @override
  String get invoiceReviewHelp =>
      'A linked dispatch was reversed. Check this invoice, give a credit note if needed, then mark it reviewed.';

  @override
  String get invoiceReviewResolve => 'Mark reviewed';

  @override
  String get invoiceReviewNote => 'What was done';

  @override
  String get invoiceReviewNoteRequired => 'Say what was done.';

  @override
  String get invoiceReviewed => 'Marked reviewed';

  @override
  String get invoiceLink => 'Link invoice';

  @override
  String get invoiceLinkHelp =>
      'Record the bill made for this dispatch, e.g. in Tally, or pick one already recorded for this customer.';

  @override
  String invoiceWorth(String goods, String discount, String tax) {
    return 'At order prices: goods $goods, discount $discount, tax $tax';
  }

  @override
  String get invoiceLinkNew => 'New invoice';

  @override
  String get invoiceLinkExisting => 'Existing invoice';

  @override
  String get invoiceNumber => 'Invoice number';

  @override
  String get invoiceNumberRequired => 'Enter the invoice number.';

  @override
  String get invoiceGoodsAmount => 'Goods amount';

  @override
  String get invoiceDiscountAmount => 'Discount';

  @override
  String get invoiceTaxAmount => 'Tax';

  @override
  String get invoiceAmountInvalid => 'Enter an amount in rupees, e.g. 28.50';

  @override
  String get invoiceChoose => 'Choose an invoice';

  @override
  String get invoiceChooseRequired => 'Choose an invoice.';

  @override
  String invoiceLinked(String number) {
    return 'Invoice $number linked';
  }

  @override
  String get invoiceLinkedInvoices => 'Linked invoices';

  @override
  String get invoiceNumberTaken =>
      'An invoice with this number is already recorded with other details. Pick it under Existing invoice.';

  @override
  String get invoicesNoneToPick => 'This customer has no open invoices.';

  @override
  String get creditNotesTab => 'Credit notes';

  @override
  String get adjustmentsTab => 'Adjustments';

  @override
  String get creditsPending => 'Waiting for approval';

  @override
  String get creditApproved => 'Approved';

  @override
  String get creditRejected => 'Rejected';

  @override
  String get creditNotesEmpty => 'No credit notes here.';

  @override
  String get adjustmentsEmpty => 'No adjustments here.';

  @override
  String get creditNoteNew => 'New credit note';

  @override
  String get adjustmentNew => 'New adjustment';

  @override
  String get creditReasonSalesReturn => 'Goods returned';

  @override
  String get creditReasonPriceCorrection => 'Price correction';

  @override
  String get creditReasonQualityClaim => 'Quality claim';

  @override
  String get creditReasonScheme => 'Scheme';

  @override
  String get adjustmentTds => 'TDS';

  @override
  String get adjustmentWriteOff => 'Write-off';

  @override
  String get adjustmentRoundOff => 'Round-off';

  @override
  String get creditOnAccount => 'On account (no invoice)';

  @override
  String get creditInvoice => 'Invoice';

  @override
  String get creditDate => 'Date';

  @override
  String get creditToday => 'Today';

  @override
  String get creditType => 'Type';

  @override
  String get creditNoteHelp =>
      'Lowers what the customer owes, once approved. Against an invoice it can\'t be more than is outstanding.';

  @override
  String get adjustmentHelp =>
      'For TDS deducted, a discount given, a small balance rounded off or an amount written off. Counts once approved.';

  @override
  String get adjustmentNoteNeeded => 'Note (needed for a write-off)';

  @override
  String get creditAmountInvalid => 'Enter an amount above zero, in rupees.';

  @override
  String creditForReturn(String number) {
    return 'For return $number';
  }

  @override
  String creditCreated(String number) {
    return '$number sent for approval';
  }

  @override
  String get creditApprove => 'Approve';

  @override
  String get creditReject => 'Reject';

  @override
  String creditApproveTitle(String number) {
    return 'Approve $number?';
  }

  @override
  String creditApproveBody(String customer, String amount) {
    return '$customer will owe $amount less.';
  }

  @override
  String creditRejectTitle(String number) {
    return 'Reject $number?';
  }

  @override
  String get creditRejectBody => 'It will never count.';

  @override
  String get creditOwnNeedsOther => 'Someone else must approve what you created.';

  @override
  String creditCreatedOn(String date) {
    return 'Created $date';
  }

  @override
  String get creditDecisionNote => 'Decision note';

  @override
  String get statementTitle => 'Statement';

  @override
  String get statementFrom => 'From';

  @override
  String get statementTo => 'To';

  @override
  String get statementFromStart => 'The start';

  @override
  String get statementClosing => 'Closing balance';

  @override
  String statementBalance(String amount) {
    return 'Balance $amount';
  }

  @override
  String get statementEmpty => 'No entries in this period.';

  @override
  String statementTotals(String debit, String credit) {
    return 'Billed $debit · Credited $credit';
  }

  @override
  String statementAdjustment(String type) {
    return '$type adjustment';
  }

  @override
  String get chargeOnTotal => 'On the total';

  @override
  String get chargePerUnit => 'Per unit';

  @override
  String get chargeRate => 'Rate per unit';

  @override
  String chargeComputed(String amount, String quantities) {
    return '= $amount for $quantities';
  }

  @override
  String get chargeNoQuantities => 'Enter product quantities first.';

  @override
  String get auditActivity => 'Activity';

  @override
  String get auditEmpty => 'No changes recorded yet.';

  @override
  String get auditSeeAll => 'See all activity';

  @override
  String get auditLoadFailed => 'Couldn\'t load the activity.';

  @override
  String get auditRecordHistory => 'All changes to this record';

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
  String get auditByYou => 'You';

  @override
  String get auditByMember => 'A team member';

  @override
  String get auditBySystem => 'DispatchPay (automatic)';

  @override
  String auditBySystemFor(String name) {
    return 'Automatic, for $name';
  }

  @override
  String get auditWho => 'Who';

  @override
  String get auditWhen => 'When';

  @override
  String get auditHow => 'How';

  @override
  String get auditStartedBy => 'Started by';

  @override
  String get auditApprovedBy => 'Approved by';

  @override
  String get auditChanges => 'Changes';

  @override
  String get auditNoChanges => 'No field details for this change.';

  @override
  String auditChange(String before, String after) {
    return '$before → $after';
  }

  @override
  String get auditNoValue => '(none)';

  @override
  String get auditSourceManual => 'In the app';

  @override
  String get auditSourceVoice => 'By voice';

  @override
  String get auditSourceImport => 'From an import';

  @override
  String get auditSourceSync => 'Offline sync';

  @override
  String get auditSourceSystem => 'Automatic';

  @override
  String get auditResourceOrder => 'Order';

  @override
  String get auditResourceDispatch => 'Dispatch';

  @override
  String get auditResourceReturn => 'Return';

  @override
  String get auditResourceInvoice => 'Invoice';

  @override
  String get auditResourceStockEntry => 'Stock entry';

  @override
  String get auditResourceStockMovement => 'Stock movement';

  @override
  String get auditResourceBusiness => 'Business';

  @override
  String get auditResourceProduct => 'Product';

  @override
  String get auditResourceProductBatch => 'Product batch';

  @override
  String get auditResourceCustomer => 'Customer';

  @override
  String get auditResourceGodown => 'Godown';

  @override
  String get auditResourceWorker => 'Worker';

  @override
  String get auditResourceInvitation => 'Invitation';

  @override
  String get auditResourceImport => 'Import';

  @override
  String get auditResourceCreditNote => 'Credit note';

  @override
  String get auditResourceAdjustment => 'Adjustment';

  @override
  String get auditActionApproved => 'Approved';

  @override
  String get auditActionRejected => 'Rejected';

  @override
  String get auditActionSuspended => 'Suspended';

  @override
  String get auditActionReactivated => 'Reactivated';

  @override
  String get auditActionInvited => 'Invited';

  @override
  String get auditActionJoined => 'Joined';

  @override
  String get auditActionPermissionsChanged => 'Permissions changed';

  @override
  String get auditActionGodownsChanged => 'Godowns changed';

  @override
  String get auditActionAliasAdded => 'Other name added';

  @override
  String get auditActionConversionsChanged => 'Unit conversions changed';

  @override
  String get auditActionCheckStarted => 'Check started';

  @override
  String get auditActionChecked => 'Checked';

  @override
  String get auditActionImportStarted => 'Import started';

  @override
  String get auditActionImported => 'Imported';

  @override
  String get auditActionStockReceived => 'Stock received';

  @override
  String get auditActionOpeningStock => 'Opening stock';

  @override
  String get auditActionAdjusted => 'Adjusted';

  @override
  String get auditActionRecorded => 'Recorded';

  @override
  String get auditActionDispatched => 'Goods dispatched';

  @override
  String get auditActionDispatchReversed => 'Dispatch reversed';

  @override
  String get auditActionDispatchLinked => 'Dispatch linked';

  @override
  String get auditActionFlagged => 'Flagged for review';

  @override
  String get auditActionReviewCleared => 'Review cleared';

  @override
  String get auditActionOpeningBalance => 'Opening balance';

  @override
  String get auditActionSettingsChanged => 'Settings changed';

  @override
  String get featureBank => 'Bank';

  @override
  String get importTypeBankStatement => 'Bank statement';

  @override
  String get importTypeBankStatementHelp => 'Money credited to one bank account, from the bank\'s CSV.';

  @override
  String get linkOpenFailed => 'Couldn\'t open the file. Try again.';

  @override
  String get invoiceOpeningBalance => 'Opening balance';

  @override
  String get payMethodUpi => 'UPI';

  @override
  String get payMethodBankTransfer => 'Bank transfer';

  @override
  String get payMethodCheque => 'Cheque';

  @override
  String get payMethodCash => 'Cash';

  @override
  String get payMethodOther => 'Other';

  @override
  String get claimStatusSubmitted => 'Open';

  @override
  String get claimStatusReceived => 'Received';

  @override
  String get claimStatusWithdrawn => 'Withdrawn';

  @override
  String get proofStatusAwaitingUpload => 'Uploading';

  @override
  String get proofStatusPendingScan => 'Being checked';

  @override
  String get proofStatusAvailable => 'Ready';

  @override
  String get proofStatusRejected => 'Rejected';

  @override
  String get proofStatusExpired => 'Not uploaded';

  @override
  String get cashStatusSettled => 'Received';

  @override
  String get cashStatusReversed => 'Reversed';

  @override
  String get chequeStatusPending => 'Pending';

  @override
  String get chequeStatusCleared => 'Cleared';

  @override
  String get chequeStatusReturned => 'Returned';

  @override
  String get bankCreditNeedsReview => 'Needs review';

  @override
  String get bankCreditUnassigned => 'No customer yet';

  @override
  String get bankCreditAssigned => 'Given to customer';

  @override
  String get bankCreditLinked => 'Cheque money';

  @override
  String get bankCreditDuplicate => 'Duplicate';

  @override
  String get paySourceCash => 'Cash';

  @override
  String get paySourceCheque => 'Cheque';

  @override
  String get paySourceBank => 'Bank credit';

  @override
  String get payEvidenceNone => 'No claim';

  @override
  String get payEvidenceClaimed => 'Claimed';

  @override
  String get payEvidenceVerified => 'Verified';

  @override
  String get payCaptureReceived => 'Money in';

  @override
  String get payCapturePending => 'Awaiting clearance';

  @override
  String get payCaptureCleared => 'Cleared';

  @override
  String get payCaptureReturned => 'Returned';

  @override
  String get paySettled => 'Settled';

  @override
  String get payUnsettled => 'Not settled';

  @override
  String get payReversed => 'Reversed';

  @override
  String get payAllocatedFull => 'Fully applied';

  @override
  String get payAllocatedPartial => 'Partly applied';

  @override
  String get payAllocatedNone => 'Not applied';

  @override
  String bankAccountLabel(String name, String last4) {
    return '$name ••$last4';
  }

  @override
  String get payReason => 'Reason';

  @override
  String get payReasonRequired => 'Enter a reason.';

  @override
  String get payStatus => 'Status';

  @override
  String get payApplied => 'Applied to invoices';

  @override
  String get payUnapplied => 'Not yet applied';

  @override
  String get payAppliedTo => 'Applied to';

  @override
  String get payReversedOn => 'Reversed on';

  @override
  String get payReversedBy => 'By';

  @override
  String get payAnySettlement => 'Any';

  @override
  String payOpenRecord(String kind) {
    return 'Open the $kind';
  }

  @override
  String paySettlementTitle(String number) {
    return 'Payment $number';
  }

  @override
  String get paymentsEmpty => 'No money recorded yet.';

  @override
  String get paymentAnswersClaim => 'Answers claim';

  @override
  String get paymentNoClaim => 'None';

  @override
  String get shareOverOutstanding => 'More than this invoice\'s outstanding.';

  @override
  String get sharesTitle => 'Apply to invoices (optional)';

  @override
  String get sharesHelp => 'What you don\'t apply now stays with the customer, to apply later.';

  @override
  String get sharesRemove => 'Remove';

  @override
  String sharesOver(String amount) {
    return 'Together more than $amount.';
  }

  @override
  String sharesLeft(String amount) {
    return '$amount left to apply later.';
  }

  @override
  String get sharesAdd => 'Add invoice';

  @override
  String get claimsHelp =>
      'A claim is the customer\'s word that they paid. It doesn\'t lower what they owe until the money arrives.';

  @override
  String get claimsEmpty => 'No claims here.';

  @override
  String get claimsNoneToPick => 'This customer has no open claim for this kind of payment.';

  @override
  String get claimChoose => 'Choose the claim';

  @override
  String get claimNew => 'New claim';

  @override
  String get claimMethod => 'Paid by';

  @override
  String get claimReference => 'Reference';

  @override
  String get claimReferenceNeeded => 'Reference (UTR or cheque number)';

  @override
  String get claimReferenceHelp => 'As shown in the bank app or on the cheque.';

  @override
  String get claimReferenceRequired => 'Enter the reference for this kind of payment.';

  @override
  String get claimPaidOn => 'Paid on';

  @override
  String get claimInvoices => 'Which invoices (optional)';

  @override
  String get claimInvoicesHelp => 'A hint for whoever applies the money; nothing is applied now.';

  @override
  String get claimSubmit => 'Submit claim';

  @override
  String get claimNotMoney => 'This is only a claim. The customer\'s balance changes once the money is recorded.';

  @override
  String get claimSubmittedBy => 'Submitted by';

  @override
  String get claimWithdrawTitle => 'Withdraw this claim?';

  @override
  String get claimWithdrawBody => 'It stays in the history but no money can answer it.';

  @override
  String get claimWithdraw => 'Withdraw';

  @override
  String get claimWithdrawn => 'Claim withdrawn.';

  @override
  String get claimWithdrawNote => 'Why withdrawn';

  @override
  String get proofsTitle => 'Screenshots';

  @override
  String get proofsEmpty => 'No screenshot yet.';

  @override
  String get proofAdd => 'Add screenshot';

  @override
  String get proofAdded => 'Screenshot added.';

  @override
  String proofRejectedBecause(String reason) {
    return 'Rejected: $reason';
  }

  @override
  String get cashEmpty => 'No cash receipts here.';

  @override
  String get cashNew => 'Record cash';

  @override
  String get cashHelp => 'Cash counts toward what the customer owes as soon as it is recorded.';

  @override
  String get cashReceivedOn => 'Received on';

  @override
  String get cashReceivedBy => 'Received by';

  @override
  String get cashRecord => 'Record cash';

  @override
  String cashReverseTitle(String number) {
    return 'Reverse $number?';
  }

  @override
  String cashReverseBody(String amount) {
    return '$amount will stop counting and anything applied from it is undone.';
  }

  @override
  String get cashReverse => 'Reverse';

  @override
  String get cashReversed => 'Cash receipt reversed.';

  @override
  String get cashReversalTitle => 'Reversal';

  @override
  String get chequesEmpty => 'No cheques here.';

  @override
  String get chequeNew => 'Record cheque';

  @override
  String get chequeHelp => 'A cheque counts toward what the customer owes only once it clears.';

  @override
  String get chequeRecord => 'Record cheque';

  @override
  String get chequeNumber => 'Cheque number';

  @override
  String chequeNumberShort(String number) {
    return 'Cheque $number';
  }

  @override
  String get chequeNumberInvalid => 'Enter the 6-digit cheque number.';

  @override
  String get chequeDate => 'Cheque date';

  @override
  String get chequeDateChoose => 'Choose the date on the cheque';

  @override
  String get chequeDateRequired => 'Choose the date on the cheque.';

  @override
  String get chequeBank => 'Bank (optional)';

  @override
  String get chequeBranch => 'Branch (optional)';

  @override
  String get chequeStale => 'Stale';

  @override
  String get chequeStaleNote => 'This cheque is more than three months old; the bank may not accept it.';

  @override
  String get chequePostDated => 'Post-dated: the date on the cheque is still to come.';

  @override
  String get chequePendingNote => 'Waiting for the bank. Clear it once the money is in the account.';

  @override
  String get chequePresentation => 'Times presented';

  @override
  String get chequeClear => 'Clear';

  @override
  String chequeClearHelp(String customer, String amount, String number) {
    return '$customer\'s cheque $number for $amount reached the account.';
  }

  @override
  String get chequeCleared => 'Cheque cleared.';

  @override
  String get chequeClearedOn => 'Cleared on';

  @override
  String get chequeClearedBy => 'Cleared by';

  @override
  String get chequeBankReference => 'Bank reference';

  @override
  String get chequeReferenceRequired => 'Enter the bank\'s reference for the credit.';

  @override
  String chequeClearanceTitle(int presentation) {
    return 'Cleared (time $presentation)';
  }

  @override
  String get chequeReturn => 'Returned';

  @override
  String get chequeReturnTitle => 'Record as returned?';

  @override
  String get chequeReturnBody => 'The bank sent the cheque back unpaid.';

  @override
  String get chequeReturnClearedBody =>
      'The bank sent the cheque back after clearing it. Its money stops counting and anything applied from it is undone.';

  @override
  String get chequeReturned => 'Cheque recorded as returned.';

  @override
  String get chequeReturnedOn => 'Returned on';

  @override
  String chequeReturnedTitle(int presentation) {
    return 'Returned (time $presentation)';
  }

  @override
  String get chequeRepresent => 'Present again';

  @override
  String get chequeRepresented => 'Cheque is pending again.';

  @override
  String get bankAccounts => 'Accounts';

  @override
  String get bankAccount => 'Bank account';

  @override
  String get bankAccountsEmpty => 'No bank accounts yet. The owner adds them.';

  @override
  String get bankAccountsEmptyOwner => 'No bank accounts yet. Add the accounts customers pay into.';

  @override
  String get bankAdd => 'Add account';

  @override
  String get bankAccountName => 'Name';

  @override
  String get bankNameRequired => 'Enter a name for the account.';

  @override
  String get bankLast4 => 'Last 4 digits (optional)';

  @override
  String get bankLast4Invalid => 'Enter exactly 4 digits.';

  @override
  String get bankArchive => 'Archive';

  @override
  String get bankArchiveTitle => 'Archive this account?';

  @override
  String bankArchiveBody(String account) {
    return 'No new statements can be imported into $account. Its credits stay.';
  }

  @override
  String get bankArchived => 'Account archived.';

  @override
  String get bankArchivedLabel => 'Archived';

  @override
  String get bankImportStatement => 'Import statement';

  @override
  String get bankImportHelp =>
      'Choose the account and the CSV statement downloaded from the bank. Each credit becomes money to give to a customer; nothing is saved until you import the checked rows.';

  @override
  String get bankImportNoAccount => 'Add a bank account first.';

  @override
  String get bankResultCredits => 'Credits';

  @override
  String get bankResultNeedsReview => 'Need review';

  @override
  String get bankResultCheques => 'Matched to cheques';

  @override
  String get bankResultDebits => 'Debits (ignored)';

  @override
  String get bankResultSkipped => 'Rows skipped';

  @override
  String get bankCreditsEmpty => 'No bank credits here.';

  @override
  String get bankNoCustomer => 'No customer yet';

  @override
  String get bankTxnDate => 'Credited on';

  @override
  String get bankReviewedBy => 'Reviewed by';

  @override
  String get bankPaymentsTitle => 'Payments';

  @override
  String bankNeedsReviewNote(String reason) {
    return 'This may repeat another credit: $reason';
  }

  @override
  String get bankUnassignedNote => 'Give this money to the customer who sent it.';

  @override
  String get bankConfirm => 'Not a duplicate';

  @override
  String get bankConfirmTitle => 'Keep this credit?';

  @override
  String get bankConfirmBody => 'It is money of its own, waiting for a customer.';

  @override
  String get bankConfirmed => 'Credit kept.';

  @override
  String get bankMarkDuplicate => 'Duplicate';

  @override
  String get bankMarkedDuplicate => 'Marked as duplicate.';

  @override
  String get bankChooseOriginal => 'Which credit does it repeat?';

  @override
  String get bankAssign => 'Give to customer';

  @override
  String bankAssignHelp(String amount, String reference) {
    return '$amount credited with reference $reference.';
  }

  @override
  String get bankAssigned => 'Given to the customer.';

  @override
  String get bankUnassign => 'Take back';

  @override
  String get bankUnassignTitle => 'Take this money back?';

  @override
  String bankUnassignBody(String customer) {
    return 'It stops counting for $customer and anything applied from it is undone.';
  }

  @override
  String get bankUnassigned => 'Money taken back.';

  @override
  String get errorDuplicatePaymentReference => 'A claim with this reference already exists.';

  @override
  String get errorProofLimitReached => 'This claim already has the most screenshots allowed.';

  @override
  String get errorInvalidClaimState => 'This claim has changed. Refresh and try again.';

  @override
  String get errorInvalidPaymentState => 'This money has changed. Refresh and try again.';

  @override
  String get errorOverAllocation => 'That is more than is left to apply, or more than an invoice\'s outstanding.';

  @override
  String get errorInvalidChequeState => 'This cheque has changed. Refresh and try again.';

  @override
  String get errorDuplicateCheque => 'This cheque is already recorded.';

  @override
  String get errorDuplicateBankReference => 'This bank reference is already used.';

  @override
  String get errorDuplicateBankAccount => 'An account with this name already exists.';

  @override
  String get errorInvalidCreditState => 'This bank credit has changed. Refresh and try again.';

  @override
  String get matchTitle => 'Apply to invoices';

  @override
  String get matchOpen => 'Apply to invoices';

  @override
  String get matchLeft => 'Left to apply';

  @override
  String get matchNotAllocatable =>
      'This money can be applied once it is verified and settled (for example, once a cheque clears).';

  @override
  String get matchAllApplied => 'All of this money is applied.';

  @override
  String get matchSuggestions => 'Suggested invoices';

  @override
  String get matchNoSuggestions => 'No invoice stands out. Apply it by hand.';

  @override
  String get matchStrong => 'Strong match';

  @override
  String get matchWeak => 'Weak match';

  @override
  String get matchWeakNote => 'Only the amount matches. Check with the customer before applying.';

  @override
  String get matchRuleClaimHint => 'Customer named this invoice';

  @override
  String get matchRuleInvoiceReference => 'Reference mentions this invoice';

  @override
  String get matchRuleOldestOpen => 'Oldest open invoice';

  @override
  String get matchRuleAmountEqual => 'Same amount';

  @override
  String matchDue(String date) {
    return 'due $date';
  }

  @override
  String matchSuggested(String amount) {
    return 'Suggested: $amount';
  }

  @override
  String get matchApprove => 'Apply';

  @override
  String get matchApproveTitle => 'Apply to this invoice?';

  @override
  String matchApproveBody(String invoice) {
    return 'How much of this money goes to $invoice?';
  }

  @override
  String matchAtMost(String amount) {
    return 'At most $amount.';
  }

  @override
  String get matchApproved => 'Applied to the invoice.';

  @override
  String get matchReject => 'Not this one';

  @override
  String get matchRejectTitle => 'Reject this suggestion?';

  @override
  String matchRejectBody(String invoice) {
    return '$invoice won\'t be suggested for this money again unless something changes.';
  }

  @override
  String get matchRejected => 'Suggestion rejected.';

  @override
  String matchRejectedBecause(String reason) {
    return 'Rejected: $reason';
  }

  @override
  String get matchByHand => 'Apply by hand';

  @override
  String get matchDecisions => 'Decisions';

  @override
  String matchDecisionApproved(String invoice) {
    return 'Applied to $invoice';
  }

  @override
  String matchDecisionRejected(String invoice) {
    return 'Rejected $invoice';
  }

  @override
  String allocateHelp(String customer, String amount) {
    return '$customer has $amount to apply. Choose the invoices and how much goes to each; the rest stays for later.';
  }

  @override
  String get allocateOn => 'Applied on';

  @override
  String get allocateApply => 'Apply';

  @override
  String get allocateNothing => 'Add at least one invoice.';

  @override
  String get allocateDone => 'Applied to the invoices.';

  @override
  String get allocationsEmpty => 'Nothing applied here.';

  @override
  String get allocationActive => 'Applied';

  @override
  String allocationFrom(String number) {
    return 'from $number';
  }

  @override
  String get allocationToInvoice => 'Invoice';

  @override
  String get allocationFromMoney => 'Money received';

  @override
  String get allocationHow => 'How';

  @override
  String get allocationBy => 'By';

  @override
  String get allocationSourceReceipt => 'While recording the money';

  @override
  String get allocationSourceManual => 'By hand';

  @override
  String get allocationSourceMatching => 'From a suggestion';

  @override
  String get allocationReverse => 'Take back';

  @override
  String get allocationReverseTitle => 'Take this back?';

  @override
  String allocationReverseBody(String invoice) {
    return '$invoice becomes open again by this amount, and the money waits to be applied.';
  }

  @override
  String get allocationReversed => 'Taken back.';

  @override
  String get advancesTitle => 'Advances';

  @override
  String get advancesHelp => 'Money and credit notes a customer has that aren\'t applied to an invoice yet.';

  @override
  String get advancesEmpty => 'Nothing waiting to be applied.';

  @override
  String get advanceTypePayment => 'Money';

  @override
  String advanceOf(String amount) {
    return 'of $amount';
  }

  @override
  String get invoicePaid => 'Paid';

  @override
  String get invoicePaymentsApplied => 'Payments applied';

  @override
  String get statementCheque => 'Cheque';

  @override
  String get statementReceiptReversed => 'Payment reversed';

  @override
  String get errorInvalidAllocationState => 'This was already taken back. Refresh to see it.';

  @override
  String get voiceHelp =>
      'Say or type what to do, for example “Ramesh se paanch hazaar cash mile”. Nothing happens until you check and confirm it.';

  @override
  String get voiceHindi => 'Hindi';

  @override
  String get voiceEnglish => 'English';

  @override
  String get voiceTranscript => 'What to do';

  @override
  String get voiceTranscriptHint => 'Sharma ji ko 10 carton Lux kal bhejna';

  @override
  String get voiceEmpty => 'Type what to do first.';

  @override
  String get voiceSend => 'Send';

  @override
  String get voiceRecent => 'Recent';

  @override
  String get voiceStatusReceived => 'Reading';

  @override
  String get voiceStatusNeedsClarification => 'Needs answers';

  @override
  String get voiceStatusReady => 'Ready to confirm';

  @override
  String get voiceStatusAnswered => 'Answered';

  @override
  String get voiceStatusNeedsSplit => 'Too many things';

  @override
  String get voiceStatusUnsupported => 'Not supported';

  @override
  String get voiceStatusFailed => 'Failed';

  @override
  String get voiceStatusExecuted => 'Done';

  @override
  String get voiceStatusCancelled => 'Cancelled';

  @override
  String get voiceStatusExpired => 'Expired';

  @override
  String get voiceIntentCreateOrder => 'New order';

  @override
  String get voiceIntentCreateDispatch => 'Send goods';

  @override
  String get voiceIntentCashReceipt => 'Cash received';

  @override
  String get voiceIntentPaymentClaim => 'Payment claim';

  @override
  String get voiceIntentUnknown => 'Voice command';

  @override
  String get voiceEffectOrder => 'Confirming creates a draft order. You can still edit it before confirming the order.';

  @override
  String get voiceEffectDispatch =>
      'Confirming creates a draft dispatch. Stock moves only when the dispatch is confirmed.';

  @override
  String get voiceEffectCash => 'Confirming records this cash as received from the customer.';

  @override
  String get voiceEffectClaim => 'Confirming records the customer\'s claim. It is not money received.';

  @override
  String voiceEffectOther(String action) {
    return 'Confirming does this: $action.';
  }

  @override
  String get voiceNothingYet => 'Nothing has happened yet.';

  @override
  String get voiceAnswerFirst => 'Answer the questions below first.';

  @override
  String get voiceOpenItems => 'Questions';

  @override
  String voiceHeard(String words) {
    return 'Heard “$words”';
  }

  @override
  String get voiceReasonMultiple => 'More than one match';

  @override
  String get voiceReasonNotFound => 'Not found';

  @override
  String get voiceReasonMissing => 'Not said';

  @override
  String get voiceReasonConfirmUnit => 'Confirm the unit';

  @override
  String get voiceRestate => 'This can\'t be fixed here. Cancel and say it again, or enter it by hand.';

  @override
  String get voiceRestateItems =>
      'No items were heard. Edit the words to add them (for example “10 kg rice”) and send again.';

  @override
  String get voiceNoMatch => 'No match found in your records.';

  @override
  String get voiceAddCustomer => 'Add this customer';

  @override
  String get voiceAddProduct => 'Add this product';

  @override
  String get voiceNotInListCustomer => 'Not in the list? Add the customer';

  @override
  String get voiceNotInListProduct => 'Not in the list? Add the product';

  @override
  String voiceAdded(String name) {
    return 'Added $name. Read the command again so it uses it.';
  }

  @override
  String get voiceReadAgain => 'Read again';

  @override
  String get voiceAskToAdd => 'Ask the owner to add it, then send the command again.';

  @override
  String get voiceAnswer => 'Save answers';

  @override
  String get voiceConfirm => 'Confirm';

  @override
  String get voiceCancel => 'Cancel command';

  @override
  String get voiceKeep => 'Keep';

  @override
  String get voiceCancelTitle => 'Cancel this command?';

  @override
  String get voiceCancelBody => 'Nothing will be created.';

  @override
  String get voiceCancelled => 'Command cancelled.';

  @override
  String get voiceCancelledNote => 'This command was cancelled. Nothing was created.';

  @override
  String get voiceReading => 'Understanding what you said…';

  @override
  String get voiceCheckAgain => 'Check again';

  @override
  String voiceExpires(String time) {
    return 'Confirm before $time.';
  }

  @override
  String get voiceProposalChanged => 'The proposal changed. Here is the latest one.';

  @override
  String get voiceDone => 'Done. Here is what was created.';

  @override
  String get voiceCreated => 'Created by this command';

  @override
  String get voiceAnswerTitle => 'Answer';

  @override
  String get voiceNoAnswer => 'The answer couldn\'t be read. Try again later.';

  @override
  String get voiceSplit => 'That was more than one thing. Say one thing at a time.';

  @override
  String get voiceUnsupported => 'This can\'t be done by voice yet.';

  @override
  String get voiceExpired => 'This command waited too long and expired. Nothing was created.';

  @override
  String get voiceFailed => 'This command couldn\'t be understood. Nothing was created.';

  @override
  String get voiceEditResend => 'Edit and send again';

  @override
  String get voiceOrByHand => 'Or enter it by hand from the menu.';

  @override
  String get errorInvalidVoiceState => 'This command has already moved on. Refresh to see where it is.';

  @override
  String get speechSpeak => 'Speak';

  @override
  String get speechDiscard => 'Discard';

  @override
  String speechListening(int seconds) {
    return 'Listening… $seconds s. Tap Done when you finish.';
  }

  @override
  String get speechTranscribing => 'Writing down what you said, on this phone…';

  @override
  String get speechPreparing => 'Getting speech ready…';

  @override
  String get speechTooShort => 'That was too short. Speak a little longer and try again.';

  @override
  String get speechNothingHeard => 'Nothing was heard. Try again closer to the phone, or type instead.';

  @override
  String get speechFailed => 'Speech couldn\'t be turned into text. Try again or type instead.';

  @override
  String get speechUnsupported => 'Speaking isn\'t available on this phone. Type what to do instead.';

  @override
  String get speechMicTitle => 'Use the microphone?';

  @override
  String get speechMicBody =>
      'DispatchPay listens only while you speak a command. Your voice is turned into text on this phone. The recording is not sent anywhere and is not kept.';

  @override
  String get speechContinue => 'Continue';

  @override
  String get speechNotNow => 'Not now';

  @override
  String get speechMicBlocked =>
      'The microphone is off for DispatchPay. Turn it on in Settings to speak commands, or type them instead.';

  @override
  String get speechOpenSettings => 'Open settings';

  @override
  String get speechDownloadTitle => 'Download speech once?';

  @override
  String speechDownloadBody(String size) {
    return 'Speaking needs a one-time download of $size. After that, speech works on this phone without internet.';
  }

  @override
  String get speechMobileData => 'You are on mobile data. Use Wi-Fi if you can.';

  @override
  String get speechDownload => 'Download';

  @override
  String speechDownloading(int percent) {
    return 'Downloading speech… $percent%';
  }

  @override
  String get speechDamaged => 'The download was damaged, so it was deleted. Try again.';

  @override
  String get speechDownloadFailed => 'The download stopped. Try again; it continues where it left off.';

  @override
  String get speechStoppedInBackground => 'Recording stopped because you left the app. Nothing was kept.';

  @override
  String get speechSettings => 'Speech settings';

  @override
  String get speechModelsHelp =>
      'Choose how speech is turned into text. More accurate choices are bigger downloads and take longer. Everything runs on this phone.';

  @override
  String get speechModelFast => 'Fast';

  @override
  String get speechModelBalanced => 'Balanced';

  @override
  String get speechModelAccurate => 'Most accurate';

  @override
  String speechMegabytes(int count) {
    return '$count MB';
  }

  @override
  String get speechDownloaded => 'Downloaded';

  @override
  String get speechDelete => 'Delete download';

  @override
  String get speechDeleted => 'Deleted.';

  @override
  String get invoicePricePendingTitle => 'Waiting for prices';

  @override
  String invoicePricePendingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lines have no price yet',
      one: '1 line has no price yet',
    );
    return '$_temp0. Nothing is owed on this invoice until every line is priced.';
  }

  @override
  String get invoiceAddPrices => 'Add prices';

  @override
  String get invoiceLineNoPrice => 'No price yet';

  @override
  String invoiceLineQuantityPrice(String quantity, String unit, String price) {
    return '$quantity $unit × $price';
  }

  @override
  String invoiceLineRates(String discount, String tax) {
    return 'Discount $discount% · Tax $tax%';
  }

  @override
  String get invoicePriceTitle => 'Add prices';

  @override
  String get invoicePriceHelp =>
      'Prices are per each line\'s unit. Once every line has a price the invoice is owed; after that it changes only through credit notes and adjustments.';

  @override
  String get invoicePriceRequired => 'Enter a price';

  @override
  String get invoicePriceSave => 'Save prices';

  @override
  String get invoicePricesSaved => 'Prices saved';

  @override
  String invoiceNowOwed(String number) {
    return 'Invoice $number is priced and now owed';
  }

  @override
  String get invoiceTotalZero => 'The total can\'t be zero';

  @override
  String get invoiceNew => 'New invoice';

  @override
  String get invoiceIssueHelp =>
      'Numbered like dispatch invoices. A line without a price takes the product\'s price; if the product has none, the invoice waits for prices.';

  @override
  String get invoiceIssue => 'Issue invoice';

  @override
  String invoiceIssued(String number) {
    return 'Invoice $number issued';
  }

  @override
  String get invoiceDueFromTerms => 'From payment terms';

  @override
  String get invoiceDueBeforeDate => 'The due date can\'t be before the invoice date';

  @override
  String get invoiceFromDispatch => 'Invoiced automatically when the dispatch was confirmed.';

  @override
  String get creditSourceReturn => 'Built from a return';

  @override
  String get creditReturnedGoods => 'Returned goods';

  @override
  String get creditReprice => 'Change prices';

  @override
  String get creditRepriceHelp =>
      'Each returned item is priced from its invoice line. Change a price here until the credit note is approved; the amount follows.';

  @override
  String get creditRepriced => 'Prices changed';

  @override
  String get returnCreditNoteBuilt => 'A credit note was built for these goods';

  @override
  String get inspectCreditNoteAuto =>
      'A credit note for the returned goods is built from the invoice prices when you save, and waits for approval.';

  @override
  String get notificationsAll => 'All';

  @override
  String get notificationsUnread => 'Unread';

  @override
  String get notificationsEmpty => 'No notifications.';

  @override
  String get notificationsUnreadEmpty => 'No unread notifications.';

  @override
  String get notificationsMarkAllRead => 'Mark all read';

  @override
  String notificationsMarkedAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notifications marked read',
      one: '1 notification marked read',
      zero: 'Nothing was unread',
    );
    return '$_temp0';
  }

  @override
  String notificationsUnreadTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread notifications',
      one: '1 unread notification',
    );
    return '$_temp0';
  }

  @override
  String reportsAsOf(String date) {
    return 'As of $date';
  }

  @override
  String get reportsAsOfToday => 'As of today';

  @override
  String get reportsToday => 'Today';

  @override
  String get reportSummaryTab => 'Summary';

  @override
  String get reportAgingTab => 'Aging';

  @override
  String get reportNearExpiryTab => 'Near expiry';

  @override
  String get nearExpiryDefaultDays => 'Days from settings';

  @override
  String nearExpiryWithin(int days) {
    return 'Within $days days';
  }

  @override
  String get nearExpiryExpiredBatches => 'Expired batches';

  @override
  String get nearExpirySoonBatches => 'Expiring soon';

  @override
  String get nearExpiryExpiredValue => 'Expired value';

  @override
  String get nearExpirySoonValue => 'Expiring soon value';

  @override
  String nearExpiryHelp(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Batches in stock that have expired or expire within $days days.',
      one: 'Batches in stock that have expired or expire within 1 day.',
      zero: 'Batches in stock that have expired or expire that day.',
    );
    return '$_temp0';
  }

  @override
  String get nearExpiryEmpty => 'No batches to worry about.';

  @override
  String get exportsNearExpiryHelp => 'Uses the expiry warning days from settings, for all your godowns.';

  @override
  String get reportUnmatchedTab => 'Unmatched money';

  @override
  String get reportSummaryHelp =>
      'What customers owe at the end of the day. Invoices still waiting for prices are left out.';

  @override
  String get reportTotalOutstanding => 'Total owed';

  @override
  String get reportOverdueAmount => 'Overdue';

  @override
  String get reportOpenInvoices => 'Open invoices';

  @override
  String get reportOverdueInvoices => 'Overdue invoices';

  @override
  String get reportCustomersOwing => 'Customers who owe';

  @override
  String get agingNotDue => 'Not due';

  @override
  String get aging1To30 => '1–30 days late';

  @override
  String get aging31To60 => '31–60 days late';

  @override
  String get aging61To90 => '61–90 days late';

  @override
  String get agingOver90 => 'Over 90 days late';

  @override
  String get agingAllCustomers => 'All customers';

  @override
  String agingOpenInvoices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count open invoices',
      one: '1 open invoice',
    );
    return '$_temp0';
  }

  @override
  String get agingEmpty => 'No customer owes anything.';

  @override
  String get unmatchedHelp => 'Money received or claimed that is not yet matched to invoices.';

  @override
  String get unmatchedPayments => 'Payments not yet applied';

  @override
  String get unmatchedBankCredits => 'Bank credits without a customer';

  @override
  String get unmatchedClaims => 'Open payment claims';

  @override
  String get unmatchedNone => 'None.';

  @override
  String unmatchedUnappliedOf(String unapplied, String amount) {
    return '$unapplied of $amount not applied';
  }

  @override
  String get reportExport => 'Export CSV';

  @override
  String get exportsHelp => 'Spreadsheet files of a report, made in the background. Each file is kept 7 days.';

  @override
  String get exportsReport => 'Report';

  @override
  String get exportsCreate => 'Create export';

  @override
  String get exportsStarted => 'Export started';

  @override
  String get exportsRecent => 'Exports from this phone';

  @override
  String get exportsEmpty => 'No exports yet.';

  @override
  String get exportStatusQueued => 'Waiting';

  @override
  String get exportStatusRunning => 'Being made';

  @override
  String get exportStatusReady => 'Ready';

  @override
  String get exportStatusFailed => 'Failed';

  @override
  String get exportStatusExpired => 'Expired';

  @override
  String get exportDownload => 'Download';

  @override
  String exportRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count rows', one: '1 row');
    return '$_temp0';
  }

  @override
  String get exportKept => 'Kept until';

  @override
  String get exportWorking => 'The file is being made. This page updates by itself.';

  @override
  String get exportExpiredHelp => 'The file is no longer kept. Export the report again.';

  @override
  String get exportFailedAccess => 'No file was made: you can no longer export reports.';

  @override
  String get exportFailedHelp => 'The file could not be made.';

  @override
  String get exportAgain => 'Export again';

  @override
  String get exportOpenFailed => 'The file couldn\'t be opened.';

  @override
  String get reportsAsOfLabel => 'As of';

  @override
  String get exportFile => 'File';

  @override
  String get remindersHelp =>
      'Reminders go by SMS only to customers who agreed to them. Record a customer\'s agreement on their page.';

  @override
  String get remindersQuietHours => 'Quiet hours';

  @override
  String remindersQuietBetween(String start, String end) {
    return 'No reminders from $start to $end';
  }

  @override
  String get remindersNoQuiet => 'No quiet hours: reminders can go at any time';

  @override
  String get remindersQuietHelp =>
      'Reminders due in quiet hours wait until they end. A customer gets at most one SMS a day.';

  @override
  String get remindersRules => 'Rules';

  @override
  String get remindersRuleNew => 'New rule';

  @override
  String get remindersRulesEmpty => 'No rules yet. Add one to start sending reminders.';

  @override
  String get remindersRuleOn => 'On';

  @override
  String get remindersRuleOff => 'Off';

  @override
  String remindersMinAmount(String amount) {
    return 'Only when $amount or more is owed';
  }

  @override
  String get reminderOnDueDate => 'on the due date';

  @override
  String reminderDaysBefore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count days before', one: '1 day before');
    return '$_temp0';
  }

  @override
  String reminderDaysAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count days after', one: '1 day after');
    return '$_temp0';
  }

  @override
  String get quietHoursOn => 'Keep quiet hours';

  @override
  String get quietHoursFrom => 'From';

  @override
  String get quietHoursUntil => 'Until';

  @override
  String get quietHoursSameTime => 'Pick two different times, or turn quiet hours off.';

  @override
  String get reminderRuleNew => 'New reminder rule';

  @override
  String get reminderRuleEdit => 'Edit reminder rule';

  @override
  String get reminderRuleName => 'Name';

  @override
  String get reminderRuleOffsets => 'Days from the due date';

  @override
  String get reminderRuleOffsetsHelp =>
      'Up to 10, separated by commas. Use minus for days before the due date, like -3, 0, 7, 15.';

  @override
  String get reminderRuleOffsetsInvalid => 'Enter 1 to 10 whole days from -30 to 365, separated by commas.';

  @override
  String get reminderRuleTemplate => 'SMS template ID';

  @override
  String get reminderRuleTemplateHelp =>
      'The DLT-registered template ID from your SMS provider. The message can use customer, amount, invoice, dueDate and business.';

  @override
  String get reminderRuleTemplateInvalid => 'Use only letters, digits, dot, underscore and hyphen.';

  @override
  String get reminderRuleMinAmount => 'Minimum amount owed';

  @override
  String get reminderRuleMinAmountHelp => 'No reminder goes when less is owed. Leave blank for any amount.';

  @override
  String get reminderRuleActive => 'Send reminders for this rule';

  @override
  String get reminderRuleSendsAs =>
      'Once you save, reminders for this rule go out in your name while you may send reminders.';

  @override
  String get reminderRuleSaved => 'Rule saved';

  @override
  String get deliveriesTitle => 'Reminder messages';

  @override
  String get deliveriesHelp => 'What was sent, what is waiting and what was skipped';

  @override
  String get deliveriesEmpty => 'No reminder messages.';

  @override
  String get deliveryStatusPlanned => 'Planned';

  @override
  String get deliveryStatusHeld => 'Waiting';

  @override
  String get deliveryStatusSending => 'Sending';

  @override
  String get deliveryStatusRetrying => 'Trying again';

  @override
  String get deliveryStatusSent => 'Sent';

  @override
  String get deliveryStatusDead => 'Not delivered';

  @override
  String get deliveryStatusSkipped => 'Skipped';

  @override
  String get deliveryReasonQuietHours => 'Waiting for quiet hours to end';

  @override
  String get deliveryReasonDailyLimit => 'This customer already got an SMS today';

  @override
  String get deliveryReasonRuleOff => 'The rule is off';

  @override
  String get deliveryReasonNoPermission => 'Whoever last saved the rule can no longer send reminders';

  @override
  String get deliveryReasonInvoiceClosed => 'The invoice is no longer open';

  @override
  String get deliveryReasonPaid => 'Already paid';

  @override
  String get deliveryReasonBelowMinimum => 'Owes less than the rule\'s minimum';

  @override
  String get deliveryReasonNoConsent => 'The customer hasn\'t agreed to SMS reminders';

  @override
  String get deliveryReasonNoPhone => 'The customer has no phone number';

  @override
  String get deliveryReasonInvalidPhone => 'The phone number isn\'t a valid Indian mobile number';

  @override
  String get deliveryAttemptRetryable => 'Failed, will try again';

  @override
  String get deliveryAttemptFailed => 'Failed';

  @override
  String get deliveryPlannedFor => 'For';

  @override
  String get deliverySentAt => 'Sent';

  @override
  String get deliveryNextTry => 'Next try';

  @override
  String get deliveryProviderStatus => 'Provider status';

  @override
  String get deliveryError => 'Error';

  @override
  String deliveryAttempts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attempts',
      one: '1 attempt',
      zero: 'No attempts yet',
    );
    return '$_temp0';
  }

  @override
  String get consentTitle => 'SMS reminders';

  @override
  String get consentNone => 'Not asked yet: no reminders are sent';

  @override
  String get consentOptedIn => 'Agreed to SMS reminders';

  @override
  String get consentOptedOut => 'Said no: no reminders are sent';

  @override
  String get consentSourceVerbal => 'Told us';

  @override
  String get consentSourceWritten => 'In writing';

  @override
  String get consentSourceApp => 'In the app';

  @override
  String get consentNoPhone => 'This customer has no phone number, so no SMS can go to them.';

  @override
  String get consentOptIn => 'Customer agreed';

  @override
  String get consentOptOut => 'Stop reminders';

  @override
  String get consentOptInTitle => 'Customer agreed to SMS reminders';

  @override
  String get consentHow => 'How did they agree?';

  @override
  String get consentOptOutTitle => 'Stop SMS reminders?';

  @override
  String get consentOptOutBody => 'No more reminders will go to this customer, including ones already planned.';

  @override
  String get syncCmdOrderCreate => 'New order draft';

  @override
  String get syncCmdOrderUpdate => 'Change to an order draft';

  @override
  String get syncCmdDispatchCreate => 'New dispatch draft';

  @override
  String get syncCmdDispatchConfirm => 'Confirm a dispatch';

  @override
  String get syncCmdStockInward => 'Stock inward';

  @override
  String get syncCmdReturnRecord => 'Record a return';

  @override
  String get syncCmdReturnInspect => 'Inspect a return';

  @override
  String get syncCmdVoice => 'Voice command';

  @override
  String get syncDependencyFailed => 'An earlier change to the same record was not accepted.';

  @override
  String get syncOnline => 'Online';

  @override
  String get syncOffline => 'Offline';

  @override
  String get syncNotDownloaded => 'Nothing is saved on this phone yet. It downloads when you\'re online.';

  @override
  String get syncDownloaded => 'Saved on this phone';

  @override
  String syncLastSynced(String time) {
    return 'Last synced $time';
  }

  @override
  String get syncNow => 'Sync now';

  @override
  String get syncDownloadAgain => 'Download again';

  @override
  String get syncDownloadAgainBody =>
      'The copy saved on this phone is replaced with a fresh one. Actions waiting to be sent are kept.';

  @override
  String get syncHelp =>
      'Orders, dispatches, returns, products, customers and godowns are saved on this phone, so you can see them and keep working offline. Stock balances, invoices and payments need a connection.';

  @override
  String get syncQueue => 'Waiting to be sent';

  @override
  String get syncQueueEmpty => 'Nothing is waiting. Everything done on this phone has reached the server.';

  @override
  String get syncStatusPending => 'Waiting to sync';

  @override
  String get syncStatusHeld => 'Waiting on an earlier change';

  @override
  String get syncStatusRejected => 'Not accepted';

  @override
  String get syncStatusConflict => 'Needs a look';

  @override
  String get syncCorrect => 'Correct and send again';

  @override
  String get syncCorrectHelp => 'Opens it filled in, so you can change what is wrong.';

  @override
  String get syncRetry => 'Send again';

  @override
  String get syncRetryHelp => 'Sends it again over the record as it is on the server now.';

  @override
  String get syncDiscard => 'Give it up';

  @override
  String get syncDiscardHelp => 'Removes it from this phone. Nothing of it reaches the server.';

  @override
  String get syncBannerOffline => 'Offline: showing what is saved on this phone.';

  @override
  String syncBannerPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count actions wait to be sent.',
      one: '1 action waits to be sent.',
    );
    return '$_temp0';
  }

  @override
  String syncBannerFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count actions were not accepted.',
      one: '1 action was not accepted.',
    );
    return '$_temp0';
  }

  @override
  String get syncPendingChip => 'Waiting to sync';

  @override
  String get syncPendingBanner => 'Saved on this phone, not yet on the server. It isn\'t done until it syncs.';

  @override
  String get syncFailedBanner => 'The server did not accept a change made offline. Open sync to deal with it.';

  @override
  String get syncQueuedOffline => 'Saved on this phone. It will be sent when you\'re back online.';

  @override
  String get syncNotOnPhone => 'This isn\'t saved on this phone. Connect to the internet to see it.';

  @override
  String get syncOpen => 'Open sync';

  @override
  String get payDashSubtitle => 'Track and manage all your payments';

  @override
  String payDashPeriodDays(int days) {
    return 'Last $days days';
  }

  @override
  String get payDashReceived => 'Total Received';

  @override
  String get payDashOutstanding => 'Outstanding';

  @override
  String get payDashOverdue => 'Overdue';

  @override
  String payDashOverdueInvoices(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count invoices', one: '1 invoice');
    return '$_temp0';
  }

  @override
  String get payDashUnapplied => 'Unapplied money';

  @override
  String get payDashViewDetails => 'View details';

  @override
  String payDashTrend(String change, int days) {
    return '$change vs previous $days days';
  }

  @override
  String get payDashPartial => 'Older payments not counted';

  @override
  String get payDashUnavailable => 'Couldn\'t load. Tap to retry.';

  @override
  String get payDashActionRecord => 'Record payment';

  @override
  String get payDashActionClaim => 'Payment claim';

  @override
  String get payDashActionCheque => 'Add cheque';

  @override
  String get payDashActionBank => 'Bank transfer';

  @override
  String get payDashRecent => 'Recent payments';

  @override
  String get payDashReminderTitle => 'Payment reminder';

  @override
  String payDashReminderBody(String amount, String customer) {
    return '$amount is overdue for $customer';
  }

  @override
  String get payDashView => 'View';

  @override
  String get payDashToday => 'Today';

  @override
  String get payDashYesterday => 'Yesterday';

  @override
  String get payListTitle => 'All payments';

  @override
  String get payListSubtitle => 'Every cash receipt, cheque and bank credit';

  @override
  String payListSettlementChip(String state) {
    return 'Settlement: $state';
  }

  @override
  String get payFactClaim => 'Claim';

  @override
  String get payFactMoney => 'Money';

  @override
  String get payFactSettlement => 'Settlement';

  @override
  String get payFactApplied => 'Invoices';

  @override
  String get payDetailsTitle => 'Details';

  @override
  String get payStatusReceived => 'Received';

  @override
  String get dashQuickActions => 'Quick actions';

  @override
  String get dashPartial => 'Older records not counted';

  @override
  String dashVsPrevious(int days) {
    return 'compared to previous $days days';
  }

  @override
  String get salesDashSubtitle => 'Manage your orders, dispatches and returns';

  @override
  String get salesDashTotalOrders => 'Total orders';

  @override
  String get salesDashDispatched => 'Dispatched';

  @override
  String get salesDashTotalSales => 'Total sales';

  @override
  String get salesDashNewOrder => 'New order';

  @override
  String get salesDashDispatchOrder => 'Dispatch order';

  @override
  String get salesDashProcessReturn => 'Process return';

  @override
  String get salesDashSalesReport => 'Sales report';

  @override
  String salesDashOrderNumber(String number) {
    return 'Order $number';
  }

  @override
  String get salesDashGrowth => 'Sales growth';

  @override
  String get salesDashViewInsights => 'View insights';

  @override
  String get homeGreetingMorning => 'Good morning';

  @override
  String get homeGreetingAfternoon => 'Good afternoon';

  @override
  String get homeGreetingEvening => 'Good evening';

  @override
  String get homeOverviewTitle => 'Here\'s your business overview';

  @override
  String get homeOrdersToConfirm => 'Orders to confirm';

  @override
  String get homeInvoicesDue => 'Invoices due';

  @override
  String get homeDispatchesPending => 'Dispatches pending';

  @override
  String get homeReturnsToInspect => 'Returns to inspect';

  @override
  String get homeQuickCreateInvoice => 'Create invoice';

  @override
  String get homeQuickReceivePayment => 'Receive payment';

  @override
  String get homeQuickDispatch => 'Dispatch';

  @override
  String get homeInventoryTitle => 'Inventory & godowns';

  @override
  String get homeInStock => 'In stock';

  @override
  String get homeOutOfStock => 'Out of stock';

  @override
  String get homeCustomerPayments => 'Customer payment status';

  @override
  String get homeWithinDue => 'Within due date';

  @override
  String get homeTotalReceivables => 'Total Receivables';

  @override
  String homeReceivedInPeriod(int days) {
    return 'Received in last $days days';
  }

  @override
  String get navMore => 'More';

  @override
  String get moreSubtitle => 'Access all features and settings';

  @override
  String get moreGrowTitle => 'Grow your business';

  @override
  String get moreGrowBody => 'Manage your wholesale business with DispatchPay';

  @override
  String get moreExplore => 'Explore features';

  @override
  String get moreGroupBusiness => 'Business management';

  @override
  String get moreGroupReports => 'Reports & insights';

  @override
  String get moreGroupSettings => 'Settings & others';

  @override
  String get moreHelp => 'Help & support';

  @override
  String get moreAbout => 'About';

  @override
  String get moreAboutBody => 'Orders, dispatch, invoices and payments for wholesale businesses.';

  @override
  String get moreNeedHelp => 'Need help?';

  @override
  String get moreNeedHelpBody => 'Our support team is here to help you';

  @override
  String get moreContactUs => 'Contact us';

  @override
  String get hintGodowns => 'Manage warehouses';

  @override
  String get hintProducts => 'Manage products';

  @override
  String get hintCustomers => 'View & manage customers';

  @override
  String get hintWorkers => 'Manage your team';

  @override
  String get hintStock => 'Stock levels and movements';

  @override
  String get hintImports => 'Bring in data from files';

  @override
  String get hintOwnershipTransfer => 'Hand the business to a new owner';

  @override
  String get hintInvoices => 'Bills and what is owed';

  @override
  String get hintInvoiceIssuance => 'Make a new invoice';

  @override
  String get hintCreditNotes => 'Credits, discounts and TDS';

  @override
  String get hintReports => 'Business reports';

  @override
  String get hintExports => 'Download reports';

  @override
  String get hintReminders => 'Remind customers to pay';

  @override
  String get hintAudit => 'Track all activities';

  @override
  String get hintSettings => 'App preferences';

  @override
  String get hintOfflineSync => 'Work without internet';

  @override
  String get hintHelp => 'Get help';

  @override
  String get hintAbout => 'App info';

  @override
  String get hintSignOut => 'Sign out';

  @override
  String get drawerAllFeatures => 'All features';

  @override
  String drawerAbout(String app) {
    return 'About $app';
  }

  @override
  String get homePricePending => 'Prices pending';

  @override
  String get homeOverdueInvoices => 'Overdue invoices';

  @override
  String get cashListSubtitle => 'Cash received from customers';

  @override
  String get chequeListSubtitle => 'Cheques received and whether they cleared';

  @override
  String get bankListSubtitle => 'Credits from your bank statements';

  @override
  String get claimsListSubtitle => 'What customers say they paid';

  @override
  String get allocationsListSubtitle => 'Money applied to invoices';

  @override
  String get moneyCardCashUnapplied => 'Cash not applied';

  @override
  String get moneyCardChequeUnapplied => 'Cheques not applied';

  @override
  String get moneyCardBankUnapplied => 'Bank money not applied';

  @override
  String get moneyCardUnassigned => 'Credits without a customer';

  @override
  String get moneyCardOpenClaims => 'Open claims';

  @override
  String moneyCountRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count records', one: '1 record');
    return '$_temp0';
  }

  @override
  String moneyCountClaims(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count claims', one: '1 claim');
    return '$_temp0';
  }

  @override
  String moneyCountCredits(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count credits', one: '1 credit');
    return '$_temp0';
  }

  @override
  String get ordersListSubtitle => 'Orders from your customers';

  @override
  String get dispatchesListSubtitle => 'Goods sent out to customers';

  @override
  String get returnsListSubtitle => 'Goods customers sent back';

  @override
  String get invoicesListSubtitle => 'What customers owe, invoice by invoice';

  @override
  String get creditsListSubtitle => 'Credit notes and adjustments to invoices';

  @override
  String get statementCardBilled => 'Billed';

  @override
  String get statementCardCredited => 'Paid and credited';

  @override
  String get chequeDetailsTitle => 'Cheque details';

  @override
  String get invoiceAmountsTitle => 'Amounts';

  @override
  String get customersCardOwing => 'Customers owing';

  @override
  String get customersListSubtitle => 'Everyone you sell to';

  @override
  String get productsListSubtitle => 'What you sell, with prices and units';

  @override
  String get godownsListSubtitle => 'Where your stock is kept';

  @override
  String get stockListSubtitle => 'Stock on hand in each godown';

  @override
  String get customerDetailsTitle => 'Contact details';

  @override
  String get workersListSubtitle => 'The people who work in your business';

  @override
  String get workersCardTotal => 'Workers';

  @override
  String get workersCardInvites => 'Invites waiting';

  @override
  String get remindersCardActive => 'Rules on';

  @override
  String get importsListSubtitle => 'Bring customers, products and stock in from a file';

  @override
  String get importsCardOnPhone => 'Started on this phone';

  @override
  String get importFileTitle => 'File';

  @override
  String get reportsListSubtitle => 'Owed, aging and unmatched money';

  @override
  String get exportsCardOnPhone => 'Started on this phone';

  @override
  String get exportsNewTitle => 'New export';

  @override
  String get auditListSubtitle => 'Who changed what, and when';

  @override
  String get auditCardTotal => 'Changes found';

  @override
  String get businessCardTotal => 'Businesses';

  @override
  String get businessCardOwned => 'You own';

  @override
  String get syncCardWaiting => 'Waiting to send';

  @override
  String get syncCardFailed => 'Need a look';

  @override
  String get voiceCardOnPhone => 'Sent from this phone';

  @override
  String get voiceSayTitle => 'Say or type';

  @override
  String get voiceIntentQueryOutstanding => 'Amount owed';

  @override
  String get voiceIntentQueryStock => 'Stock in hand';

  @override
  String get voiceIntentQueryOrder => 'Order status';

  @override
  String get voiceAnswerNone => 'Nothing to show.';

  @override
  String get voiceAnswerYes => 'Yes';

  @override
  String get voiceAnswerNo => 'No';

  @override
  String get errorUpdateRequired => 'This version of the app is no longer supported. Update to continue.';

  @override
  String get updateRequiredTitle => 'Update required';

  @override
  String get updateRequiredBody => 'This version of the app is no longer supported. Update it to keep working.';

  @override
  String get updateRequiredSafe => 'Changes waiting to sync stay on this phone and sync after the update.';

  @override
  String get updateNow => 'Update now';

  @override
  String get updateAvailableTitle => 'Update available';

  @override
  String get updateAvailableBody => 'A newer version of the app is ready.';

  @override
  String get updateLater => 'Later';
}
