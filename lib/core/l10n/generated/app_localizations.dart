import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en'), Locale('hi')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'DispatchPay'**
  String get appTitle;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// No description provided for @commonEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get commonEmpty;

  /// Short error reference (correlation id) the user can quote to support.
  ///
  /// In en, this message translates to:
  /// **'Reference: {id}'**
  String commonReference(String id);

  /// Small badge on menu items and buttons whose feature is not available yet.
  ///
  /// In en, this message translates to:
  /// **'Future update'**
  String get futureUpdateBadge;

  /// No description provided for @futureUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'Future update'**
  String get futureUpdateTitle;

  /// No description provided for @futureUpdateMessage.
  ///
  /// In en, this message translates to:
  /// **'This is a future update. {feature} will be available in an upcoming version of DispatchPay.'**
  String futureUpdateMessage(String feature);

  /// No description provided for @futureUpdateInline.
  ///
  /// In en, this message translates to:
  /// **'{feature} is a future update.'**
  String futureUpdateInline(String feature);

  /// Shown during development for features whose backend exists but whose screen is not built yet.
  ///
  /// In en, this message translates to:
  /// **'This screen is being built and arrives in a later milestone of this release.'**
  String get pendingScreenMessage;

  /// No description provided for @navSectionOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get navSectionOverview;

  /// No description provided for @navSectionMasterData.
  ///
  /// In en, this message translates to:
  /// **'Master data'**
  String get navSectionMasterData;

  /// No description provided for @navSectionInventory.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get navSectionInventory;

  /// No description provided for @navSectionSales.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get navSectionSales;

  /// No description provided for @navSectionReceivables.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get navSectionReceivables;

  /// No description provided for @navSectionPayments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get navSectionPayments;

  /// No description provided for @navSectionTeam.
  ///
  /// In en, this message translates to:
  /// **'Team'**
  String get navSectionTeam;

  /// No description provided for @navSectionInsights.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get navSectionInsights;

  /// No description provided for @navSectionAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get navSectionAccount;

  /// No description provided for @featureHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get featureHome;

  /// No description provided for @featureGodowns.
  ///
  /// In en, this message translates to:
  /// **'Godowns'**
  String get featureGodowns;

  /// No description provided for @featureProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get featureProducts;

  /// No description provided for @featureCustomers.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get featureCustomers;

  /// No description provided for @featureImports.
  ///
  /// In en, this message translates to:
  /// **'Imports'**
  String get featureImports;

  /// No description provided for @featureStock.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get featureStock;

  /// No description provided for @featureOrders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get featureOrders;

  /// No description provided for @featureDispatches.
  ///
  /// In en, this message translates to:
  /// **'Dispatches'**
  String get featureDispatches;

  /// No description provided for @featureReturns.
  ///
  /// In en, this message translates to:
  /// **'Returns'**
  String get featureReturns;

  /// No description provided for @featureInvoices.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get featureInvoices;

  /// No description provided for @featureCreditNotes.
  ///
  /// In en, this message translates to:
  /// **'Credit notes and adjustments'**
  String get featureCreditNotes;

  /// No description provided for @featureWorkers.
  ///
  /// In en, this message translates to:
  /// **'Workers'**
  String get featureWorkers;

  /// No description provided for @featureAudit.
  ///
  /// In en, this message translates to:
  /// **'Activity history'**
  String get featureAudit;

  /// No description provided for @featureSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get featureSettings;

  /// No description provided for @featureOwnershipTransfer.
  ///
  /// In en, this message translates to:
  /// **'Ownership transfer'**
  String get featureOwnershipTransfer;

  /// No description provided for @featurePaymentClaims.
  ///
  /// In en, this message translates to:
  /// **'Payment claims'**
  String get featurePaymentClaims;

  /// No description provided for @featureCashReceipts.
  ///
  /// In en, this message translates to:
  /// **'Cash receipts'**
  String get featureCashReceipts;

  /// No description provided for @featureCheques.
  ///
  /// In en, this message translates to:
  /// **'Cheques'**
  String get featureCheques;

  /// No description provided for @featurePayments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get featurePayments;

  /// No description provided for @featureAllocations.
  ///
  /// In en, this message translates to:
  /// **'Payment allocation'**
  String get featureAllocations;

  /// No description provided for @featureInvoiceIssuance.
  ///
  /// In en, this message translates to:
  /// **'Create invoices'**
  String get featureInvoiceIssuance;

  /// No description provided for @featureVoiceCommands.
  ///
  /// In en, this message translates to:
  /// **'Voice commands'**
  String get featureVoiceCommands;

  /// No description provided for @featureOfflineSync.
  ///
  /// In en, this message translates to:
  /// **'Offline sync'**
  String get featureOfflineSync;

  /// No description provided for @featureReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get featureReports;

  /// No description provided for @featureExports.
  ///
  /// In en, this message translates to:
  /// **'Exports'**
  String get featureExports;

  /// No description provided for @featureReminders.
  ///
  /// In en, this message translates to:
  /// **'Payment reminders'**
  String get featureReminders;

  /// No description provided for @featureNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get featureNotifications;

  /// No description provided for @homeWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to DispatchPay'**
  String get homeWelcome;

  /// No description provided for @homeVoiceTooltip.
  ///
  /// In en, this message translates to:
  /// **'Voice command'**
  String get homeVoiceTooltip;

  /// No description provided for @homeNoTabs.
  ///
  /// In en, this message translates to:
  /// **'Use the menu to open the screens you have access to.'**
  String get homeNoTabs;

  /// No description provided for @hubSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get hubSeeAll;

  /// No description provided for @hubHistoryPayments.
  ///
  /// In en, this message translates to:
  /// **'Payments received'**
  String get hubHistoryPayments;

  /// No description provided for @hubHistoryInvoices.
  ///
  /// In en, this message translates to:
  /// **'Recent invoices'**
  String get hubHistoryInvoices;

  /// No description provided for @hubHistoryOrders.
  ///
  /// In en, this message translates to:
  /// **'Recent orders'**
  String get hubHistoryOrders;

  /// No description provided for @hubHistoryActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent activity'**
  String get hubHistoryActivity;

  /// No description provided for @accountTooltip.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountTooltip;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'Phone language'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @settingsEnvironment.
  ///
  /// In en, this message translates to:
  /// **'Environment'**
  String get settingsEnvironment;

  /// No description provided for @settingsServer.
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get settingsServer;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageHindi.
  ///
  /// In en, this message translates to:
  /// **'हिन्दी'**
  String get languageHindi;

  /// No description provided for @signInTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signInTitle;

  /// No description provided for @signInSendCode.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get signInSendCode;

  /// No description provided for @signInCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the code'**
  String get signInCodeTitle;

  /// No description provided for @signInCodeSentTo.
  ///
  /// In en, this message translates to:
  /// **'We emailed a 6-digit code to {email}. Check your spam folder if it is not in your inbox.'**
  String signInCodeSentTo(String email);

  /// No description provided for @signInCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'6-digit code'**
  String get signInCodeLabel;

  /// No description provided for @signInVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify and sign in'**
  String get signInVerify;

  /// No description provided for @signInResendIn.
  ///
  /// In en, this message translates to:
  /// **'Resend code in {time}'**
  String signInResendIn(String time);

  /// No description provided for @signInResend.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get signInResend;

  /// No description provided for @signInCodeResent.
  ///
  /// In en, this message translates to:
  /// **'A new code has been sent.'**
  String get signInCodeResent;

  /// No description provided for @signInAttemptsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Incorrect code. 1 attempt left.} other{Incorrect code. {count} attempts left.}}'**
  String signInAttemptsLeft(int count);

  /// No description provided for @signInAttemptsExhausted.
  ///
  /// In en, this message translates to:
  /// **'Too many incorrect codes. Request a new code.'**
  String get signInAttemptsExhausted;

  /// No description provided for @signInCodeExpired.
  ///
  /// In en, this message translates to:
  /// **'This code has expired. Request a new code.'**
  String get signInCodeExpired;

  /// No description provided for @signInBlockedFor.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Try again in {time}.'**
  String signInBlockedFor(String time);

  /// No description provided for @signInVerifying.
  ///
  /// In en, this message translates to:
  /// **'Signing you in…'**
  String get signInVerifying;

  /// No description provided for @signInLanguageTooltip.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get signInLanguageTooltip;

  /// No description provided for @errorInvalidOtp.
  ///
  /// In en, this message translates to:
  /// **'That code isn\'t correct, or it has expired.'**
  String get errorInvalidOtp;

  /// No description provided for @settingsAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settingsAccount;

  /// No description provided for @settingsSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get settingsSignOut;

  /// No description provided for @settingsSignOutAll.
  ///
  /// In en, this message translates to:
  /// **'Sign out of all devices'**
  String get settingsSignOutAll;

  /// No description provided for @signOutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get signOutConfirmTitle;

  /// No description provided for @signOutConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'You\'ll need your mobile number and a new code to sign in again.'**
  String get signOutConfirmMessage;

  /// No description provided for @signOutAllConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out of all devices?'**
  String get signOutAllConfirmTitle;

  /// No description provided for @signOutAllConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Every phone signed in to your account, including this one, will be signed out.'**
  String get signOutAllConfirmMessage;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the server. Check your internet connection and try again.'**
  String get errorNetwork;

  /// No description provided for @errorTimeout.
  ///
  /// In en, this message translates to:
  /// **'The server took too long to respond. Try again.'**
  String get errorTimeout;

  /// No description provided for @errorSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session has ended. Please sign in again.'**
  String get errorSessionExpired;

  /// No description provided for @errorAccessDenied.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to do this. Ask the business owner for access.'**
  String get errorAccessDenied;

  /// No description provided for @errorMembershipSuspended.
  ///
  /// In en, this message translates to:
  /// **'Your access to this business is suspended. Contact the business owner.'**
  String get errorMembershipSuspended;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'This record doesn\'t exist, or you can\'t access it.'**
  String get errorNotFound;

  /// No description provided for @errorValidation.
  ///
  /// In en, this message translates to:
  /// **'Some details are not valid. Check the highlighted fields.'**
  String get errorValidation;

  /// No description provided for @errorBusinessNotSelected.
  ///
  /// In en, this message translates to:
  /// **'Select a business first.'**
  String get errorBusinessNotSelected;

  /// No description provided for @errorConflict.
  ///
  /// In en, this message translates to:
  /// **'This conflicts with existing data.'**
  String get errorConflict;

  /// No description provided for @errorVersionConflict.
  ///
  /// In en, this message translates to:
  /// **'Someone else changed this record. Review the latest version and try again.'**
  String get errorVersionConflict;

  /// No description provided for @errorIdempotencyKeyReused.
  ///
  /// In en, this message translates to:
  /// **'This action was already submitted with different details. Review it and submit again.'**
  String get errorIdempotencyKeyReused;

  /// No description provided for @errorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Try again in {seconds} seconds.'**
  String errorRateLimited(int seconds);

  /// No description provided for @errorRateLimitedNoTime.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please wait a little and try again.'**
  String get errorRateLimitedNoTime;

  /// No description provided for @errorServer.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on the server. Try again later.'**
  String get errorServer;

  /// No description provided for @errorUnexpected.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get errorUnexpected;

  /// No description provided for @errorAlreadyMember.
  ///
  /// In en, this message translates to:
  /// **'This mobile number is already a member of the business.'**
  String get errorAlreadyMember;

  /// No description provided for @errorInvitationAlreadyUsed.
  ///
  /// In en, this message translates to:
  /// **'This invitation has already been used.'**
  String get errorInvitationAlreadyUsed;

  /// No description provided for @errorInvitationSuperseded.
  ///
  /// In en, this message translates to:
  /// **'A newer invitation was sent. Use the latest invitation.'**
  String get errorInvitationSuperseded;

  /// No description provided for @errorInvitationExpired.
  ///
  /// In en, this message translates to:
  /// **'This invitation has expired. Ask the owner to invite you again.'**
  String get errorInvitationExpired;

  /// No description provided for @errorFileNotUploaded.
  ///
  /// In en, this message translates to:
  /// **'The file hasn\'t been uploaded yet.'**
  String get errorFileNotUploaded;

  /// No description provided for @errorProductInactive.
  ///
  /// In en, this message translates to:
  /// **'This product is inactive.'**
  String get errorProductInactive;

  /// No description provided for @errorInsufficientStock.
  ///
  /// In en, this message translates to:
  /// **'Not enough stock in this godown.'**
  String get errorInsufficientStock;

  /// No description provided for @errorOpeningStockExists.
  ///
  /// In en, this message translates to:
  /// **'This product already has stock movements in this godown, so opening stock can\'t be added.'**
  String get errorOpeningStockExists;

  /// No description provided for @errorInvalidOrderState.
  ///
  /// In en, this message translates to:
  /// **'This order can\'t be changed in its current state.'**
  String get errorInvalidOrderState;

  /// No description provided for @errorQuantityExceedsRemaining.
  ///
  /// In en, this message translates to:
  /// **'The quantity is more than what remains.'**
  String get errorQuantityExceedsRemaining;

  /// No description provided for @errorCreditLimitExceeded.
  ///
  /// In en, this message translates to:
  /// **'This would exceed the customer\'s credit limit.'**
  String get errorCreditLimitExceeded;

  /// No description provided for @errorInvalidDispatchState.
  ///
  /// In en, this message translates to:
  /// **'This dispatch can\'t be changed in its current state.'**
  String get errorInvalidDispatchState;

  /// No description provided for @errorReversalWindowClosed.
  ///
  /// In en, this message translates to:
  /// **'The reversal period for this dispatch has ended. Record a return instead.'**
  String get errorReversalWindowClosed;

  /// No description provided for @errorInvalidReturnState.
  ///
  /// In en, this message translates to:
  /// **'This return has already been inspected.'**
  String get errorInvalidReturnState;

  /// No description provided for @errorInvalidApprovalState.
  ///
  /// In en, this message translates to:
  /// **'This has already been approved or rejected.'**
  String get errorInvalidApprovalState;

  /// No description provided for @errorOverAdjustment.
  ///
  /// In en, this message translates to:
  /// **'The amount is more than what is outstanding on the invoice.'**
  String get errorOverAdjustment;

  /// No description provided for @businessListTitle.
  ///
  /// In en, this message translates to:
  /// **'Your businesses'**
  String get businessListTitle;

  /// No description provided for @businessListEmpty.
  ///
  /// In en, this message translates to:
  /// **'You\'re not part of any business yet. Create your own, or join one with an invite from its owner.'**
  String get businessListEmpty;

  /// No description provided for @businessRoleOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get businessRoleOwner;

  /// No description provided for @businessRoleWorker.
  ///
  /// In en, this message translates to:
  /// **'Worker'**
  String get businessRoleWorker;

  /// No description provided for @businessSuspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended. Ask the owner to give you access again.'**
  String get businessSuspended;

  /// No description provided for @businessCreate.
  ///
  /// In en, this message translates to:
  /// **'Create a business'**
  String get businessCreate;

  /// No description provided for @businessJoin.
  ///
  /// In en, this message translates to:
  /// **'Join with an invite'**
  String get businessJoin;

  /// No description provided for @businessSwitch.
  ///
  /// In en, this message translates to:
  /// **'Switch business'**
  String get businessSwitch;

  /// No description provided for @businessNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Business name'**
  String get businessNameLabel;

  /// No description provided for @businessNameHelp.
  ///
  /// In en, this message translates to:
  /// **'You\'ll be the owner. You can invite workers later.'**
  String get businessNameHelp;

  /// No description provided for @businessNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the business name.'**
  String get businessNameRequired;

  /// No description provided for @businessCreateAction.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get businessCreateAction;

  /// No description provided for @businessLost.
  ///
  /// In en, this message translates to:
  /// **'You no longer have access to that business.'**
  String get businessLost;

  /// No description provided for @businessAwaitingAccess.
  ///
  /// In en, this message translates to:
  /// **'You\'ve joined {business}. The owner hasn\'t given you access to anything yet. Ask them to set your permissions.'**
  String businessAwaitingAccess(String business);

  /// No description provided for @joinTitle.
  ///
  /// In en, this message translates to:
  /// **'Join a business'**
  String get joinTitle;

  /// No description provided for @joinHelp.
  ///
  /// In en, this message translates to:
  /// **'Paste the invite link or code the business owner sent you.'**
  String get joinHelp;

  /// No description provided for @joinFromLinkHelp.
  ///
  /// In en, this message translates to:
  /// **'You opened an invite link. Join this business?'**
  String get joinFromLinkHelp;

  /// No description provided for @joinLinkLabel.
  ///
  /// In en, this message translates to:
  /// **'Invite link or code'**
  String get joinLinkLabel;

  /// No description provided for @joinPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get joinPaste;

  /// No description provided for @joinAction.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get joinAction;

  /// No description provided for @joinRequired.
  ///
  /// In en, this message translates to:
  /// **'Paste the invite link or code.'**
  String get joinRequired;

  /// No description provided for @joinNotFound.
  ///
  /// In en, this message translates to:
  /// **'This invite wasn\'t found, or it was sent to a different email. Make sure you signed in with the email the owner invited.'**
  String get joinNotFound;

  /// No description provided for @joinSuccess.
  ///
  /// In en, this message translates to:
  /// **'You joined {business}.'**
  String joinSuccess(String business);

  /// No description provided for @settingsBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get settingsBusiness;

  /// No description provided for @signInEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in or sign up'**
  String get signInEmailTitle;

  /// No description provided for @signInEmailHelp.
  ///
  /// In en, this message translates to:
  /// **'Enter your email. We\'ll send you a 6-digit code. New to DispatchPay? This creates your account.'**
  String get signInEmailHelp;

  /// No description provided for @signInEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get signInEmailLabel;

  /// No description provided for @signInEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get signInEmailInvalid;

  /// No description provided for @signInChangeEmail.
  ///
  /// In en, this message translates to:
  /// **'Change email'**
  String get signInChangeEmail;

  /// No description provided for @profileMobileTitle.
  ///
  /// In en, this message translates to:
  /// **'Add your mobile number'**
  String get profileMobileTitle;

  /// No description provided for @profileMobileHelp.
  ///
  /// In en, this message translates to:
  /// **'Businesses you work with use it to reach you. It is needed before you can use a business.'**
  String get profileMobileHelp;

  /// No description provided for @profileMobileLabel.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get profileMobileLabel;

  /// No description provided for @profileMobileInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid 10-digit Indian mobile number.'**
  String get profileMobileInvalid;

  /// No description provided for @profileMobileSave.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get profileMobileSave;

  /// No description provided for @profileMobileSaved.
  ///
  /// In en, this message translates to:
  /// **'Mobile number saved.'**
  String get profileMobileSaved;

  /// No description provided for @errorProfileIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Add your mobile number first.'**
  String get errorProfileIncomplete;

  /// No description provided for @settingsEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get settingsEmail;

  /// No description provided for @settingsMobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get settingsMobile;

  /// No description provided for @settingsChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get settingsChange;

  /// No description provided for @mdClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get mdClearSearch;

  /// No description provided for @mdRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get mdRequired;

  /// No description provided for @mdEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get mdEdit;

  /// No description provided for @mdAliases.
  ///
  /// In en, this message translates to:
  /// **'Other names'**
  String get mdAliases;

  /// No description provided for @mdAliasesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No other names yet.'**
  String get mdAliasesEmpty;

  /// No description provided for @mdAliasAdd.
  ///
  /// In en, this message translates to:
  /// **'Add name'**
  String get mdAliasAdd;

  /// No description provided for @mdAliasLabel.
  ///
  /// In en, this message translates to:
  /// **'Other name'**
  String get mdAliasLabel;

  /// No description provided for @mdAliasHelp.
  ///
  /// In en, this message translates to:
  /// **'A name people also use for it, so searches and voice orders find it.'**
  String get mdAliasHelp;

  /// No description provided for @mdAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount in rupees, like 1250.50'**
  String get mdAmountInvalid;

  /// No description provided for @mdMatched.
  ///
  /// In en, this message translates to:
  /// **'Matched: {aliases}'**
  String mdMatched(String aliases);

  /// No description provided for @godownAdd.
  ///
  /// In en, this message translates to:
  /// **'Add godown'**
  String get godownAdd;

  /// No description provided for @godownNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Godown name'**
  String get godownNameLabel;

  /// No description provided for @godownRename.
  ///
  /// In en, this message translates to:
  /// **'Rename godown'**
  String get godownRename;

  /// No description provided for @godownsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No godowns yet.'**
  String get godownsEmpty;

  /// No description provided for @productsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name, SKU or other name'**
  String get productsSearchHint;

  /// No description provided for @productsShowInactive.
  ///
  /// In en, this message translates to:
  /// **'Show inactive'**
  String get productsShowInactive;

  /// No description provided for @productsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No products found.'**
  String get productsEmpty;

  /// No description provided for @productAdd.
  ///
  /// In en, this message translates to:
  /// **'Add product'**
  String get productAdd;

  /// No description provided for @productEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit product'**
  String get productEdit;

  /// No description provided for @productSku.
  ///
  /// In en, this message translates to:
  /// **'SKU'**
  String get productSku;

  /// No description provided for @productSkuInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use letters, digits and . _ / - (up to 64), starting with a letter or digit.'**
  String get productSkuInvalid;

  /// No description provided for @productName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get productName;

  /// No description provided for @productBaseUnit.
  ///
  /// In en, this message translates to:
  /// **'Base unit'**
  String get productBaseUnit;

  /// No description provided for @productBaseUnitHelp.
  ///
  /// In en, this message translates to:
  /// **'Stock is counted in this unit. It cannot be changed later.'**
  String get productBaseUnitHelp;

  /// No description provided for @productBaseUnitFixed.
  ///
  /// In en, this message translates to:
  /// **'The base unit cannot be changed.'**
  String get productBaseUnitFixed;

  /// No description provided for @productBrand.
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get productBrand;

  /// No description provided for @productPackSize.
  ///
  /// In en, this message translates to:
  /// **'Pack size'**
  String get productPackSize;

  /// No description provided for @productPackSizeHelp.
  ///
  /// In en, this message translates to:
  /// **'For example 500 g or 1 L'**
  String get productPackSizeHelp;

  /// No description provided for @productPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get productPrice;

  /// No description provided for @productPricePer.
  ///
  /// In en, this message translates to:
  /// **'Price per {unit}'**
  String productPricePer(String unit);

  /// No description provided for @productPerUnit.
  ///
  /// In en, this message translates to:
  /// **'per {unit}'**
  String productPerUnit(String unit);

  /// No description provided for @productStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get productStatusActive;

  /// No description provided for @productStatusInactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get productStatusInactive;

  /// No description provided for @productUnits.
  ///
  /// In en, this message translates to:
  /// **'Other units'**
  String get productUnits;

  /// No description provided for @productConversionLine.
  ///
  /// In en, this message translates to:
  /// **'1 {unit} = {quantity}'**
  String productConversionLine(String unit, String quantity);

  /// No description provided for @productDeactivate.
  ///
  /// In en, this message translates to:
  /// **'Deactivate'**
  String get productDeactivate;

  /// No description provided for @productActivate.
  ///
  /// In en, this message translates to:
  /// **'Activate again'**
  String get productActivate;

  /// No description provided for @productDeactivateConfirm.
  ///
  /// In en, this message translates to:
  /// **'Deactivate {name}? It will no longer appear when picking products for new orders. Its history stays.'**
  String productDeactivateConfirm(String name);

  /// No description provided for @productBuyingPrice.
  ///
  /// In en, this message translates to:
  /// **'Buying price'**
  String get productBuyingPrice;

  /// No description provided for @productBuyingPricePer.
  ///
  /// In en, this message translates to:
  /// **'Buying price per {unit}'**
  String productBuyingPricePer(String unit);

  /// No description provided for @productBuyingPriceHelp.
  ///
  /// In en, this message translates to:
  /// **'What it costs you. Only people you allow can see it.'**
  String get productBuyingPriceHelp;

  /// No description provided for @productCostAbovePrice.
  ///
  /// In en, this message translates to:
  /// **'The buying price is above the selling price.'**
  String get productCostAbovePrice;

  /// No description provided for @productBatchTracked.
  ///
  /// In en, this message translates to:
  /// **'Track batches and expiry'**
  String get productBatchTracked;

  /// No description provided for @productBatchTrackedHelp.
  ///
  /// In en, this message translates to:
  /// **'For goods that expire. Can only be changed while there is no stock.'**
  String get productBatchTrackedHelp;

  /// No description provided for @productBatchTrackedHasStock.
  ///
  /// In en, this message translates to:
  /// **'This product has stock, so batch tracking cannot be changed now.'**
  String get productBatchTrackedHasStock;

  /// No description provided for @batchesTitle.
  ///
  /// In en, this message translates to:
  /// **'Batches'**
  String get batchesTitle;

  /// No description provided for @batchesOpenHelp.
  ///
  /// In en, this message translates to:
  /// **'Batch numbers and expiry dates'**
  String get batchesOpenHelp;

  /// No description provided for @batchesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No batches yet. They are added when you receive stock.'**
  String get batchesEmpty;

  /// No description provided for @batchNumber.
  ///
  /// In en, this message translates to:
  /// **'Batch number'**
  String get batchNumber;

  /// No description provided for @batchExpiryDate.
  ///
  /// In en, this message translates to:
  /// **'Expiry date'**
  String get batchExpiryDate;

  /// No description provided for @batchManufactureDate.
  ///
  /// In en, this message translates to:
  /// **'Manufacture date'**
  String get batchManufactureDate;

  /// No description provided for @batchNoDate.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get batchNoDate;

  /// No description provided for @batchClearDate.
  ///
  /// In en, this message translates to:
  /// **'Clear date'**
  String get batchClearDate;

  /// No description provided for @batchExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get batchExpired;

  /// No description provided for @batchExpiresOn.
  ///
  /// In en, this message translates to:
  /// **'Expires {date}'**
  String batchExpiresOn(String date);

  /// No description provided for @batchMadeOn.
  ///
  /// In en, this message translates to:
  /// **'Made {date}'**
  String batchMadeOn(String date);

  /// No description provided for @batchCostPer.
  ///
  /// In en, this message translates to:
  /// **'Buying price {amount} per {unit}'**
  String batchCostPer(String amount, String unit);

  /// No description provided for @batchEdit.
  ///
  /// In en, this message translates to:
  /// **'Correct batch'**
  String get batchEdit;

  /// No description provided for @batchEditHelp.
  ///
  /// In en, this message translates to:
  /// **'Stock already in this batch stays where it is.'**
  String get batchEditHelp;

  /// No description provided for @batchNumberTaken.
  ///
  /// In en, this message translates to:
  /// **'This product already has a batch with this number.'**
  String get batchNumberTaken;

  /// No description provided for @batchMadeAfterExpiry.
  ///
  /// In en, this message translates to:
  /// **'The manufacture date is after the expiry date.'**
  String get batchMadeAfterExpiry;

  /// No description provided for @productPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a product'**
  String get productPickerTitle;

  /// No description provided for @conversionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Other units'**
  String get conversionsTitle;

  /// No description provided for @conversionsHelp.
  ///
  /// In en, this message translates to:
  /// **'How many {unit} are in one of each other unit. For example 1 BOX = 12 {unit}.'**
  String conversionsHelp(String unit);

  /// No description provided for @conversionsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Counted only in {unit}.'**
  String conversionsEmpty(String unit);

  /// No description provided for @conversionUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get conversionUnit;

  /// No description provided for @conversionFactor.
  ///
  /// In en, this message translates to:
  /// **'Equals'**
  String get conversionFactor;

  /// No description provided for @conversionAdd.
  ///
  /// In en, this message translates to:
  /// **'Add unit'**
  String get conversionAdd;

  /// No description provided for @conversionRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove unit'**
  String get conversionRemove;

  /// No description provided for @conversionFactorInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a number above 0 with up to 6 decimals.'**
  String get conversionFactorInvalid;

  /// No description provided for @conversionDuplicate.
  ///
  /// In en, this message translates to:
  /// **'This unit is already listed.'**
  String get conversionDuplicate;

  /// No description provided for @customersSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name, username, phone or other name'**
  String get customersSearchHint;

  /// No description provided for @customersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No customers found.'**
  String get customersEmpty;

  /// No description provided for @customerAdd.
  ///
  /// In en, this message translates to:
  /// **'Add customer'**
  String get customerAdd;

  /// No description provided for @customerEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit customer'**
  String get customerEdit;

  /// No description provided for @customerUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get customerUsername;

  /// No description provided for @customerUsernameHelp.
  ///
  /// In en, this message translates to:
  /// **'A short unique name, like sharma-stores'**
  String get customerUsernameHelp;

  /// No description provided for @customerUsernameInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use 3–40 letters, digits and . _ -, starting with a letter or digit.'**
  String get customerUsernameInvalid;

  /// No description provided for @customerName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get customerName;

  /// No description provided for @customerContactPerson.
  ///
  /// In en, this message translates to:
  /// **'Contact person'**
  String get customerContactPerson;

  /// No description provided for @customerPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get customerPhone;

  /// No description provided for @customerPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a phone number of 6–20 digits.'**
  String get customerPhoneInvalid;

  /// No description provided for @customerAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get customerAddress;

  /// No description provided for @customerCredit.
  ///
  /// In en, this message translates to:
  /// **'Credit'**
  String get customerCredit;

  /// No description provided for @customerCreditLimit.
  ///
  /// In en, this message translates to:
  /// **'Credit limit'**
  String get customerCreditLimit;

  /// No description provided for @customerCreditLimitHelp.
  ///
  /// In en, this message translates to:
  /// **'Leave empty for no limit.'**
  String get customerCreditLimitHelp;

  /// No description provided for @customerNoCreditLimit.
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get customerNoCreditLimit;

  /// No description provided for @customerPaymentTerms.
  ///
  /// In en, this message translates to:
  /// **'Payment terms (days)'**
  String get customerPaymentTerms;

  /// No description provided for @customerPaymentTermsHelp.
  ///
  /// In en, this message translates to:
  /// **'Days after the invoice date that payment is due.'**
  String get customerPaymentTermsHelp;

  /// No description provided for @customerPaymentTermsInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter 0 to 365 days.'**
  String get customerPaymentTermsInvalid;

  /// No description provided for @customerTermsDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day} other{{days} days}}'**
  String customerTermsDays(int days);

  /// No description provided for @customerOpeningBalance.
  ///
  /// In en, this message translates to:
  /// **'Opening balance'**
  String get customerOpeningBalance;

  /// No description provided for @customerOpeningAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount owed'**
  String get customerOpeningAmount;

  /// No description provided for @customerOpeningAsOf.
  ///
  /// In en, this message translates to:
  /// **'As of'**
  String get customerOpeningAsOf;

  /// No description provided for @customerOpeningHelp.
  ///
  /// In en, this message translates to:
  /// **'What the customer already owed before you started using DispatchPay.'**
  String get customerOpeningHelp;

  /// No description provided for @customerOpeningAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get customerOpeningAdd;

  /// No description provided for @importsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No imports yet. Add many products, customers, opening stock or invoices at once from a CSV file.'**
  String get importsEmpty;

  /// No description provided for @importsRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent imports on this phone'**
  String get importsRecent;

  /// No description provided for @importNew.
  ///
  /// In en, this message translates to:
  /// **'New import'**
  String get importNew;

  /// No description provided for @importTitle.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get importTitle;

  /// No description provided for @importRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get importRefresh;

  /// No description provided for @importTypeProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get importTypeProducts;

  /// No description provided for @importTypeCustomers.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get importTypeCustomers;

  /// No description provided for @importTypeOpeningStock.
  ///
  /// In en, this message translates to:
  /// **'Opening stock'**
  String get importTypeOpeningStock;

  /// No description provided for @importTypeInvoices.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get importTypeInvoices;

  /// No description provided for @importTypeProductsHelp.
  ///
  /// In en, this message translates to:
  /// **'New products with price, other names and units'**
  String get importTypeProductsHelp;

  /// No description provided for @importTypeCustomersHelp.
  ///
  /// In en, this message translates to:
  /// **'New customers with credit and opening balance'**
  String get importTypeCustomersHelp;

  /// No description provided for @importTypeOpeningStockHelp.
  ///
  /// In en, this message translates to:
  /// **'Stock already in each godown when you start'**
  String get importTypeOpeningStockHelp;

  /// No description provided for @importTypeInvoicesHelp.
  ///
  /// In en, this message translates to:
  /// **'Invoices from your accounting software'**
  String get importTypeInvoicesHelp;

  /// No description provided for @importTypeNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to import these.'**
  String get importTypeNotAllowed;

  /// No description provided for @importChooseType.
  ///
  /// In en, this message translates to:
  /// **'What are you importing?'**
  String get importChooseType;

  /// No description provided for @importColumns.
  ///
  /// In en, this message translates to:
  /// **'Columns'**
  String get importColumns;

  /// No description provided for @importBatchTrackedHelp.
  ///
  /// In en, this message translates to:
  /// **'batchTracked: yes for goods with an expiry date, otherwise no or empty.'**
  String get importBatchTrackedHelp;

  /// No description provided for @importBatchHelp.
  ///
  /// In en, this message translates to:
  /// **'Only batch-tracked products need the batch columns; leave them empty for others. Use one row per batch and dates like 2027-06-30.'**
  String get importBatchHelp;

  /// No description provided for @importColumnsHelp.
  ///
  /// In en, this message translates to:
  /// **'The first row must name the columns, in any order. Starred columns are required. Amounts are in paise; separate lists with |.'**
  String get importColumnsHelp;

  /// No description provided for @importExample.
  ///
  /// In en, this message translates to:
  /// **'Example'**
  String get importExample;

  /// No description provided for @importCopyTemplate.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get importCopyTemplate;

  /// No description provided for @importTemplateCopied.
  ///
  /// In en, this message translates to:
  /// **'Header and example copied'**
  String get importTemplateCopied;

  /// No description provided for @importChooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose CSV file'**
  String get importChooseFile;

  /// No description provided for @importChangeFile.
  ///
  /// In en, this message translates to:
  /// **'Choose another file'**
  String get importChangeFile;

  /// No description provided for @importFileNotCsv.
  ///
  /// In en, this message translates to:
  /// **'Choose a .csv file.'**
  String get importFileNotCsv;

  /// No description provided for @importFileEmpty.
  ///
  /// In en, this message translates to:
  /// **'This file is empty.'**
  String get importFileEmpty;

  /// No description provided for @importFileTooLarge.
  ///
  /// In en, this message translates to:
  /// **'This file is over 2 MB. Split it into smaller files.'**
  String get importFileTooLarge;

  /// No description provided for @importBytes.
  ///
  /// In en, this message translates to:
  /// **'{count} bytes'**
  String importBytes(int count);

  /// No description provided for @importKilobytes.
  ///
  /// In en, this message translates to:
  /// **'{size} KB'**
  String importKilobytes(String size);

  /// No description provided for @importStepCreating.
  ///
  /// In en, this message translates to:
  /// **'Starting the import…'**
  String get importStepCreating;

  /// No description provided for @importStepUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading the file…'**
  String get importStepUploading;

  /// No description provided for @importStepValidating.
  ///
  /// In en, this message translates to:
  /// **'Asking for the file to be checked…'**
  String get importStepValidating;

  /// No description provided for @importUploadAndCheck.
  ///
  /// In en, this message translates to:
  /// **'Upload and check'**
  String get importUploadAndCheck;

  /// No description provided for @importTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get importTryAgain;

  /// No description provided for @importNothingSavedYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing is saved until you review the checked rows and import them.'**
  String get importNothingSavedYet;

  /// No description provided for @importStatusAwaitingUpload.
  ///
  /// In en, this message translates to:
  /// **'Waiting for file'**
  String get importStatusAwaitingUpload;

  /// No description provided for @importStatusValidating.
  ///
  /// In en, this message translates to:
  /// **'Checking'**
  String get importStatusValidating;

  /// No description provided for @importStatusValidated.
  ///
  /// In en, this message translates to:
  /// **'Ready to import'**
  String get importStatusValidated;

  /// No description provided for @importStatusInvalid.
  ///
  /// In en, this message translates to:
  /// **'Has errors'**
  String get importStatusInvalid;

  /// No description provided for @importStatusCommitting.
  ///
  /// In en, this message translates to:
  /// **'Importing'**
  String get importStatusCommitting;

  /// No description provided for @importStatusCommitted.
  ///
  /// In en, this message translates to:
  /// **'Imported'**
  String get importStatusCommitted;

  /// No description provided for @importStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get importStatusFailed;

  /// No description provided for @importStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get importStatusUnknown;

  /// No description provided for @importChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking every row of your file…'**
  String get importChecking;

  /// No description provided for @importSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving the records…'**
  String get importSaving;

  /// No description provided for @importCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get the latest status. Pull down to try again.'**
  String get importCheckFailed;

  /// No description provided for @importTotalRows.
  ///
  /// In en, this message translates to:
  /// **'Rows'**
  String get importTotalRows;

  /// No description provided for @importErrorRows.
  ///
  /// In en, this message translates to:
  /// **'Rows with errors'**
  String get importErrorRows;

  /// No description provided for @importRows.
  ///
  /// In en, this message translates to:
  /// **'Rows'**
  String get importRows;

  /// No description provided for @importOnlyErrors.
  ///
  /// In en, this message translates to:
  /// **'Only errors'**
  String get importOnlyErrors;

  /// No description provided for @importLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get importLoadMore;

  /// No description provided for @importRowNumber.
  ///
  /// In en, this message translates to:
  /// **'Row {number}'**
  String importRowNumber(int number);

  /// No description provided for @importRowErrorIn.
  ///
  /// In en, this message translates to:
  /// **'{column}: {message}'**
  String importRowErrorIn(String column, String message);

  /// No description provided for @importNotUploaded.
  ///
  /// In en, this message translates to:
  /// **'The file never arrived, and its upload link has expired. Start a new import.'**
  String get importNotUploaded;

  /// No description provided for @importReady.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row is ready. Nothing is saved until you import it.} other{All {count} rows are ready. Nothing is saved until you import them.}}'**
  String importReady(int count);

  /// No description provided for @importCommitRows.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Import 1 row} other{Import {count} rows}}'**
  String importCommitRows(int count);

  /// No description provided for @importCommitTitle.
  ///
  /// In en, this message translates to:
  /// **'Import these rows?'**
  String get importCommitTitle;

  /// No description provided for @importCommitConfirm.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row} other{{count} rows}} will be added to {type}, all together or not at all.'**
  String importCommitConfirm(int count, String type);

  /// No description provided for @importCommit.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get importCommit;

  /// No description provided for @importDone.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row imported.} other{{count} rows imported.}}'**
  String importDone(int count);

  /// No description provided for @importFixAndRetry.
  ///
  /// In en, this message translates to:
  /// **'Nothing was saved. Fix the file and start a new import.'**
  String get importFixAndRetry;

  /// No description provided for @importDownloadErrors.
  ///
  /// In en, this message translates to:
  /// **'Download rows with errors'**
  String get importDownloadErrors;

  /// No description provided for @importCannotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the download link.'**
  String get importCannotOpenLink;

  /// No description provided for @importStartAgain.
  ///
  /// In en, this message translates to:
  /// **'Start a new import'**
  String get importStartAgain;

  /// No description provided for @importFailFileMissing.
  ///
  /// In en, this message translates to:
  /// **'The uploaded file could not be found.'**
  String get importFailFileMissing;

  /// No description provided for @importFailFileTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The file is over 2 MB.'**
  String get importFailFileTooLarge;

  /// No description provided for @importFailNotCsv.
  ///
  /// In en, this message translates to:
  /// **'The file is not a CSV file.'**
  String get importFailNotCsv;

  /// No description provided for @importFailEncoding.
  ///
  /// In en, this message translates to:
  /// **'Save the file as UTF-8 CSV and try again.'**
  String get importFailEncoding;

  /// No description provided for @importFailHeader.
  ///
  /// In en, this message translates to:
  /// **'The first row has a missing, unknown or repeated column name.'**
  String get importFailHeader;

  /// No description provided for @importFailNoRows.
  ///
  /// In en, this message translates to:
  /// **'The file has no rows after the header.'**
  String get importFailNoRows;

  /// No description provided for @importFailTooManyRows.
  ///
  /// In en, this message translates to:
  /// **'The file has more than 5,000 rows.'**
  String get importFailTooManyRows;

  /// No description provided for @importFailRowErrors.
  ///
  /// In en, this message translates to:
  /// **'Some rows have errors.'**
  String get importFailRowErrors;

  /// No description provided for @importFailCommitConflict.
  ///
  /// In en, this message translates to:
  /// **'Some rows no longer fit current data (for example, a SKU was added meanwhile).'**
  String get importFailCommitConflict;

  /// No description provided for @importFailAccessRevoked.
  ///
  /// In en, this message translates to:
  /// **'Your access changed before the import finished.'**
  String get importFailAccessRevoked;

  /// No description provided for @importFailProcessing.
  ///
  /// In en, this message translates to:
  /// **'The import could not be processed. Try again later.'**
  String get importFailProcessing;

  /// No description provided for @importFailUnknown.
  ///
  /// In en, this message translates to:
  /// **'The import stopped.'**
  String get importFailUnknown;

  /// No description provided for @importRowRequired.
  ///
  /// In en, this message translates to:
  /// **'required'**
  String get importRowRequired;

  /// No description provided for @importRowTooLong.
  ///
  /// In en, this message translates to:
  /// **'too long'**
  String get importRowTooLong;

  /// No description provided for @importRowInvalidFormat.
  ///
  /// In en, this message translates to:
  /// **'not in the right format'**
  String get importRowInvalidFormat;

  /// No description provided for @importRowInvalidNumber.
  ///
  /// In en, this message translates to:
  /// **'not a valid number'**
  String get importRowInvalidNumber;

  /// No description provided for @importRowOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'out of range'**
  String get importRowOutOfRange;

  /// No description provided for @importRowInvalidUnit.
  ///
  /// In en, this message translates to:
  /// **'unknown unit'**
  String get importRowInvalidUnit;

  /// No description provided for @importRowInvalidConversion.
  ///
  /// In en, this message translates to:
  /// **'invalid unit conversion'**
  String get importRowInvalidConversion;

  /// No description provided for @importRowDuplicateAlias.
  ///
  /// In en, this message translates to:
  /// **'other name already used'**
  String get importRowDuplicateAlias;

  /// No description provided for @importRowDuplicateInFile.
  ///
  /// In en, this message translates to:
  /// **'repeated in this file'**
  String get importRowDuplicateInFile;

  /// No description provided for @importRowAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'already exists'**
  String get importRowAlreadyExists;

  /// No description provided for @importRowPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'you don\'t have permission for this'**
  String get importRowPermissionRequired;

  /// No description provided for @importRowUnknownProduct.
  ///
  /// In en, this message translates to:
  /// **'no product with this SKU'**
  String get importRowUnknownProduct;

  /// No description provided for @importRowProductInactive.
  ///
  /// In en, this message translates to:
  /// **'product is inactive'**
  String get importRowProductInactive;

  /// No description provided for @importRowUnknownGodown.
  ///
  /// In en, this message translates to:
  /// **'no godown with this name'**
  String get importRowUnknownGodown;

  /// No description provided for @importRowGodownNotInScope.
  ///
  /// In en, this message translates to:
  /// **'godown not in your access'**
  String get importRowGodownNotInScope;

  /// No description provided for @importRowUnitNotConvertible.
  ///
  /// In en, this message translates to:
  /// **'unit has no conversion for this product'**
  String get importRowUnitNotConvertible;

  /// No description provided for @importRowInvalidBatch.
  ///
  /// In en, this message translates to:
  /// **'batch number or dates are missing or wrong'**
  String get importRowInvalidBatch;

  /// No description provided for @importRowStockExists.
  ///
  /// In en, this message translates to:
  /// **'stock already recorded here'**
  String get importRowStockExists;

  /// No description provided for @importRowColumnCount.
  ///
  /// In en, this message translates to:
  /// **'wrong number of columns'**
  String get importRowColumnCount;

  /// No description provided for @importRowCoveredByOpeningBalance.
  ///
  /// In en, this message translates to:
  /// **'dated on or before the customer\'s opening balance'**
  String get importRowCoveredByOpeningBalance;

  /// No description provided for @workersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No workers yet. Invite someone by email to work in this business.'**
  String get workersEmpty;

  /// No description provided for @workerInvite.
  ///
  /// In en, this message translates to:
  /// **'Invite worker'**
  String get workerInvite;

  /// No description provided for @workerInviteEmail.
  ///
  /// In en, this message translates to:
  /// **'Their email'**
  String get workerInviteEmail;

  /// No description provided for @workerInviteHelp.
  ///
  /// In en, this message translates to:
  /// **'They get an email with a link. They join after signing in with this email.'**
  String get workerInviteHelp;

  /// No description provided for @workerInviteSentTitle.
  ///
  /// In en, this message translates to:
  /// **'Invitation sent'**
  String get workerInviteSentTitle;

  /// No description provided for @workerJoined.
  ///
  /// In en, this message translates to:
  /// **'Joined {date}'**
  String workerJoined(String date);

  /// No description provided for @workerJoinedLabel.
  ///
  /// In en, this message translates to:
  /// **'Joined'**
  String get workerJoinedLabel;

  /// No description provided for @workerStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get workerStatusActive;

  /// No description provided for @workerStatusSuspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get workerStatusSuspended;

  /// No description provided for @workerSuspendedNote.
  ///
  /// In en, this message translates to:
  /// **'Suspended: they can\'t open this business. Reactivate to let them back in.'**
  String get workerSuspendedNote;

  /// No description provided for @workerPermissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get workerPermissions;

  /// No description provided for @workerNoPermissions.
  ///
  /// In en, this message translates to:
  /// **'No permissions yet: they can only see the home screen.'**
  String get workerNoPermissions;

  /// No description provided for @workerGodowns.
  ///
  /// In en, this message translates to:
  /// **'Godowns'**
  String get workerGodowns;

  /// No description provided for @workerAllGodowns.
  ///
  /// In en, this message translates to:
  /// **'All godowns'**
  String get workerAllGodowns;

  /// No description provided for @workerNoGodowns.
  ///
  /// In en, this message translates to:
  /// **'No godowns: they can\'t work on stock, orders or dispatches.'**
  String get workerNoGodowns;

  /// No description provided for @workerGodownCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 godown} other{{count} godowns}}'**
  String workerGodownCount(int count);

  /// No description provided for @workerGodownsIntro.
  ///
  /// In en, this message translates to:
  /// **'{email} works only in the godowns ticked here, whatever their permissions.'**
  String workerGodownsIntro(String email);

  /// No description provided for @workerSuspend.
  ///
  /// In en, this message translates to:
  /// **'Suspend'**
  String get workerSuspend;

  /// No description provided for @workerSuspendTitle.
  ///
  /// In en, this message translates to:
  /// **'Suspend this worker?'**
  String get workerSuspendTitle;

  /// No description provided for @workerSuspendConfirm.
  ///
  /// In en, this message translates to:
  /// **'{email} loses access to this business right away, even on a phone already open. Their other businesses are not affected.'**
  String workerSuspendConfirm(String email);

  /// No description provided for @workerReactivate.
  ///
  /// In en, this message translates to:
  /// **'Reactivate'**
  String get workerReactivate;

  /// No description provided for @workerReactivateIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose what {email} may do when they come back. Only the permissions ticked here are given back.'**
  String workerReactivateIntro(String email);

  /// No description provided for @workerPermissionsIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose what {email} may do in this business. They work only in their godowns.'**
  String workerPermissionsIntro(String email);

  /// No description provided for @workerPermissionNeeds.
  ///
  /// In en, this message translates to:
  /// **'Also gives: {permission}'**
  String workerPermissionNeeds(String permission);

  /// No description provided for @workerPermissionsSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all permissions'**
  String get workerPermissionsSelectAll;

  /// No description provided for @workerPermissionsSelectSection.
  ///
  /// In en, this message translates to:
  /// **'Select all: {section}'**
  String workerPermissionsSelectSection(String section);

  /// No description provided for @workerPermissionsChosen.
  ///
  /// In en, this message translates to:
  /// **'{chosen} of {total} chosen'**
  String workerPermissionsChosen(int chosen, int total);

  /// No description provided for @workerReviewChanges.
  ///
  /// In en, this message translates to:
  /// **'Review changes'**
  String get workerReviewChanges;

  /// No description provided for @workerReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review changes'**
  String get workerReviewTitle;

  /// No description provided for @workerReviewIntro.
  ///
  /// In en, this message translates to:
  /// **'Changes for {email}:'**
  String workerReviewIntro(String email);

  /// No description provided for @workerReviewAdded.
  ///
  /// In en, this message translates to:
  /// **'Given'**
  String get workerReviewAdded;

  /// No description provided for @workerReviewRemoved.
  ///
  /// In en, this message translates to:
  /// **'Taken away'**
  String get workerReviewRemoved;

  /// No description provided for @workerReviewBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get workerReviewBack;

  /// No description provided for @workerReactivateReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Reactivate with these permissions?'**
  String get workerReactivateReviewTitle;

  /// No description provided for @workerReactivateReview.
  ///
  /// In en, this message translates to:
  /// **'{email} comes back with {count, plural, =0{no permissions} =1{1 permission} other{{count} permissions}}:'**
  String workerReactivateReview(String email, int count);

  /// No description provided for @permGroupMasterData.
  ///
  /// In en, this message translates to:
  /// **'Products, customers and godowns'**
  String get permGroupMasterData;

  /// No description provided for @permGroupStock.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get permGroupStock;

  /// No description provided for @permGroupOrders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get permGroupOrders;

  /// No description provided for @permGroupDispatch.
  ///
  /// In en, this message translates to:
  /// **'Dispatch and returns'**
  String get permGroupDispatch;

  /// No description provided for @permGroupReceivables.
  ///
  /// In en, this message translates to:
  /// **'Invoices and receivables'**
  String get permGroupReceivables;

  /// No description provided for @permGroupPayments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get permGroupPayments;

  /// No description provided for @permGroupOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get permGroupOther;

  /// No description provided for @permProductRead.
  ///
  /// In en, this message translates to:
  /// **'See products'**
  String get permProductRead;

  /// No description provided for @permProductManage.
  ///
  /// In en, this message translates to:
  /// **'Add and edit products'**
  String get permProductManage;

  /// No description provided for @permProductCostRead.
  ///
  /// In en, this message translates to:
  /// **'See and set buying prices'**
  String get permProductCostRead;

  /// No description provided for @permCustomerRead.
  ///
  /// In en, this message translates to:
  /// **'See customers'**
  String get permCustomerRead;

  /// No description provided for @permCustomerManage.
  ///
  /// In en, this message translates to:
  /// **'Add and edit customers'**
  String get permCustomerManage;

  /// No description provided for @permCustomerReceivablesRead.
  ///
  /// In en, this message translates to:
  /// **'See customer credit and dues'**
  String get permCustomerReceivablesRead;

  /// No description provided for @permGodownManage.
  ///
  /// In en, this message translates to:
  /// **'Add and rename godowns'**
  String get permGodownManage;

  /// No description provided for @permImportManage.
  ///
  /// In en, this message translates to:
  /// **'Import from CSV files'**
  String get permImportManage;

  /// No description provided for @permStockRead.
  ///
  /// In en, this message translates to:
  /// **'See stock'**
  String get permStockRead;

  /// No description provided for @permStockInward.
  ///
  /// In en, this message translates to:
  /// **'Record stock received'**
  String get permStockInward;

  /// No description provided for @permStockAdjust.
  ///
  /// In en, this message translates to:
  /// **'Adjust stock'**
  String get permStockAdjust;

  /// No description provided for @permOrderRead.
  ///
  /// In en, this message translates to:
  /// **'See orders'**
  String get permOrderRead;

  /// No description provided for @permOrderCreate.
  ///
  /// In en, this message translates to:
  /// **'Create orders'**
  String get permOrderCreate;

  /// No description provided for @permOrderEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit orders'**
  String get permOrderEdit;

  /// No description provided for @permOrderConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm orders'**
  String get permOrderConfirm;

  /// No description provided for @permOrderCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel orders'**
  String get permOrderCancel;

  /// No description provided for @permDispatchRead.
  ///
  /// In en, this message translates to:
  /// **'See dispatches'**
  String get permDispatchRead;

  /// No description provided for @permDispatchCreate.
  ///
  /// In en, this message translates to:
  /// **'Create dispatches'**
  String get permDispatchCreate;

  /// No description provided for @permDispatchEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit dispatches'**
  String get permDispatchEdit;

  /// No description provided for @permDispatchConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm dispatches'**
  String get permDispatchConfirm;

  /// No description provided for @permDispatchCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel dispatches'**
  String get permDispatchCancel;

  /// No description provided for @permDispatchReverse.
  ///
  /// In en, this message translates to:
  /// **'Reverse dispatches'**
  String get permDispatchReverse;

  /// No description provided for @permReturnRecord.
  ///
  /// In en, this message translates to:
  /// **'Record returns'**
  String get permReturnRecord;

  /// No description provided for @permInvoiceRead.
  ///
  /// In en, this message translates to:
  /// **'See invoices'**
  String get permInvoiceRead;

  /// No description provided for @permInvoiceManage.
  ///
  /// In en, this message translates to:
  /// **'Manage invoices and credit notes'**
  String get permInvoiceManage;

  /// No description provided for @permReceivableAdjust.
  ///
  /// In en, this message translates to:
  /// **'Adjust customer dues'**
  String get permReceivableAdjust;

  /// No description provided for @permPaymentRead.
  ///
  /// In en, this message translates to:
  /// **'See payments'**
  String get permPaymentRead;

  /// No description provided for @permPaymentClaimSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit payment claims'**
  String get permPaymentClaimSubmit;

  /// No description provided for @permCashReceiptRecord.
  ///
  /// In en, this message translates to:
  /// **'Record cash received'**
  String get permCashReceiptRecord;

  /// No description provided for @permCashReceiptReverse.
  ///
  /// In en, this message translates to:
  /// **'Reverse cash receipts'**
  String get permCashReceiptReverse;

  /// No description provided for @permChequeManage.
  ///
  /// In en, this message translates to:
  /// **'Manage cheques'**
  String get permChequeManage;

  /// No description provided for @permStatementImport.
  ///
  /// In en, this message translates to:
  /// **'Import bank statements'**
  String get permStatementImport;

  /// No description provided for @permAllocationManage.
  ///
  /// In en, this message translates to:
  /// **'Match payments to invoices'**
  String get permAllocationManage;

  /// No description provided for @permAuditRead.
  ///
  /// In en, this message translates to:
  /// **'See change history'**
  String get permAuditRead;

  /// No description provided for @permReportRead.
  ///
  /// In en, this message translates to:
  /// **'See reports'**
  String get permReportRead;

  /// No description provided for @permExportCreate.
  ///
  /// In en, this message translates to:
  /// **'Export data'**
  String get permExportCreate;

  /// No description provided for @permReminderManage.
  ///
  /// In en, this message translates to:
  /// **'Send reminders'**
  String get permReminderManage;

  /// No description provided for @permVoiceCommandUse.
  ///
  /// In en, this message translates to:
  /// **'Use voice commands'**
  String get permVoiceCommandUse;

  /// No description provided for @commonDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// No description provided for @workerInviteShareTitle.
  ///
  /// In en, this message translates to:
  /// **'Share invitation'**
  String get workerInviteShareTitle;

  /// No description provided for @workerInviteEmailed.
  ///
  /// In en, this message translates to:
  /// **'We emailed the invite link to {email}. You can also send it yourself.'**
  String workerInviteEmailed(String email);

  /// No description provided for @workerInviteWaiting.
  ///
  /// In en, this message translates to:
  /// **'{email} has not joined yet.'**
  String workerInviteWaiting(String email);

  /// No description provided for @workerInviteExpires.
  ///
  /// In en, this message translates to:
  /// **'Link works until {date}'**
  String workerInviteExpires(String date);

  /// No description provided for @workerInviteLink.
  ///
  /// In en, this message translates to:
  /// **'Invite link'**
  String get workerInviteLink;

  /// No description provided for @workerInviteSendBy.
  ///
  /// In en, this message translates to:
  /// **'Send the link by'**
  String get workerInviteSendBy;

  /// No description provided for @workerShareWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get workerShareWhatsApp;

  /// No description provided for @workerShareSms.
  ///
  /// In en, this message translates to:
  /// **'SMS'**
  String get workerShareSms;

  /// No description provided for @workerShareEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get workerShareEmail;

  /// No description provided for @workerShareCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get workerShareCopy;

  /// No description provided for @workerShareMore.
  ///
  /// In en, this message translates to:
  /// **'More apps'**
  String get workerShareMore;

  /// No description provided for @workerInviteLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Invite link copied'**
  String get workerInviteLinkCopied;

  /// No description provided for @workerInviteNoApp.
  ///
  /// In en, this message translates to:
  /// **'No app on this phone can open that. Try More apps or Copy link.'**
  String get workerInviteNoApp;

  /// No description provided for @workerInviteOnlyThem.
  ///
  /// In en, this message translates to:
  /// **'Only {email} can use this link. They install DispatchPay, sign in with this email, then open the link or paste it in Join a business.'**
  String workerInviteOnlyThem(String email);

  /// No description provided for @workerInviteNoAccessYet.
  ///
  /// In en, this message translates to:
  /// **'Once they join, they can do nothing until you give them permissions.'**
  String get workerInviteNoAccessYet;

  /// No description provided for @workerInviteSubject.
  ///
  /// In en, this message translates to:
  /// **'Join {business} on DispatchPay'**
  String workerInviteSubject(String business);

  /// No description provided for @workerInviteMessage.
  ///
  /// In en, this message translates to:
  /// **'You\'re invited to work with {business} on DispatchPay.\n\n1. Install the DispatchPay app.\n2. Sign in with {email}.\n3. Open this link, or paste it in Join a business:\n{link}\n\nThe link works until {date}.'**
  String workerInviteMessage(String business, String email, String link, String date);

  /// No description provided for @workerInvitesTitle.
  ///
  /// In en, this message translates to:
  /// **'Invitations waiting'**
  String get workerInvitesTitle;

  /// No description provided for @workerInvitesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No invitations waiting.'**
  String get workerInvitesEmpty;

  /// No description provided for @workerInvitesHelp.
  ///
  /// In en, this message translates to:
  /// **'Invitations sent from this phone that nobody has used yet. Tap one to send its link again.'**
  String get workerInvitesHelp;

  /// No description provided for @workerInvitesWaiting.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 invitation waiting} other{{count} invitations waiting}}'**
  String workerInvitesWaiting(int count);

  /// No description provided for @workerInvitesWaitingHelp.
  ///
  /// In en, this message translates to:
  /// **'Tap to share the link again'**
  String get workerInvitesWaitingHelp;

  /// No description provided for @stockChange.
  ///
  /// In en, this message translates to:
  /// **'Change stock'**
  String get stockChange;

  /// No description provided for @stockNoRead.
  ///
  /// In en, this message translates to:
  /// **'You can record stock changes here, but you don\'t have permission to see stock levels.'**
  String get stockNoRead;

  /// No description provided for @stockEmpty.
  ///
  /// In en, this message translates to:
  /// **'No stock yet. Receive stock or add opening stock to start.'**
  String get stockEmpty;

  /// No description provided for @stockGodown.
  ///
  /// In en, this message translates to:
  /// **'Godown'**
  String get stockGodown;

  /// No description provided for @stockAllGodowns.
  ///
  /// In en, this message translates to:
  /// **'All godowns'**
  String get stockAllGodowns;

  /// No description provided for @stockAnyProduct.
  ///
  /// In en, this message translates to:
  /// **'Any product'**
  String get stockAnyProduct;

  /// No description provided for @stockHideEmpty.
  ///
  /// In en, this message translates to:
  /// **'Hide zero stock'**
  String get stockHideEmpty;

  /// No description provided for @stockHistory.
  ///
  /// In en, this message translates to:
  /// **'Stock history'**
  String get stockHistory;

  /// No description provided for @stockHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No stock movements yet.'**
  String get stockHistoryEmpty;

  /// No description provided for @stockAllTypes.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get stockAllTypes;

  /// No description provided for @stockTypeOpening.
  ///
  /// In en, this message translates to:
  /// **'Opening stock'**
  String get stockTypeOpening;

  /// No description provided for @stockTypeInward.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get stockTypeInward;

  /// No description provided for @stockTypeAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Adjusted'**
  String get stockTypeAdjustment;

  /// No description provided for @stockTypeDispatch.
  ///
  /// In en, this message translates to:
  /// **'Dispatched'**
  String get stockTypeDispatch;

  /// No description provided for @stockTypeDispatchReversal.
  ///
  /// In en, this message translates to:
  /// **'Dispatch reversed'**
  String get stockTypeDispatchReversal;

  /// No description provided for @stockTypeReturn.
  ///
  /// In en, this message translates to:
  /// **'Returned'**
  String get stockTypeReturn;

  /// No description provided for @stockReasonDamage.
  ///
  /// In en, this message translates to:
  /// **'Damaged'**
  String get stockReasonDamage;

  /// No description provided for @stockReasonLoss.
  ///
  /// In en, this message translates to:
  /// **'Lost'**
  String get stockReasonLoss;

  /// No description provided for @stockReasonTheft.
  ///
  /// In en, this message translates to:
  /// **'Stolen'**
  String get stockReasonTheft;

  /// No description provided for @stockReasonExpiry.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get stockReasonExpiry;

  /// No description provided for @stockReasonCountCorrection.
  ///
  /// In en, this message translates to:
  /// **'Count correction'**
  String get stockReasonCountCorrection;

  /// No description provided for @stockReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get stockReasonOther;

  /// No description provided for @stockReferenceShown.
  ///
  /// In en, this message translates to:
  /// **'Ref. {reference}'**
  String stockReferenceShown(String reference);

  /// No description provided for @stockEntered.
  ///
  /// In en, this message translates to:
  /// **'entered as {quantity}'**
  String stockEntered(String quantity);

  /// No description provided for @stockBalanceAfter.
  ///
  /// In en, this message translates to:
  /// **'Balance {quantity}'**
  String stockBalanceAfter(String quantity);

  /// No description provided for @stockInwardTitle.
  ///
  /// In en, this message translates to:
  /// **'Receive stock'**
  String get stockInwardTitle;

  /// No description provided for @stockInwardHelp.
  ///
  /// In en, this message translates to:
  /// **'Goods that arrived at a godown, for example from a supplier.'**
  String get stockInwardHelp;

  /// No description provided for @stockOpeningTitle.
  ///
  /// In en, this message translates to:
  /// **'Opening stock'**
  String get stockOpeningTitle;

  /// No description provided for @stockOpeningHelp.
  ///
  /// In en, this message translates to:
  /// **'What a godown already had when you started using DispatchPay.'**
  String get stockOpeningHelp;

  /// No description provided for @stockOpeningLongHelp.
  ///
  /// In en, this message translates to:
  /// **'What a godown already had when you started using DispatchPay. Only for a product with no stock history in this godown yet; after that, use Receive stock or Adjust stock.'**
  String get stockOpeningLongHelp;

  /// No description provided for @stockAdjustTitle.
  ///
  /// In en, this message translates to:
  /// **'Adjust stock'**
  String get stockAdjustTitle;

  /// No description provided for @stockAdjustHelp.
  ///
  /// In en, this message translates to:
  /// **'Correct stock that was damaged, lost, expired or miscounted.'**
  String get stockAdjustHelp;

  /// No description provided for @stockAdjustLongHelp.
  ///
  /// In en, this message translates to:
  /// **'Correct stock that was damaged, lost, stolen, expired or miscounted. Stock can never go below zero.'**
  String get stockAdjustLongHelp;

  /// No description provided for @stockNoGodowns.
  ///
  /// In en, this message translates to:
  /// **'There is no godown to work in. Ask the owner to add one or give you access.'**
  String get stockNoGodowns;

  /// No description provided for @stockReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get stockReason;

  /// No description provided for @stockReference.
  ///
  /// In en, this message translates to:
  /// **'Bill or reference number'**
  String get stockReference;

  /// No description provided for @stockReferenceHelp.
  ///
  /// In en, this message translates to:
  /// **'Optional, e.g. the supplier\'s bill number'**
  String get stockReferenceHelp;

  /// No description provided for @stockProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get stockProducts;

  /// No description provided for @stockAddProduct.
  ///
  /// In en, this message translates to:
  /// **'Add product'**
  String get stockAddProduct;

  /// No description provided for @stockRemoveLine.
  ///
  /// In en, this message translates to:
  /// **'Remove from list'**
  String get stockRemoveLine;

  /// No description provided for @stockRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get stockRemove;

  /// No description provided for @stockAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get stockAdd;

  /// No description provided for @stockQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get stockQuantity;

  /// No description provided for @stockUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get stockUnit;

  /// No description provided for @stockNote.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get stockNote;

  /// No description provided for @stockNoteNeeded.
  ///
  /// In en, this message translates to:
  /// **'Note (needed for Other)'**
  String get stockNoteNeeded;

  /// No description provided for @stockReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get stockReview;

  /// No description provided for @stockPost.
  ///
  /// In en, this message translates to:
  /// **'Save stock'**
  String get stockPost;

  /// No description provided for @stockReviewGodown.
  ///
  /// In en, this message translates to:
  /// **'Godown: {godown}'**
  String stockReviewGodown(String godown);

  /// No description provided for @stockReviewReason.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String stockReviewReason(String reason);

  /// No description provided for @stockReviewFinal.
  ///
  /// In en, this message translates to:
  /// **'Once saved, this can\'t be edited. A mistake is corrected with an adjustment.'**
  String get stockReviewFinal;

  /// No description provided for @stockPostedTitle.
  ///
  /// In en, this message translates to:
  /// **'Stock saved'**
  String get stockPostedTitle;

  /// No description provided for @stockPostedNowHave.
  ///
  /// In en, this message translates to:
  /// **'This godown now has:'**
  String get stockPostedNowHave;

  /// No description provided for @stockGodownRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a godown.'**
  String get stockGodownRequired;

  /// No description provided for @stockReasonRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a reason.'**
  String get stockReasonRequired;

  /// No description provided for @stockNoteRequired.
  ///
  /// In en, this message translates to:
  /// **'Say what happened.'**
  String get stockNoteRequired;

  /// No description provided for @stockLinesRequired.
  ///
  /// In en, this message translates to:
  /// **'Add at least one product.'**
  String get stockLinesRequired;

  /// No description provided for @stockQuantityInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a quantity above zero, with at most 6 decimals.'**
  String get stockQuantityInvalid;

  /// No description provided for @stockBatchChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose a batch'**
  String get stockBatchChoose;

  /// No description provided for @stockBatchChooseRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose the batch.'**
  String get stockBatchChooseRequired;

  /// No description provided for @stockBatchRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the batch number.'**
  String get stockBatchRequired;

  /// No description provided for @stockBatchExpiryOffline.
  ///
  /// In en, this message translates to:
  /// **'You are offline: enter the expiry date printed on the pack.'**
  String get stockBatchExpiryOffline;

  /// No description provided for @stockProductUnknown.
  ///
  /// In en, this message translates to:
  /// **'Product not on this phone'**
  String get stockProductUnknown;

  /// No description provided for @stockBatchExpiryRequired.
  ///
  /// In en, this message translates to:
  /// **'A new batch needs an expiry date.'**
  String get stockBatchExpiryRequired;

  /// No description provided for @stockBatchExpiryIfNew.
  ///
  /// In en, this message translates to:
  /// **'Needed for a new batch'**
  String get stockBatchExpiryIfNew;

  /// No description provided for @stockBatchExisting.
  ///
  /// In en, this message translates to:
  /// **'Existing batch, expires {date}'**
  String stockBatchExisting(String date);

  /// No description provided for @stockBatchTwice.
  ///
  /// In en, this message translates to:
  /// **'This batch is already in the list.'**
  String get stockBatchTwice;

  /// No description provided for @stockBatchShown.
  ///
  /// In en, this message translates to:
  /// **'Batch {number}'**
  String stockBatchShown(String number);

  /// No description provided for @stockBatchCostHelp.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to use the product\'s buying price.'**
  String get stockBatchCostHelp;

  /// No description provided for @stockByBatch.
  ///
  /// In en, this message translates to:
  /// **'Stock by batch'**
  String get stockByBatch;

  /// No description provided for @stockByBatchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No batch stock here. Turn on batch tracking for a product, then receive stock.'**
  String get stockByBatchEmpty;

  /// No description provided for @stockProductAlreadyAdded.
  ///
  /// In en, this message translates to:
  /// **'This product is already in the list.'**
  String get stockProductAlreadyAdded;

  /// No description provided for @stockTooManyLines.
  ///
  /// In en, this message translates to:
  /// **'At most {count} products at a time.'**
  String stockTooManyLines(int count);

  /// No description provided for @stockReviewLine.
  ///
  /// In en, this message translates to:
  /// **'{quantity}  {product}'**
  String stockReviewLine(String quantity, String product);

  /// No description provided for @stockPostedLine.
  ///
  /// In en, this message translates to:
  /// **'{sku}: {quantity}'**
  String stockPostedLine(String sku, String quantity);

  /// No description provided for @customerPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a customer'**
  String get customerPickerTitle;

  /// No description provided for @ordersSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by order number'**
  String get ordersSearchHint;

  /// No description provided for @ordersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No orders here.'**
  String get ordersEmpty;

  /// No description provided for @ordersFilterOpen.
  ///
  /// In en, this message translates to:
  /// **'To deliver'**
  String get ordersFilterOpen;

  /// No description provided for @ordersFilterDrafts.
  ///
  /// In en, this message translates to:
  /// **'Drafts'**
  String get ordersFilterDrafts;

  /// No description provided for @orderStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get orderStatusDraft;

  /// No description provided for @orderStatusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get orderStatusConfirmed;

  /// No description provided for @orderStatusPartlyDispatched.
  ///
  /// In en, this message translates to:
  /// **'Partly dispatched'**
  String get orderStatusPartlyDispatched;

  /// No description provided for @orderStatusFulfilled.
  ///
  /// In en, this message translates to:
  /// **'Fulfilled'**
  String get orderStatusFulfilled;

  /// No description provided for @orderStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get orderStatusCancelled;

  /// No description provided for @dispatchStatusReversed.
  ///
  /// In en, this message translates to:
  /// **'Reversed'**
  String get dispatchStatusReversed;

  /// No description provided for @orderReasonCustomerRequest.
  ///
  /// In en, this message translates to:
  /// **'Customer asked'**
  String get orderReasonCustomerRequest;

  /// No description provided for @orderReasonOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of stock'**
  String get orderReasonOutOfStock;

  /// No description provided for @orderReasonDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate order'**
  String get orderReasonDuplicate;

  /// No description provided for @orderReasonPricing.
  ///
  /// In en, this message translates to:
  /// **'Price problem'**
  String get orderReasonPricing;

  /// No description provided for @orderReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get orderReasonOther;

  /// No description provided for @orderDraftTitle.
  ///
  /// In en, this message translates to:
  /// **'Draft order'**
  String get orderDraftTitle;

  /// No description provided for @orderNew.
  ///
  /// In en, this message translates to:
  /// **'New order'**
  String get orderNew;

  /// No description provided for @orderEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit draft'**
  String get orderEditTitle;

  /// No description provided for @orderCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get orderCustomer;

  /// No description provided for @orderChooseCustomer.
  ///
  /// In en, this message translates to:
  /// **'Choose a customer'**
  String get orderChooseCustomer;

  /// No description provided for @orderCustomerRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a customer.'**
  String get orderCustomerRequired;

  /// No description provided for @orderGodown.
  ///
  /// In en, this message translates to:
  /// **'Dispatch from'**
  String get orderGodown;

  /// No description provided for @orderRequestedDate.
  ///
  /// In en, this message translates to:
  /// **'Wanted on'**
  String get orderRequestedDate;

  /// No description provided for @orderPromisedDate.
  ///
  /// In en, this message translates to:
  /// **'Promised for'**
  String get orderPromisedDate;

  /// No description provided for @orderNoDate.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get orderNoDate;

  /// No description provided for @orderPricePer.
  ///
  /// In en, this message translates to:
  /// **'Price per {unit}'**
  String orderPricePer(String unit);

  /// No description provided for @orderListPrice.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to use the product price, {price}'**
  String orderListPrice(String price);

  /// No description provided for @orderNoListPrice.
  ///
  /// In en, this message translates to:
  /// **'This product has no price; enter one before confirming'**
  String get orderNoListPrice;

  /// No description provided for @orderDiscount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get orderDiscount;

  /// No description provided for @orderTax.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get orderTax;

  /// No description provided for @orderPriceInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount in rupees, e.g. 28.50'**
  String get orderPriceInvalid;

  /// No description provided for @orderPercentInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter 0 to 100'**
  String get orderPercentInvalid;

  /// No description provided for @orderCharges.
  ///
  /// In en, this message translates to:
  /// **'Extra charges'**
  String get orderCharges;

  /// No description provided for @orderChargeLabel.
  ///
  /// In en, this message translates to:
  /// **'Charge'**
  String get orderChargeLabel;

  /// No description provided for @orderChargeHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Freight'**
  String get orderChargeHint;

  /// No description provided for @orderChargeAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get orderChargeAmount;

  /// No description provided for @orderChargeLabelRequired.
  ///
  /// In en, this message translates to:
  /// **'Name the charge.'**
  String get orderChargeLabelRequired;

  /// No description provided for @orderAddCharge.
  ///
  /// In en, this message translates to:
  /// **'Add charge'**
  String get orderAddCharge;

  /// No description provided for @orderEstimate.
  ///
  /// In en, this message translates to:
  /// **'Estimated total'**
  String get orderEstimate;

  /// No description provided for @orderEstimateUnknown.
  ///
  /// In en, this message translates to:
  /// **'The total shows once every product has a price and quantity.'**
  String get orderEstimateUnknown;

  /// No description provided for @orderDraftNote.
  ///
  /// In en, this message translates to:
  /// **'A draft reserves nothing and nobody owes anything until it is confirmed.'**
  String get orderDraftNote;

  /// No description provided for @orderSaveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get orderSaveDraft;

  /// No description provided for @orderTooManyLines.
  ///
  /// In en, this message translates to:
  /// **'At most {count} products in an order.'**
  String orderTooManyLines(int count);

  /// No description provided for @orderEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get orderEdit;

  /// No description provided for @orderConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get orderConfirm;

  /// No description provided for @orderConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm this order?'**
  String get orderConfirmTitle;

  /// No description provided for @orderConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'{customer} will owe {total} once it is delivered. Prices are fixed now, and the customer\'s credit limit is checked.'**
  String orderConfirmBody(String customer, String total);

  /// No description provided for @orderConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Order {number} confirmed'**
  String orderConfirmed(String number);

  /// No description provided for @orderNeedsPriceTitle.
  ///
  /// In en, this message translates to:
  /// **'Prices missing'**
  String get orderNeedsPriceTitle;

  /// No description provided for @orderNeedsPrice.
  ///
  /// In en, this message translates to:
  /// **'Set a price for: {products}. Edit the draft to add it.'**
  String orderNeedsPrice(String products);

  /// No description provided for @orderChangePromise.
  ///
  /// In en, this message translates to:
  /// **'Promise and note'**
  String get orderChangePromise;

  /// No description provided for @orderSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get orderSaved;

  /// No description provided for @orderTotals.
  ///
  /// In en, this message translates to:
  /// **'Totals'**
  String get orderTotals;

  /// No description provided for @orderTotalUnknown.
  ///
  /// In en, this message translates to:
  /// **'The total shows once every product has a price.'**
  String get orderTotalUnknown;

  /// No description provided for @orderAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get orderAmount;

  /// No description provided for @orderTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get orderTotal;

  /// No description provided for @orderNoPrice.
  ///
  /// In en, this message translates to:
  /// **'No price'**
  String get orderNoPrice;

  /// No description provided for @orderAtPrice.
  ///
  /// In en, this message translates to:
  /// **'at {price}'**
  String orderAtPrice(String price);

  /// No description provided for @orderLineDiscount.
  ///
  /// In en, this message translates to:
  /// **'{percent}% off'**
  String orderLineDiscount(String percent);

  /// No description provided for @orderLineTax.
  ///
  /// In en, this message translates to:
  /// **'{percent}% tax'**
  String orderLineTax(String percent);

  /// No description provided for @orderLineProgress.
  ///
  /// In en, this message translates to:
  /// **'Sent {dispatched} · Cancelled {cancelled} · Left {left}'**
  String orderLineProgress(String dispatched, String cancelled, String left);

  /// No description provided for @orderCancellations.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get orderCancellations;

  /// No description provided for @orderDispatches.
  ///
  /// In en, this message translates to:
  /// **'Dispatches'**
  String get orderDispatches;

  /// No description provided for @orderDispatchDraft.
  ///
  /// In en, this message translates to:
  /// **'Dispatch draft'**
  String get orderDispatchDraft;

  /// No description provided for @orderCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel quantities'**
  String get orderCancelTitle;

  /// No description provided for @orderCancelDraftTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel order'**
  String get orderCancelDraftTitle;

  /// No description provided for @orderCancelHelp.
  ///
  /// In en, this message translates to:
  /// **'Cancel what is still to be delivered. What was already dispatched stays. Once nothing is left, the order closes.'**
  String get orderCancelHelp;

  /// No description provided for @orderCancelDraftHelp.
  ///
  /// In en, this message translates to:
  /// **'The whole draft is cancelled.'**
  String get orderCancelDraftHelp;

  /// No description provided for @orderCancelWarning.
  ///
  /// In en, this message translates to:
  /// **'This can\'t be undone.'**
  String get orderCancelWarning;

  /// No description provided for @orderCancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get orderCancelAction;

  /// No description provided for @orderCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get orderCancelled;

  /// No description provided for @orderDispatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Create dispatch'**
  String get orderDispatchTitle;

  /// No description provided for @orderDispatchHelp.
  ///
  /// In en, this message translates to:
  /// **'Creates a dispatch draft for what is chosen. Stock only leaves the godown when the dispatch is confirmed.'**
  String get orderDispatchHelp;

  /// No description provided for @orderDispatchAction.
  ///
  /// In en, this message translates to:
  /// **'Create dispatch'**
  String get orderDispatchAction;

  /// No description provided for @orderDispatchCreated.
  ///
  /// In en, this message translates to:
  /// **'Dispatch draft created. Confirm it under Dispatches.'**
  String get orderDispatchCreated;

  /// No description provided for @orderEverythingLeft.
  ///
  /// In en, this message translates to:
  /// **'Everything that is left'**
  String get orderEverythingLeft;

  /// No description provided for @orderLeft.
  ///
  /// In en, this message translates to:
  /// **'Left: {quantity}'**
  String orderLeft(String quantity);

  /// No description provided for @orderMoreThanLeft.
  ///
  /// In en, this message translates to:
  /// **'More than is left'**
  String get orderMoreThanLeft;

  /// No description provided for @orderNothingChosen.
  ///
  /// In en, this message translates to:
  /// **'Enter a quantity for at least one product.'**
  String get orderNothingChosen;

  /// No description provided for @dispatchesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by dispatch number'**
  String get dispatchesSearchHint;

  /// No description provided for @dispatchesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No dispatches here.'**
  String get dispatchesEmpty;

  /// No description provided for @dispatchStatusDispatched.
  ///
  /// In en, this message translates to:
  /// **'Dispatched'**
  String get dispatchStatusDispatched;

  /// No description provided for @dispatchNew.
  ///
  /// In en, this message translates to:
  /// **'New dispatch'**
  String get dispatchNew;

  /// No description provided for @dispatchEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit dispatch draft'**
  String get dispatchEditTitle;

  /// No description provided for @dispatchDirectHelp.
  ///
  /// In en, this message translates to:
  /// **'Goods sent without an order. It is saved as a draft; stock leaves only when the dispatch is confirmed.'**
  String get dispatchDirectHelp;

  /// No description provided for @dispatchOrderEditHelp.
  ///
  /// In en, this message translates to:
  /// **'Quantities can\'t be more than the order has left. Products can\'t be added to an order\'s dispatch.'**
  String get dispatchOrderEditHelp;

  /// No description provided for @dispatchForOrder.
  ///
  /// In en, this message translates to:
  /// **'For order {number}'**
  String dispatchForOrder(String number);

  /// No description provided for @dispatchDirect.
  ///
  /// In en, this message translates to:
  /// **'Without an order'**
  String get dispatchDirect;

  /// No description provided for @dispatchDate.
  ///
  /// In en, this message translates to:
  /// **'Dispatch date'**
  String get dispatchDate;

  /// No description provided for @dispatchDateDefault.
  ///
  /// In en, this message translates to:
  /// **'The day it is confirmed'**
  String get dispatchDateDefault;

  /// No description provided for @dispatchTransport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get dispatchTransport;

  /// No description provided for @dispatchVehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle number'**
  String get dispatchVehicle;

  /// No description provided for @dispatchDriver.
  ///
  /// In en, this message translates to:
  /// **'Driver name'**
  String get dispatchDriver;

  /// No description provided for @dispatchDriverPhone.
  ///
  /// In en, this message translates to:
  /// **'Driver phone'**
  String get dispatchDriverPhone;

  /// No description provided for @dispatchTransportReference.
  ///
  /// In en, this message translates to:
  /// **'LR or transport reference'**
  String get dispatchTransportReference;

  /// No description provided for @batchExpiredAgo.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Expired 1 day ago} other{Expired {days} days ago}}'**
  String batchExpiredAgo(int days);

  /// No description provided for @batchExpiresIn.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Expires today} =1{Expires in 1 day} other{Expires in {days} days}}'**
  String batchExpiresIn(int days);

  /// No description provided for @dispatchBatchesChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose batches'**
  String get dispatchBatchesChoose;

  /// No description provided for @dispatchBatchesOffline.
  ///
  /// In en, this message translates to:
  /// **'Choosing batches needs internet. Without a choice, the soonest expiring ones are taken.'**
  String get dispatchBatchesOffline;

  /// No description provided for @dispatchBatchesAuto.
  ///
  /// In en, this message translates to:
  /// **'Soonest expiry first'**
  String get dispatchBatchesAuto;

  /// No description provided for @dispatchBatchesUse.
  ///
  /// In en, this message translates to:
  /// **'Use these batches'**
  String get dispatchBatchesUse;

  /// No description provided for @dispatchBatchesHelp.
  ///
  /// In en, this message translates to:
  /// **'Say how much to take from each batch. Or leave it: the batches that expire soonest are taken when you confirm.'**
  String get dispatchBatchesHelp;

  /// No description provided for @dispatchBatchesNone.
  ///
  /// In en, this message translates to:
  /// **'This godown has no stock in any batch of this product.'**
  String get dispatchBatchesNone;

  /// No description provided for @dispatchBatchesMustAddUp.
  ///
  /// In en, this message translates to:
  /// **'The batches must add up to the line\'s quantity.'**
  String get dispatchBatchesMustAddUp;

  /// No description provided for @dispatchBatchesChosen.
  ///
  /// In en, this message translates to:
  /// **'Chosen'**
  String get dispatchBatchesChosen;

  /// No description provided for @dispatchBatchesOf.
  ///
  /// In en, this message translates to:
  /// **'{chosen} of {total}'**
  String dispatchBatchesOf(String chosen, String total);

  /// No description provided for @dispatchBatchAvailable.
  ///
  /// In en, this message translates to:
  /// **'In stock {quantity}'**
  String dispatchBatchAvailable(String quantity);

  /// No description provided for @dispatchBatchMoreThanStock.
  ///
  /// In en, this message translates to:
  /// **'Only {quantity} in stock now'**
  String dispatchBatchMoreThanStock(String quantity);

  /// No description provided for @dispatchBatchesPlanned.
  ///
  /// In en, this message translates to:
  /// **'If confirmed now, soonest expiry first:'**
  String get dispatchBatchesPlanned;

  /// No description provided for @dispatchBatchShort.
  ///
  /// In en, this message translates to:
  /// **'A chosen batch does not have enough stock in this godown. Edit the draft and choose other batches.'**
  String get dispatchBatchShort;

  /// No description provided for @dispatchExpiryNotice.
  ///
  /// In en, this message translates to:
  /// **'Some batches have expired or expire soon. See the products below.'**
  String get dispatchExpiryNotice;

  /// No description provided for @dispatchBeforeBatches.
  ///
  /// In en, this message translates to:
  /// **'These goods may have been sent before their product tracked batches, so they can\'t go back into stock here. Record a return, write them off, then receive them as new stock with a batch.'**
  String get dispatchBeforeBatches;

  /// No description provided for @returnBatchRestocked.
  ///
  /// In en, this message translates to:
  /// **'Back in stock {quantity}'**
  String returnBatchRestocked(String quantity);

  /// No description provided for @inspectBatchOrder.
  ///
  /// In en, this message translates to:
  /// **'Goes back into the batches in the order shown.'**
  String get inspectBatchOrder;

  /// No description provided for @dispatchConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm this dispatch?'**
  String get dispatchConfirmTitle;

  /// No description provided for @dispatchConfirmHelp.
  ///
  /// In en, this message translates to:
  /// **'Stock leaves the godown now and the invoice is created. A confirmed dispatch can\'t be edited; a mistake is reversed.'**
  String get dispatchConfirmHelp;

  /// No description provided for @dispatchStockAfter.
  ///
  /// In en, this message translates to:
  /// **'In stock {now}, after {after}'**
  String dispatchStockAfter(String now, String after);

  /// No description provided for @dispatchStockShort.
  ///
  /// In en, this message translates to:
  /// **'Not enough stock'**
  String get dispatchStockShort;

  /// No description provided for @dispatchConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Dispatch {number} confirmed'**
  String dispatchConfirmed(String number);

  /// No description provided for @dispatchCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel dispatch draft'**
  String get dispatchCancelTitle;

  /// No description provided for @dispatchCancelHelp.
  ///
  /// In en, this message translates to:
  /// **'The draft is cancelled; no stock has moved. What it was for stays open on the order.'**
  String get dispatchCancelHelp;

  /// No description provided for @dispatchCancelled.
  ///
  /// In en, this message translates to:
  /// **'Dispatch draft cancelled'**
  String get dispatchCancelled;

  /// No description provided for @dispatchReasonNotNeeded.
  ///
  /// In en, this message translates to:
  /// **'Not needed'**
  String get dispatchReasonNotNeeded;

  /// No description provided for @dispatchReasonDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get dispatchReasonDuplicate;

  /// No description provided for @dispatchReasonWrongDetails.
  ///
  /// In en, this message translates to:
  /// **'Wrong details'**
  String get dispatchReasonWrongDetails;

  /// No description provided for @reversalReasonWrongEntry.
  ///
  /// In en, this message translates to:
  /// **'Wrong entry'**
  String get reversalReasonWrongEntry;

  /// No description provided for @reversalReasonWrongCustomer.
  ///
  /// In en, this message translates to:
  /// **'Wrong customer'**
  String get reversalReasonWrongCustomer;

  /// No description provided for @reversalReasonWrongQuantity.
  ///
  /// In en, this message translates to:
  /// **'Wrong quantity'**
  String get reversalReasonWrongQuantity;

  /// No description provided for @reversalReasonNotDelivered.
  ///
  /// In en, this message translates to:
  /// **'Not delivered'**
  String get reversalReasonNotDelivered;

  /// No description provided for @dispatchReverse.
  ///
  /// In en, this message translates to:
  /// **'Reverse'**
  String get dispatchReverse;

  /// No description provided for @dispatchReverseTitle.
  ///
  /// In en, this message translates to:
  /// **'Reverse dispatch'**
  String get dispatchReverseTitle;

  /// No description provided for @dispatchReverseHelp.
  ///
  /// In en, this message translates to:
  /// **'For a dispatch entered by mistake: the stock comes back into the godown and the order reopens. Goods the customer sends back are recorded as a return.'**
  String get dispatchReverseHelp;

  /// No description provided for @dispatchEverythingOut.
  ///
  /// In en, this message translates to:
  /// **'Everything still with the customer'**
  String get dispatchEverythingOut;

  /// No description provided for @dispatchReversed.
  ///
  /// In en, this message translates to:
  /// **'Dispatch reversed'**
  String get dispatchReversed;

  /// No description provided for @dispatchReversibleUntil.
  ///
  /// In en, this message translates to:
  /// **'Can be reversed until {date}'**
  String dispatchReversibleUntil(String date);

  /// No description provided for @dispatchWindowClosed.
  ///
  /// In en, this message translates to:
  /// **'The time to reverse this dispatch has passed. Record a return instead.'**
  String get dispatchWindowClosed;

  /// No description provided for @dispatchLineProgress.
  ///
  /// In en, this message translates to:
  /// **'Reversed {reversed} · Returned {returned} · With customer {outstanding}'**
  String dispatchLineProgress(String reversed, String returned, String outstanding);

  /// No description provided for @dispatchWithCustomer.
  ///
  /// In en, this message translates to:
  /// **'With customer: {quantity}'**
  String dispatchWithCustomer(String quantity);

  /// No description provided for @dispatchMoreThanWithCustomer.
  ///
  /// In en, this message translates to:
  /// **'More than the customer has'**
  String get dispatchMoreThanWithCustomer;

  /// No description provided for @dispatchNothingOut.
  ///
  /// In en, this message translates to:
  /// **'Nothing is left with the customer.'**
  String get dispatchNothingOut;

  /// No description provided for @dispatchReversals.
  ///
  /// In en, this message translates to:
  /// **'Reversals'**
  String get dispatchReversals;

  /// No description provided for @dispatchReturns.
  ///
  /// In en, this message translates to:
  /// **'Returns'**
  String get dispatchReturns;

  /// No description provided for @dispatchHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get dispatchHistory;

  /// No description provided for @dispatchOpenOrder.
  ///
  /// In en, this message translates to:
  /// **'Open order'**
  String get dispatchOpenOrder;

  /// No description provided for @historyLine.
  ///
  /// In en, this message translates to:
  /// **'{action} · {date}'**
  String historyLine(String action, String date);

  /// No description provided for @historyCreated.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get historyCreated;

  /// No description provided for @historyEdited.
  ///
  /// In en, this message translates to:
  /// **'Edited'**
  String get historyEdited;

  /// No description provided for @historyConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get historyConfirmed;

  /// No description provided for @historyCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get historyCancelled;

  /// No description provided for @historyReversed.
  ///
  /// In en, this message translates to:
  /// **'Reversed'**
  String get historyReversed;

  /// No description provided for @historyReturnRecorded.
  ///
  /// In en, this message translates to:
  /// **'Return recorded'**
  String get historyReturnRecorded;

  /// No description provided for @historyInspected.
  ///
  /// In en, this message translates to:
  /// **'Inspected'**
  String get historyInspected;

  /// No description provided for @returnRecord.
  ///
  /// In en, this message translates to:
  /// **'Record return'**
  String get returnRecord;

  /// No description provided for @returnHelp.
  ///
  /// In en, this message translates to:
  /// **'Goods the customer sent back. They go back into stock only after they are inspected.'**
  String get returnHelp;

  /// No description provided for @returnRecorded.
  ///
  /// In en, this message translates to:
  /// **'Return {number} recorded'**
  String returnRecorded(String number);

  /// No description provided for @creditNote.
  ///
  /// In en, this message translates to:
  /// **'Credit note'**
  String get creditNote;

  /// No description provided for @creditNotePending.
  ///
  /// In en, this message translates to:
  /// **'Decide later'**
  String get creditNotePending;

  /// No description provided for @creditNoteRequired.
  ///
  /// In en, this message translates to:
  /// **'Needed'**
  String get creditNoteRequired;

  /// No description provided for @creditNoteNotRequired.
  ///
  /// In en, this message translates to:
  /// **'Not needed'**
  String get creditNoteNotRequired;

  /// No description provided for @returnsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No returns here.'**
  String get returnsEmpty;

  /// No description provided for @returnStatusReceived.
  ///
  /// In en, this message translates to:
  /// **'To inspect'**
  String get returnStatusReceived;

  /// No description provided for @returnStatusInspected.
  ///
  /// In en, this message translates to:
  /// **'Inspected'**
  String get returnStatusInspected;

  /// No description provided for @returnsPickDispatch.
  ///
  /// In en, this message translates to:
  /// **'Choose a dispatch'**
  String get returnsPickDispatch;

  /// No description provided for @returnsNoDispatches.
  ///
  /// In en, this message translates to:
  /// **'No confirmed dispatches.'**
  String get returnsNoDispatches;

  /// No description provided for @returnDraftTitle.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get returnDraftTitle;

  /// No description provided for @returnForDispatch.
  ///
  /// In en, this message translates to:
  /// **'Dispatch {number}'**
  String returnForDispatch(String number);

  /// No description provided for @returnReceivedOn.
  ///
  /// In en, this message translates to:
  /// **'Received {date}'**
  String returnReceivedOn(String date);

  /// No description provided for @returnInspectedOn.
  ///
  /// In en, this message translates to:
  /// **'Inspected {date}'**
  String returnInspectedOn(String date);

  /// No description provided for @returnLineResult.
  ///
  /// In en, this message translates to:
  /// **'Back in stock {restocked} · Written off {writtenOff}'**
  String returnLineResult(String restocked, String writtenOff);

  /// No description provided for @returnInspect.
  ///
  /// In en, this message translates to:
  /// **'Inspect'**
  String get returnInspect;

  /// No description provided for @inspectTitle.
  ///
  /// In en, this message translates to:
  /// **'Inspect return'**
  String get inspectTitle;

  /// No description provided for @inspectHelp.
  ///
  /// In en, this message translates to:
  /// **'For each product, how much is fit to go back into stock. The rest is written off, with a reason.'**
  String get inspectHelp;

  /// No description provided for @inspectRestock.
  ///
  /// In en, this message translates to:
  /// **'Back to stock'**
  String get inspectRestock;

  /// No description provided for @inspectReturned.
  ///
  /// In en, this message translates to:
  /// **'Returned {quantity}'**
  String inspectReturned(String quantity);

  /// No description provided for @inspectMoreThanReturned.
  ///
  /// In en, this message translates to:
  /// **'More than was returned'**
  String get inspectMoreThanReturned;

  /// No description provided for @inspectWriteOffReason.
  ///
  /// In en, this message translates to:
  /// **'Why the rest is written off'**
  String get inspectWriteOffReason;

  /// No description provided for @inspectWriteOffRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose why the rest is written off.'**
  String get inspectWriteOffRequired;

  /// No description provided for @inspectFinal.
  ///
  /// In en, this message translates to:
  /// **'Once saved, this can\'t be changed.'**
  String get inspectFinal;

  /// No description provided for @inspectSave.
  ///
  /// In en, this message translates to:
  /// **'Save inspection'**
  String get inspectSave;

  /// No description provided for @inspectDone.
  ///
  /// In en, this message translates to:
  /// **'Return inspected'**
  String get inspectDone;

  /// No description provided for @inspectNote.
  ///
  /// In en, this message translates to:
  /// **'Inspection note (optional)'**
  String get inspectNote;

  /// No description provided for @writeOffDefective.
  ///
  /// In en, this message translates to:
  /// **'Defective'**
  String get writeOffDefective;

  /// No description provided for @writeOffWrongItem.
  ///
  /// In en, this message translates to:
  /// **'Wrong item'**
  String get writeOffWrongItem;

  /// No description provided for @settingsDispatch.
  ///
  /// In en, this message translates to:
  /// **'Dispatch'**
  String get settingsDispatch;

  /// No description provided for @settingsNearExpiry.
  ///
  /// In en, this message translates to:
  /// **'Expiry warning'**
  String get settingsNearExpiry;

  /// No description provided for @settingsNearExpiryHelp.
  ///
  /// In en, this message translates to:
  /// **'How many days before its expiry date a batch is warned about, on dispatches and in the near-expiry report.'**
  String get settingsNearExpiryHelp;

  /// No description provided for @settingsNearExpiryInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter 0 to 3650 days.'**
  String get settingsNearExpiryInvalid;

  /// No description provided for @settingsNearExpiryDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{On the expiry date} =1{1 day before} other{{count} days before}}'**
  String settingsNearExpiryDays(int count);

  /// No description provided for @settingsReversalWindow.
  ///
  /// In en, this message translates to:
  /// **'Reversal window'**
  String get settingsReversalWindow;

  /// No description provided for @settingsReversalNoLimit.
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get settingsReversalNoLimit;

  /// No description provided for @settingsReversalDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Not allowed} =1{1 day} other{{count} days}}'**
  String settingsReversalDays(int count);

  /// No description provided for @settingsReversalHelp.
  ///
  /// In en, this message translates to:
  /// **'How many days after confirming a dispatch it can still be reversed. Leave empty for no limit.'**
  String get settingsReversalHelp;

  /// No description provided for @settingsReversalDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get settingsReversalDaysLabel;

  /// No description provided for @settingsReversalInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter 0 to 3650 days, or leave empty.'**
  String get settingsReversalInvalid;

  /// No description provided for @inspectNoteNeeded.
  ///
  /// In en, this message translates to:
  /// **'Inspection note (needed for Other)'**
  String get inspectNoteNeeded;

  /// No description provided for @invoicesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by invoice number'**
  String get invoicesSearchHint;

  /// No description provided for @invoicesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No invoices here.'**
  String get invoicesEmpty;

  /// No description provided for @invoicesFilterOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get invoicesFilterOpen;

  /// No description provided for @invoicesFilterOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get invoicesFilterOverdue;

  /// No description provided for @invoicesFilterReview.
  ///
  /// In en, this message translates to:
  /// **'Needs review'**
  String get invoicesFilterReview;

  /// No description provided for @invoicesFilterSettled.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get invoicesFilterSettled;

  /// No description provided for @invoicesFilterPricePending.
  ///
  /// In en, this message translates to:
  /// **'Needs prices'**
  String get invoicesFilterPricePending;

  /// No description provided for @invoiceDue.
  ///
  /// In en, this message translates to:
  /// **'Due {date}'**
  String invoiceDue(String date);

  /// No description provided for @invoiceOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get invoiceOutstanding;

  /// No description provided for @invoiceOutstandingShort.
  ///
  /// In en, this message translates to:
  /// **'{amount} due'**
  String invoiceOutstandingShort(String amount);

  /// No description provided for @invoiceDate.
  ///
  /// In en, this message translates to:
  /// **'Invoice date'**
  String get invoiceDate;

  /// No description provided for @invoiceDueDate.
  ///
  /// In en, this message translates to:
  /// **'Due date'**
  String get invoiceDueDate;

  /// No description provided for @invoiceDueDefault.
  ///
  /// In en, this message translates to:
  /// **'From the customer\'s payment terms'**
  String get invoiceDueDefault;

  /// No description provided for @invoiceGoods.
  ///
  /// In en, this message translates to:
  /// **'Goods'**
  String get invoiceGoods;

  /// No description provided for @invoiceSource.
  ///
  /// In en, this message translates to:
  /// **'Recorded'**
  String get invoiceSource;

  /// No description provided for @invoiceSourceManual.
  ///
  /// In en, this message translates to:
  /// **'In DispatchPay'**
  String get invoiceSourceManual;

  /// No description provided for @invoiceSourceExternal.
  ///
  /// In en, this message translates to:
  /// **'From another system, e.g. Tally'**
  String get invoiceSourceExternal;

  /// No description provided for @invoiceSourceImported.
  ///
  /// In en, this message translates to:
  /// **'Imported'**
  String get invoiceSourceImported;

  /// No description provided for @invoiceSourceDispatch.
  ///
  /// In en, this message translates to:
  /// **'From a dispatch'**
  String get invoiceSourceDispatch;

  /// No description provided for @invoiceSourceIssued.
  ///
  /// In en, this message translates to:
  /// **'Issued in DispatchPay'**
  String get invoiceSourceIssued;

  /// No description provided for @invoiceReviewHelp.
  ///
  /// In en, this message translates to:
  /// **'A linked dispatch was reversed. Check this invoice, give a credit note if needed, then mark it reviewed.'**
  String get invoiceReviewHelp;

  /// No description provided for @invoiceReviewResolve.
  ///
  /// In en, this message translates to:
  /// **'Mark reviewed'**
  String get invoiceReviewResolve;

  /// No description provided for @invoiceReviewNote.
  ///
  /// In en, this message translates to:
  /// **'What was done'**
  String get invoiceReviewNote;

  /// No description provided for @invoiceReviewNoteRequired.
  ///
  /// In en, this message translates to:
  /// **'Say what was done.'**
  String get invoiceReviewNoteRequired;

  /// No description provided for @invoiceReviewed.
  ///
  /// In en, this message translates to:
  /// **'Marked reviewed'**
  String get invoiceReviewed;

  /// No description provided for @invoiceLink.
  ///
  /// In en, this message translates to:
  /// **'Link invoice'**
  String get invoiceLink;

  /// No description provided for @invoiceLinkHelp.
  ///
  /// In en, this message translates to:
  /// **'Record the bill made for this dispatch, e.g. in Tally, or pick one already recorded for this customer.'**
  String get invoiceLinkHelp;

  /// No description provided for @invoiceWorth.
  ///
  /// In en, this message translates to:
  /// **'At order prices: goods {goods}, discount {discount}, tax {tax}'**
  String invoiceWorth(String goods, String discount, String tax);

  /// No description provided for @invoiceLinkNew.
  ///
  /// In en, this message translates to:
  /// **'New invoice'**
  String get invoiceLinkNew;

  /// No description provided for @invoiceLinkExisting.
  ///
  /// In en, this message translates to:
  /// **'Existing invoice'**
  String get invoiceLinkExisting;

  /// No description provided for @invoiceNumber.
  ///
  /// In en, this message translates to:
  /// **'Invoice number'**
  String get invoiceNumber;

  /// No description provided for @invoiceNumberRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the invoice number.'**
  String get invoiceNumberRequired;

  /// No description provided for @invoiceGoodsAmount.
  ///
  /// In en, this message translates to:
  /// **'Goods amount'**
  String get invoiceGoodsAmount;

  /// No description provided for @invoiceDiscountAmount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get invoiceDiscountAmount;

  /// No description provided for @invoiceTaxAmount.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get invoiceTaxAmount;

  /// No description provided for @invoiceAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount in rupees, e.g. 28.50'**
  String get invoiceAmountInvalid;

  /// No description provided for @invoiceChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose an invoice'**
  String get invoiceChoose;

  /// No description provided for @invoiceChooseRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose an invoice.'**
  String get invoiceChooseRequired;

  /// No description provided for @invoiceLinked.
  ///
  /// In en, this message translates to:
  /// **'Invoice {number} linked'**
  String invoiceLinked(String number);

  /// No description provided for @invoiceLinkedInvoices.
  ///
  /// In en, this message translates to:
  /// **'Linked invoices'**
  String get invoiceLinkedInvoices;

  /// No description provided for @invoiceNumberTaken.
  ///
  /// In en, this message translates to:
  /// **'An invoice with this number is already recorded with other details. Pick it under Existing invoice.'**
  String get invoiceNumberTaken;

  /// No description provided for @invoicesNoneToPick.
  ///
  /// In en, this message translates to:
  /// **'This customer has no open invoices.'**
  String get invoicesNoneToPick;

  /// No description provided for @creditNotesTab.
  ///
  /// In en, this message translates to:
  /// **'Credit notes'**
  String get creditNotesTab;

  /// No description provided for @adjustmentsTab.
  ///
  /// In en, this message translates to:
  /// **'Adjustments'**
  String get adjustmentsTab;

  /// No description provided for @creditsPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for approval'**
  String get creditsPending;

  /// No description provided for @creditApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get creditApproved;

  /// No description provided for @creditRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get creditRejected;

  /// No description provided for @creditNotesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No credit notes here.'**
  String get creditNotesEmpty;

  /// No description provided for @adjustmentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No adjustments here.'**
  String get adjustmentsEmpty;

  /// No description provided for @creditNoteNew.
  ///
  /// In en, this message translates to:
  /// **'New credit note'**
  String get creditNoteNew;

  /// No description provided for @adjustmentNew.
  ///
  /// In en, this message translates to:
  /// **'New adjustment'**
  String get adjustmentNew;

  /// No description provided for @creditReasonSalesReturn.
  ///
  /// In en, this message translates to:
  /// **'Goods returned'**
  String get creditReasonSalesReturn;

  /// No description provided for @creditReasonPriceCorrection.
  ///
  /// In en, this message translates to:
  /// **'Price correction'**
  String get creditReasonPriceCorrection;

  /// No description provided for @creditReasonQualityClaim.
  ///
  /// In en, this message translates to:
  /// **'Quality claim'**
  String get creditReasonQualityClaim;

  /// No description provided for @creditReasonScheme.
  ///
  /// In en, this message translates to:
  /// **'Scheme'**
  String get creditReasonScheme;

  /// No description provided for @adjustmentTds.
  ///
  /// In en, this message translates to:
  /// **'TDS'**
  String get adjustmentTds;

  /// No description provided for @adjustmentWriteOff.
  ///
  /// In en, this message translates to:
  /// **'Write-off'**
  String get adjustmentWriteOff;

  /// No description provided for @adjustmentRoundOff.
  ///
  /// In en, this message translates to:
  /// **'Round-off'**
  String get adjustmentRoundOff;

  /// No description provided for @creditOnAccount.
  ///
  /// In en, this message translates to:
  /// **'On account (no invoice)'**
  String get creditOnAccount;

  /// No description provided for @creditInvoice.
  ///
  /// In en, this message translates to:
  /// **'Invoice'**
  String get creditInvoice;

  /// No description provided for @creditDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get creditDate;

  /// No description provided for @creditToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get creditToday;

  /// No description provided for @creditType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get creditType;

  /// No description provided for @creditNoteHelp.
  ///
  /// In en, this message translates to:
  /// **'Lowers what the customer owes, once approved. Against an invoice it can\'t be more than is outstanding.'**
  String get creditNoteHelp;

  /// No description provided for @adjustmentHelp.
  ///
  /// In en, this message translates to:
  /// **'For TDS deducted, a discount given, a small balance rounded off or an amount written off. Counts once approved.'**
  String get adjustmentHelp;

  /// No description provided for @adjustmentNoteNeeded.
  ///
  /// In en, this message translates to:
  /// **'Note (needed for a write-off)'**
  String get adjustmentNoteNeeded;

  /// No description provided for @creditAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount above zero, in rupees.'**
  String get creditAmountInvalid;

  /// No description provided for @creditForReturn.
  ///
  /// In en, this message translates to:
  /// **'For return {number}'**
  String creditForReturn(String number);

  /// No description provided for @creditCreated.
  ///
  /// In en, this message translates to:
  /// **'{number} sent for approval'**
  String creditCreated(String number);

  /// No description provided for @creditApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get creditApprove;

  /// No description provided for @creditReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get creditReject;

  /// No description provided for @creditApproveTitle.
  ///
  /// In en, this message translates to:
  /// **'Approve {number}?'**
  String creditApproveTitle(String number);

  /// No description provided for @creditApproveBody.
  ///
  /// In en, this message translates to:
  /// **'{customer} will owe {amount} less.'**
  String creditApproveBody(String customer, String amount);

  /// No description provided for @creditRejectTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject {number}?'**
  String creditRejectTitle(String number);

  /// No description provided for @creditRejectBody.
  ///
  /// In en, this message translates to:
  /// **'It will never count.'**
  String get creditRejectBody;

  /// No description provided for @creditOwnNeedsOther.
  ///
  /// In en, this message translates to:
  /// **'Someone else must approve what you created.'**
  String get creditOwnNeedsOther;

  /// No description provided for @creditCreatedOn.
  ///
  /// In en, this message translates to:
  /// **'Created {date}'**
  String creditCreatedOn(String date);

  /// No description provided for @creditDecisionNote.
  ///
  /// In en, this message translates to:
  /// **'Decision note'**
  String get creditDecisionNote;

  /// No description provided for @statementTitle.
  ///
  /// In en, this message translates to:
  /// **'Statement'**
  String get statementTitle;

  /// No description provided for @statementFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get statementFrom;

  /// No description provided for @statementTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get statementTo;

  /// No description provided for @statementFromStart.
  ///
  /// In en, this message translates to:
  /// **'The start'**
  String get statementFromStart;

  /// No description provided for @statementClosing.
  ///
  /// In en, this message translates to:
  /// **'Closing balance'**
  String get statementClosing;

  /// No description provided for @statementBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance {amount}'**
  String statementBalance(String amount);

  /// No description provided for @statementEmpty.
  ///
  /// In en, this message translates to:
  /// **'No entries in this period.'**
  String get statementEmpty;

  /// No description provided for @statementTotals.
  ///
  /// In en, this message translates to:
  /// **'Billed {debit} · Credited {credit}'**
  String statementTotals(String debit, String credit);

  /// No description provided for @statementAdjustment.
  ///
  /// In en, this message translates to:
  /// **'{type} adjustment'**
  String statementAdjustment(String type);

  /// No description provided for @chargeOnTotal.
  ///
  /// In en, this message translates to:
  /// **'On the total'**
  String get chargeOnTotal;

  /// No description provided for @chargePerUnit.
  ///
  /// In en, this message translates to:
  /// **'Per unit'**
  String get chargePerUnit;

  /// No description provided for @chargeRate.
  ///
  /// In en, this message translates to:
  /// **'Rate per unit'**
  String get chargeRate;

  /// No description provided for @chargeComputed.
  ///
  /// In en, this message translates to:
  /// **'= {amount} for {quantities}'**
  String chargeComputed(String amount, String quantities);

  /// No description provided for @chargeNoQuantities.
  ///
  /// In en, this message translates to:
  /// **'Enter product quantities first.'**
  String get chargeNoQuantities;

  /// No description provided for @auditActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get auditActivity;

  /// No description provided for @auditEmpty.
  ///
  /// In en, this message translates to:
  /// **'No changes recorded yet.'**
  String get auditEmpty;

  /// No description provided for @auditSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all activity'**
  String get auditSeeAll;

  /// No description provided for @auditLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the activity.'**
  String get auditLoadFailed;

  /// No description provided for @auditRecordHistory.
  ///
  /// In en, this message translates to:
  /// **'All changes to this record'**
  String get auditRecordHistory;

  /// No description provided for @auditEventTitle.
  ///
  /// In en, this message translates to:
  /// **'{resource}: {action}'**
  String auditEventTitle(String resource, String action);

  /// No description provided for @auditEventTitleNamed.
  ///
  /// In en, this message translates to:
  /// **'{resource} {name}: {action}'**
  String auditEventTitleNamed(String resource, String name, String action);

  /// No description provided for @auditByLine.
  ///
  /// In en, this message translates to:
  /// **'{who} · {when}'**
  String auditByLine(String who, String when);

  /// No description provided for @auditByYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get auditByYou;

  /// No description provided for @auditByMember.
  ///
  /// In en, this message translates to:
  /// **'A team member'**
  String get auditByMember;

  /// No description provided for @auditBySystem.
  ///
  /// In en, this message translates to:
  /// **'DispatchPay (automatic)'**
  String get auditBySystem;

  /// No description provided for @auditBySystemFor.
  ///
  /// In en, this message translates to:
  /// **'Automatic, for {name}'**
  String auditBySystemFor(String name);

  /// No description provided for @auditWho.
  ///
  /// In en, this message translates to:
  /// **'Who'**
  String get auditWho;

  /// No description provided for @auditWhen.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get auditWhen;

  /// No description provided for @auditHow.
  ///
  /// In en, this message translates to:
  /// **'How'**
  String get auditHow;

  /// No description provided for @auditStartedBy.
  ///
  /// In en, this message translates to:
  /// **'Started by'**
  String get auditStartedBy;

  /// No description provided for @auditApprovedBy.
  ///
  /// In en, this message translates to:
  /// **'Approved by'**
  String get auditApprovedBy;

  /// No description provided for @auditChanges.
  ///
  /// In en, this message translates to:
  /// **'Changes'**
  String get auditChanges;

  /// No description provided for @auditNoChanges.
  ///
  /// In en, this message translates to:
  /// **'No field details for this change.'**
  String get auditNoChanges;

  /// No description provided for @auditChange.
  ///
  /// In en, this message translates to:
  /// **'{before} → {after}'**
  String auditChange(String before, String after);

  /// No description provided for @auditNoValue.
  ///
  /// In en, this message translates to:
  /// **'(none)'**
  String get auditNoValue;

  /// No description provided for @auditSourceManual.
  ///
  /// In en, this message translates to:
  /// **'In the app'**
  String get auditSourceManual;

  /// No description provided for @auditSourceVoice.
  ///
  /// In en, this message translates to:
  /// **'By voice'**
  String get auditSourceVoice;

  /// No description provided for @auditSourceImport.
  ///
  /// In en, this message translates to:
  /// **'From an import'**
  String get auditSourceImport;

  /// No description provided for @auditSourceSync.
  ///
  /// In en, this message translates to:
  /// **'Offline sync'**
  String get auditSourceSync;

  /// No description provided for @auditSourceSystem.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get auditSourceSystem;

  /// No description provided for @auditResourceOrder.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get auditResourceOrder;

  /// No description provided for @auditResourceDispatch.
  ///
  /// In en, this message translates to:
  /// **'Dispatch'**
  String get auditResourceDispatch;

  /// No description provided for @auditResourceReturn.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get auditResourceReturn;

  /// No description provided for @auditResourceInvoice.
  ///
  /// In en, this message translates to:
  /// **'Invoice'**
  String get auditResourceInvoice;

  /// No description provided for @auditResourceStockEntry.
  ///
  /// In en, this message translates to:
  /// **'Stock entry'**
  String get auditResourceStockEntry;

  /// No description provided for @auditResourceStockMovement.
  ///
  /// In en, this message translates to:
  /// **'Stock movement'**
  String get auditResourceStockMovement;

  /// No description provided for @auditResourceBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get auditResourceBusiness;

  /// No description provided for @auditResourceProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get auditResourceProduct;

  /// No description provided for @auditResourceProductBatch.
  ///
  /// In en, this message translates to:
  /// **'Product batch'**
  String get auditResourceProductBatch;

  /// No description provided for @auditResourceCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get auditResourceCustomer;

  /// No description provided for @auditResourceGodown.
  ///
  /// In en, this message translates to:
  /// **'Godown'**
  String get auditResourceGodown;

  /// No description provided for @auditResourceWorker.
  ///
  /// In en, this message translates to:
  /// **'Worker'**
  String get auditResourceWorker;

  /// No description provided for @auditResourceInvitation.
  ///
  /// In en, this message translates to:
  /// **'Invitation'**
  String get auditResourceInvitation;

  /// No description provided for @auditResourceImport.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get auditResourceImport;

  /// No description provided for @auditResourceCreditNote.
  ///
  /// In en, this message translates to:
  /// **'Credit note'**
  String get auditResourceCreditNote;

  /// No description provided for @auditResourceAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Adjustment'**
  String get auditResourceAdjustment;

  /// No description provided for @auditActionApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get auditActionApproved;

  /// No description provided for @auditActionRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get auditActionRejected;

  /// No description provided for @auditActionSuspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get auditActionSuspended;

  /// No description provided for @auditActionReactivated.
  ///
  /// In en, this message translates to:
  /// **'Reactivated'**
  String get auditActionReactivated;

  /// No description provided for @auditActionInvited.
  ///
  /// In en, this message translates to:
  /// **'Invited'**
  String get auditActionInvited;

  /// No description provided for @auditActionJoined.
  ///
  /// In en, this message translates to:
  /// **'Joined'**
  String get auditActionJoined;

  /// No description provided for @auditActionPermissionsChanged.
  ///
  /// In en, this message translates to:
  /// **'Permissions changed'**
  String get auditActionPermissionsChanged;

  /// No description provided for @auditActionGodownsChanged.
  ///
  /// In en, this message translates to:
  /// **'Godowns changed'**
  String get auditActionGodownsChanged;

  /// No description provided for @auditActionAliasAdded.
  ///
  /// In en, this message translates to:
  /// **'Other name added'**
  String get auditActionAliasAdded;

  /// No description provided for @auditActionConversionsChanged.
  ///
  /// In en, this message translates to:
  /// **'Unit conversions changed'**
  String get auditActionConversionsChanged;

  /// No description provided for @auditActionCheckStarted.
  ///
  /// In en, this message translates to:
  /// **'Check started'**
  String get auditActionCheckStarted;

  /// No description provided for @auditActionChecked.
  ///
  /// In en, this message translates to:
  /// **'Checked'**
  String get auditActionChecked;

  /// No description provided for @auditActionImportStarted.
  ///
  /// In en, this message translates to:
  /// **'Import started'**
  String get auditActionImportStarted;

  /// No description provided for @auditActionImported.
  ///
  /// In en, this message translates to:
  /// **'Imported'**
  String get auditActionImported;

  /// No description provided for @auditActionStockReceived.
  ///
  /// In en, this message translates to:
  /// **'Stock received'**
  String get auditActionStockReceived;

  /// No description provided for @auditActionOpeningStock.
  ///
  /// In en, this message translates to:
  /// **'Opening stock'**
  String get auditActionOpeningStock;

  /// No description provided for @auditActionAdjusted.
  ///
  /// In en, this message translates to:
  /// **'Adjusted'**
  String get auditActionAdjusted;

  /// No description provided for @auditActionRecorded.
  ///
  /// In en, this message translates to:
  /// **'Recorded'**
  String get auditActionRecorded;

  /// No description provided for @auditActionDispatched.
  ///
  /// In en, this message translates to:
  /// **'Goods dispatched'**
  String get auditActionDispatched;

  /// No description provided for @auditActionDispatchReversed.
  ///
  /// In en, this message translates to:
  /// **'Dispatch reversed'**
  String get auditActionDispatchReversed;

  /// No description provided for @auditActionDispatchLinked.
  ///
  /// In en, this message translates to:
  /// **'Dispatch linked'**
  String get auditActionDispatchLinked;

  /// No description provided for @auditActionFlagged.
  ///
  /// In en, this message translates to:
  /// **'Flagged for review'**
  String get auditActionFlagged;

  /// No description provided for @auditActionReviewCleared.
  ///
  /// In en, this message translates to:
  /// **'Review cleared'**
  String get auditActionReviewCleared;

  /// No description provided for @auditActionOpeningBalance.
  ///
  /// In en, this message translates to:
  /// **'Opening balance'**
  String get auditActionOpeningBalance;

  /// No description provided for @auditActionSettingsChanged.
  ///
  /// In en, this message translates to:
  /// **'Settings changed'**
  String get auditActionSettingsChanged;

  /// No description provided for @featureBank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get featureBank;

  /// No description provided for @importTypeBankStatement.
  ///
  /// In en, this message translates to:
  /// **'Bank statement'**
  String get importTypeBankStatement;

  /// No description provided for @importTypeBankStatementHelp.
  ///
  /// In en, this message translates to:
  /// **'Money credited to one bank account, from the bank\'s CSV.'**
  String get importTypeBankStatementHelp;

  /// No description provided for @linkOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the file. Try again.'**
  String get linkOpenFailed;

  /// No description provided for @invoiceOpeningBalance.
  ///
  /// In en, this message translates to:
  /// **'Opening balance'**
  String get invoiceOpeningBalance;

  /// No description provided for @payMethodUpi.
  ///
  /// In en, this message translates to:
  /// **'UPI'**
  String get payMethodUpi;

  /// No description provided for @payMethodBankTransfer.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer'**
  String get payMethodBankTransfer;

  /// No description provided for @payMethodCheque.
  ///
  /// In en, this message translates to:
  /// **'Cheque'**
  String get payMethodCheque;

  /// No description provided for @payMethodCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get payMethodCash;

  /// No description provided for @payMethodOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get payMethodOther;

  /// No description provided for @claimStatusSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get claimStatusSubmitted;

  /// No description provided for @claimStatusReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get claimStatusReceived;

  /// No description provided for @claimStatusWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Withdrawn'**
  String get claimStatusWithdrawn;

  /// No description provided for @proofStatusAwaitingUpload.
  ///
  /// In en, this message translates to:
  /// **'Uploading'**
  String get proofStatusAwaitingUpload;

  /// No description provided for @proofStatusPendingScan.
  ///
  /// In en, this message translates to:
  /// **'Being checked'**
  String get proofStatusPendingScan;

  /// No description provided for @proofStatusAvailable.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get proofStatusAvailable;

  /// No description provided for @proofStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get proofStatusRejected;

  /// No description provided for @proofStatusExpired.
  ///
  /// In en, this message translates to:
  /// **'Not uploaded'**
  String get proofStatusExpired;

  /// No description provided for @cashStatusSettled.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get cashStatusSettled;

  /// No description provided for @cashStatusReversed.
  ///
  /// In en, this message translates to:
  /// **'Reversed'**
  String get cashStatusReversed;

  /// No description provided for @chequeStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get chequeStatusPending;

  /// No description provided for @chequeStatusCleared.
  ///
  /// In en, this message translates to:
  /// **'Cleared'**
  String get chequeStatusCleared;

  /// No description provided for @chequeStatusReturned.
  ///
  /// In en, this message translates to:
  /// **'Returned'**
  String get chequeStatusReturned;

  /// No description provided for @bankCreditNeedsReview.
  ///
  /// In en, this message translates to:
  /// **'Needs review'**
  String get bankCreditNeedsReview;

  /// No description provided for @bankCreditUnassigned.
  ///
  /// In en, this message translates to:
  /// **'No customer yet'**
  String get bankCreditUnassigned;

  /// No description provided for @bankCreditAssigned.
  ///
  /// In en, this message translates to:
  /// **'Given to customer'**
  String get bankCreditAssigned;

  /// No description provided for @bankCreditLinked.
  ///
  /// In en, this message translates to:
  /// **'Cheque money'**
  String get bankCreditLinked;

  /// No description provided for @bankCreditDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get bankCreditDuplicate;

  /// No description provided for @paySourceCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get paySourceCash;

  /// No description provided for @paySourceCheque.
  ///
  /// In en, this message translates to:
  /// **'Cheque'**
  String get paySourceCheque;

  /// No description provided for @paySourceBank.
  ///
  /// In en, this message translates to:
  /// **'Bank credit'**
  String get paySourceBank;

  /// No description provided for @payEvidenceNone.
  ///
  /// In en, this message translates to:
  /// **'No claim'**
  String get payEvidenceNone;

  /// No description provided for @payEvidenceClaimed.
  ///
  /// In en, this message translates to:
  /// **'Claimed'**
  String get payEvidenceClaimed;

  /// No description provided for @payEvidenceVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get payEvidenceVerified;

  /// No description provided for @payCaptureReceived.
  ///
  /// In en, this message translates to:
  /// **'Money in'**
  String get payCaptureReceived;

  /// No description provided for @payCapturePending.
  ///
  /// In en, this message translates to:
  /// **'Awaiting clearance'**
  String get payCapturePending;

  /// No description provided for @payCaptureCleared.
  ///
  /// In en, this message translates to:
  /// **'Cleared'**
  String get payCaptureCleared;

  /// No description provided for @payCaptureReturned.
  ///
  /// In en, this message translates to:
  /// **'Returned'**
  String get payCaptureReturned;

  /// No description provided for @paySettled.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get paySettled;

  /// No description provided for @payUnsettled.
  ///
  /// In en, this message translates to:
  /// **'Not settled'**
  String get payUnsettled;

  /// No description provided for @payReversed.
  ///
  /// In en, this message translates to:
  /// **'Reversed'**
  String get payReversed;

  /// No description provided for @payAllocatedFull.
  ///
  /// In en, this message translates to:
  /// **'Fully applied'**
  String get payAllocatedFull;

  /// No description provided for @payAllocatedPartial.
  ///
  /// In en, this message translates to:
  /// **'Partly applied'**
  String get payAllocatedPartial;

  /// No description provided for @payAllocatedNone.
  ///
  /// In en, this message translates to:
  /// **'Not applied'**
  String get payAllocatedNone;

  /// No description provided for @bankAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'{name} ••{last4}'**
  String bankAccountLabel(String name, String last4);

  /// No description provided for @payReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get payReason;

  /// No description provided for @payReasonRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a reason.'**
  String get payReasonRequired;

  /// No description provided for @payStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get payStatus;

  /// No description provided for @payApplied.
  ///
  /// In en, this message translates to:
  /// **'Applied to invoices'**
  String get payApplied;

  /// No description provided for @payUnapplied.
  ///
  /// In en, this message translates to:
  /// **'Not yet applied'**
  String get payUnapplied;

  /// No description provided for @payAppliedTo.
  ///
  /// In en, this message translates to:
  /// **'Applied to'**
  String get payAppliedTo;

  /// No description provided for @payReversedOn.
  ///
  /// In en, this message translates to:
  /// **'Reversed on'**
  String get payReversedOn;

  /// No description provided for @payReversedBy.
  ///
  /// In en, this message translates to:
  /// **'By'**
  String get payReversedBy;

  /// No description provided for @payAnySettlement.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get payAnySettlement;

  /// No description provided for @payOpenRecord.
  ///
  /// In en, this message translates to:
  /// **'Open the {kind}'**
  String payOpenRecord(String kind);

  /// No description provided for @paySettlementTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment {number}'**
  String paySettlementTitle(String number);

  /// No description provided for @paymentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No money recorded yet.'**
  String get paymentsEmpty;

  /// No description provided for @paymentAnswersClaim.
  ///
  /// In en, this message translates to:
  /// **'Answers claim'**
  String get paymentAnswersClaim;

  /// No description provided for @paymentNoClaim.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get paymentNoClaim;

  /// No description provided for @shareOverOutstanding.
  ///
  /// In en, this message translates to:
  /// **'More than this invoice\'s outstanding.'**
  String get shareOverOutstanding;

  /// No description provided for @sharesTitle.
  ///
  /// In en, this message translates to:
  /// **'Apply to invoices (optional)'**
  String get sharesTitle;

  /// No description provided for @sharesHelp.
  ///
  /// In en, this message translates to:
  /// **'What you don\'t apply now stays with the customer, to apply later.'**
  String get sharesHelp;

  /// No description provided for @sharesRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get sharesRemove;

  /// No description provided for @sharesOver.
  ///
  /// In en, this message translates to:
  /// **'Together more than {amount}.'**
  String sharesOver(String amount);

  /// No description provided for @sharesLeft.
  ///
  /// In en, this message translates to:
  /// **'{amount} left to apply later.'**
  String sharesLeft(String amount);

  /// No description provided for @sharesAdd.
  ///
  /// In en, this message translates to:
  /// **'Add invoice'**
  String get sharesAdd;

  /// No description provided for @claimsHelp.
  ///
  /// In en, this message translates to:
  /// **'A claim is the customer\'s word that they paid. It doesn\'t lower what they owe until the money arrives.'**
  String get claimsHelp;

  /// No description provided for @claimsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No claims here.'**
  String get claimsEmpty;

  /// No description provided for @claimsNoneToPick.
  ///
  /// In en, this message translates to:
  /// **'This customer has no open claim for this kind of payment.'**
  String get claimsNoneToPick;

  /// No description provided for @claimChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose the claim'**
  String get claimChoose;

  /// No description provided for @claimNew.
  ///
  /// In en, this message translates to:
  /// **'New claim'**
  String get claimNew;

  /// No description provided for @claimMethod.
  ///
  /// In en, this message translates to:
  /// **'Paid by'**
  String get claimMethod;

  /// No description provided for @claimReference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get claimReference;

  /// No description provided for @claimReferenceNeeded.
  ///
  /// In en, this message translates to:
  /// **'Reference (UTR or cheque number)'**
  String get claimReferenceNeeded;

  /// No description provided for @claimReferenceHelp.
  ///
  /// In en, this message translates to:
  /// **'As shown in the bank app or on the cheque.'**
  String get claimReferenceHelp;

  /// No description provided for @claimReferenceRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the reference for this kind of payment.'**
  String get claimReferenceRequired;

  /// No description provided for @claimPaidOn.
  ///
  /// In en, this message translates to:
  /// **'Paid on'**
  String get claimPaidOn;

  /// No description provided for @claimInvoices.
  ///
  /// In en, this message translates to:
  /// **'Which invoices (optional)'**
  String get claimInvoices;

  /// No description provided for @claimInvoicesHelp.
  ///
  /// In en, this message translates to:
  /// **'A hint for whoever applies the money; nothing is applied now.'**
  String get claimInvoicesHelp;

  /// No description provided for @claimSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit claim'**
  String get claimSubmit;

  /// No description provided for @claimNotMoney.
  ///
  /// In en, this message translates to:
  /// **'This is only a claim. The customer\'s balance changes once the money is recorded.'**
  String get claimNotMoney;

  /// No description provided for @claimSubmittedBy.
  ///
  /// In en, this message translates to:
  /// **'Submitted by'**
  String get claimSubmittedBy;

  /// No description provided for @claimWithdrawTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw this claim?'**
  String get claimWithdrawTitle;

  /// No description provided for @claimWithdrawBody.
  ///
  /// In en, this message translates to:
  /// **'It stays in the history but no money can answer it.'**
  String get claimWithdrawBody;

  /// No description provided for @claimWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get claimWithdraw;

  /// No description provided for @claimWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Claim withdrawn.'**
  String get claimWithdrawn;

  /// No description provided for @claimWithdrawNote.
  ///
  /// In en, this message translates to:
  /// **'Why withdrawn'**
  String get claimWithdrawNote;

  /// No description provided for @proofsTitle.
  ///
  /// In en, this message translates to:
  /// **'Screenshots'**
  String get proofsTitle;

  /// No description provided for @proofsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No screenshot yet.'**
  String get proofsEmpty;

  /// No description provided for @proofAdd.
  ///
  /// In en, this message translates to:
  /// **'Add screenshot'**
  String get proofAdd;

  /// No description provided for @proofAdded.
  ///
  /// In en, this message translates to:
  /// **'Screenshot added.'**
  String get proofAdded;

  /// No description provided for @proofRejectedBecause.
  ///
  /// In en, this message translates to:
  /// **'Rejected: {reason}'**
  String proofRejectedBecause(String reason);

  /// No description provided for @cashEmpty.
  ///
  /// In en, this message translates to:
  /// **'No cash receipts here.'**
  String get cashEmpty;

  /// No description provided for @cashNew.
  ///
  /// In en, this message translates to:
  /// **'Record cash'**
  String get cashNew;

  /// No description provided for @cashHelp.
  ///
  /// In en, this message translates to:
  /// **'Cash counts toward what the customer owes as soon as it is recorded.'**
  String get cashHelp;

  /// No description provided for @cashReceivedOn.
  ///
  /// In en, this message translates to:
  /// **'Received on'**
  String get cashReceivedOn;

  /// No description provided for @cashReceivedBy.
  ///
  /// In en, this message translates to:
  /// **'Received by'**
  String get cashReceivedBy;

  /// No description provided for @cashRecord.
  ///
  /// In en, this message translates to:
  /// **'Record cash'**
  String get cashRecord;

  /// No description provided for @cashReverseTitle.
  ///
  /// In en, this message translates to:
  /// **'Reverse {number}?'**
  String cashReverseTitle(String number);

  /// No description provided for @cashReverseBody.
  ///
  /// In en, this message translates to:
  /// **'{amount} will stop counting and anything applied from it is undone.'**
  String cashReverseBody(String amount);

  /// No description provided for @cashReverse.
  ///
  /// In en, this message translates to:
  /// **'Reverse'**
  String get cashReverse;

  /// No description provided for @cashReversed.
  ///
  /// In en, this message translates to:
  /// **'Cash receipt reversed.'**
  String get cashReversed;

  /// No description provided for @cashReversalTitle.
  ///
  /// In en, this message translates to:
  /// **'Reversal'**
  String get cashReversalTitle;

  /// No description provided for @chequesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No cheques here.'**
  String get chequesEmpty;

  /// No description provided for @chequeNew.
  ///
  /// In en, this message translates to:
  /// **'Record cheque'**
  String get chequeNew;

  /// No description provided for @chequeHelp.
  ///
  /// In en, this message translates to:
  /// **'A cheque counts toward what the customer owes only once it clears.'**
  String get chequeHelp;

  /// No description provided for @chequeRecord.
  ///
  /// In en, this message translates to:
  /// **'Record cheque'**
  String get chequeRecord;

  /// No description provided for @chequeNumber.
  ///
  /// In en, this message translates to:
  /// **'Cheque number'**
  String get chequeNumber;

  /// No description provided for @chequeNumberShort.
  ///
  /// In en, this message translates to:
  /// **'Cheque {number}'**
  String chequeNumberShort(String number);

  /// No description provided for @chequeNumberInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit cheque number.'**
  String get chequeNumberInvalid;

  /// No description provided for @chequeDate.
  ///
  /// In en, this message translates to:
  /// **'Cheque date'**
  String get chequeDate;

  /// No description provided for @chequeDateChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose the date on the cheque'**
  String get chequeDateChoose;

  /// No description provided for @chequeDateRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose the date on the cheque.'**
  String get chequeDateRequired;

  /// No description provided for @chequeBank.
  ///
  /// In en, this message translates to:
  /// **'Bank (optional)'**
  String get chequeBank;

  /// No description provided for @chequeBranch.
  ///
  /// In en, this message translates to:
  /// **'Branch (optional)'**
  String get chequeBranch;

  /// No description provided for @chequeStale.
  ///
  /// In en, this message translates to:
  /// **'Stale'**
  String get chequeStale;

  /// No description provided for @chequeStaleNote.
  ///
  /// In en, this message translates to:
  /// **'This cheque is more than three months old; the bank may not accept it.'**
  String get chequeStaleNote;

  /// No description provided for @chequePostDated.
  ///
  /// In en, this message translates to:
  /// **'Post-dated: the date on the cheque is still to come.'**
  String get chequePostDated;

  /// No description provided for @chequePendingNote.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the bank. Clear it once the money is in the account.'**
  String get chequePendingNote;

  /// No description provided for @chequePresentation.
  ///
  /// In en, this message translates to:
  /// **'Times presented'**
  String get chequePresentation;

  /// No description provided for @chequeClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get chequeClear;

  /// No description provided for @chequeClearHelp.
  ///
  /// In en, this message translates to:
  /// **'{customer}\'s cheque {number} for {amount} reached the account.'**
  String chequeClearHelp(String customer, String amount, String number);

  /// No description provided for @chequeCleared.
  ///
  /// In en, this message translates to:
  /// **'Cheque cleared.'**
  String get chequeCleared;

  /// No description provided for @chequeClearedOn.
  ///
  /// In en, this message translates to:
  /// **'Cleared on'**
  String get chequeClearedOn;

  /// No description provided for @chequeClearedBy.
  ///
  /// In en, this message translates to:
  /// **'Cleared by'**
  String get chequeClearedBy;

  /// No description provided for @chequeBankReference.
  ///
  /// In en, this message translates to:
  /// **'Bank reference'**
  String get chequeBankReference;

  /// No description provided for @chequeReferenceRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the bank\'s reference for the credit.'**
  String get chequeReferenceRequired;

  /// No description provided for @chequeClearanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Cleared (time {presentation})'**
  String chequeClearanceTitle(int presentation);

  /// No description provided for @chequeReturn.
  ///
  /// In en, this message translates to:
  /// **'Returned'**
  String get chequeReturn;

  /// No description provided for @chequeReturnTitle.
  ///
  /// In en, this message translates to:
  /// **'Record as returned?'**
  String get chequeReturnTitle;

  /// No description provided for @chequeReturnBody.
  ///
  /// In en, this message translates to:
  /// **'The bank sent the cheque back unpaid.'**
  String get chequeReturnBody;

  /// No description provided for @chequeReturnClearedBody.
  ///
  /// In en, this message translates to:
  /// **'The bank sent the cheque back after clearing it. Its money stops counting and anything applied from it is undone.'**
  String get chequeReturnClearedBody;

  /// No description provided for @chequeReturned.
  ///
  /// In en, this message translates to:
  /// **'Cheque recorded as returned.'**
  String get chequeReturned;

  /// No description provided for @chequeReturnedOn.
  ///
  /// In en, this message translates to:
  /// **'Returned on'**
  String get chequeReturnedOn;

  /// No description provided for @chequeReturnedTitle.
  ///
  /// In en, this message translates to:
  /// **'Returned (time {presentation})'**
  String chequeReturnedTitle(int presentation);

  /// No description provided for @chequeRepresent.
  ///
  /// In en, this message translates to:
  /// **'Present again'**
  String get chequeRepresent;

  /// No description provided for @chequeRepresented.
  ///
  /// In en, this message translates to:
  /// **'Cheque is pending again.'**
  String get chequeRepresented;

  /// No description provided for @bankAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get bankAccounts;

  /// No description provided for @bankAccount.
  ///
  /// In en, this message translates to:
  /// **'Bank account'**
  String get bankAccount;

  /// No description provided for @bankAccountsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No bank accounts yet. The owner adds them.'**
  String get bankAccountsEmpty;

  /// No description provided for @bankAccountsEmptyOwner.
  ///
  /// In en, this message translates to:
  /// **'No bank accounts yet. Add the accounts customers pay into.'**
  String get bankAccountsEmptyOwner;

  /// No description provided for @bankAdd.
  ///
  /// In en, this message translates to:
  /// **'Add account'**
  String get bankAdd;

  /// No description provided for @bankAccountName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get bankAccountName;

  /// No description provided for @bankNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a name for the account.'**
  String get bankNameRequired;

  /// No description provided for @bankLast4.
  ///
  /// In en, this message translates to:
  /// **'Last 4 digits (optional)'**
  String get bankLast4;

  /// No description provided for @bankLast4Invalid.
  ///
  /// In en, this message translates to:
  /// **'Enter exactly 4 digits.'**
  String get bankLast4Invalid;

  /// No description provided for @bankArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get bankArchive;

  /// No description provided for @bankArchiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive this account?'**
  String get bankArchiveTitle;

  /// No description provided for @bankArchiveBody.
  ///
  /// In en, this message translates to:
  /// **'No new statements can be imported into {account}. Its credits stay.'**
  String bankArchiveBody(String account);

  /// No description provided for @bankArchived.
  ///
  /// In en, this message translates to:
  /// **'Account archived.'**
  String get bankArchived;

  /// No description provided for @bankArchivedLabel.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get bankArchivedLabel;

  /// No description provided for @bankImportStatement.
  ///
  /// In en, this message translates to:
  /// **'Import statement'**
  String get bankImportStatement;

  /// No description provided for @bankImportHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose the account and the CSV statement downloaded from the bank. Each credit becomes money to give to a customer; nothing is saved until you import the checked rows.'**
  String get bankImportHelp;

  /// No description provided for @bankImportNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Add a bank account first.'**
  String get bankImportNoAccount;

  /// No description provided for @bankResultCredits.
  ///
  /// In en, this message translates to:
  /// **'Credits'**
  String get bankResultCredits;

  /// No description provided for @bankResultNeedsReview.
  ///
  /// In en, this message translates to:
  /// **'Need review'**
  String get bankResultNeedsReview;

  /// No description provided for @bankResultCheques.
  ///
  /// In en, this message translates to:
  /// **'Matched to cheques'**
  String get bankResultCheques;

  /// No description provided for @bankResultDebits.
  ///
  /// In en, this message translates to:
  /// **'Debits (ignored)'**
  String get bankResultDebits;

  /// No description provided for @bankResultSkipped.
  ///
  /// In en, this message translates to:
  /// **'Rows skipped'**
  String get bankResultSkipped;

  /// No description provided for @bankCreditsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No bank credits here.'**
  String get bankCreditsEmpty;

  /// No description provided for @bankNoCustomer.
  ///
  /// In en, this message translates to:
  /// **'No customer yet'**
  String get bankNoCustomer;

  /// No description provided for @bankTxnDate.
  ///
  /// In en, this message translates to:
  /// **'Credited on'**
  String get bankTxnDate;

  /// No description provided for @bankReviewedBy.
  ///
  /// In en, this message translates to:
  /// **'Reviewed by'**
  String get bankReviewedBy;

  /// No description provided for @bankPaymentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get bankPaymentsTitle;

  /// No description provided for @bankNeedsReviewNote.
  ///
  /// In en, this message translates to:
  /// **'This may repeat another credit: {reason}'**
  String bankNeedsReviewNote(String reason);

  /// No description provided for @bankUnassignedNote.
  ///
  /// In en, this message translates to:
  /// **'Give this money to the customer who sent it.'**
  String get bankUnassignedNote;

  /// No description provided for @bankConfirm.
  ///
  /// In en, this message translates to:
  /// **'Not a duplicate'**
  String get bankConfirm;

  /// No description provided for @bankConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep this credit?'**
  String get bankConfirmTitle;

  /// No description provided for @bankConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'It is money of its own, waiting for a customer.'**
  String get bankConfirmBody;

  /// No description provided for @bankConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Credit kept.'**
  String get bankConfirmed;

  /// No description provided for @bankMarkDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get bankMarkDuplicate;

  /// No description provided for @bankMarkedDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Marked as duplicate.'**
  String get bankMarkedDuplicate;

  /// No description provided for @bankChooseOriginal.
  ///
  /// In en, this message translates to:
  /// **'Which credit does it repeat?'**
  String get bankChooseOriginal;

  /// No description provided for @bankAssign.
  ///
  /// In en, this message translates to:
  /// **'Give to customer'**
  String get bankAssign;

  /// No description provided for @bankAssignHelp.
  ///
  /// In en, this message translates to:
  /// **'{amount} credited with reference {reference}.'**
  String bankAssignHelp(String amount, String reference);

  /// No description provided for @bankAssigned.
  ///
  /// In en, this message translates to:
  /// **'Given to the customer.'**
  String get bankAssigned;

  /// No description provided for @bankUnassign.
  ///
  /// In en, this message translates to:
  /// **'Take back'**
  String get bankUnassign;

  /// No description provided for @bankUnassignTitle.
  ///
  /// In en, this message translates to:
  /// **'Take this money back?'**
  String get bankUnassignTitle;

  /// No description provided for @bankUnassignBody.
  ///
  /// In en, this message translates to:
  /// **'It stops counting for {customer} and anything applied from it is undone.'**
  String bankUnassignBody(String customer);

  /// No description provided for @bankUnassigned.
  ///
  /// In en, this message translates to:
  /// **'Money taken back.'**
  String get bankUnassigned;

  /// No description provided for @errorDuplicatePaymentReference.
  ///
  /// In en, this message translates to:
  /// **'A claim with this reference already exists.'**
  String get errorDuplicatePaymentReference;

  /// No description provided for @errorProofLimitReached.
  ///
  /// In en, this message translates to:
  /// **'This claim already has the most screenshots allowed.'**
  String get errorProofLimitReached;

  /// No description provided for @errorInvalidClaimState.
  ///
  /// In en, this message translates to:
  /// **'This claim has changed. Refresh and try again.'**
  String get errorInvalidClaimState;

  /// No description provided for @errorInvalidPaymentState.
  ///
  /// In en, this message translates to:
  /// **'This money has changed. Refresh and try again.'**
  String get errorInvalidPaymentState;

  /// No description provided for @errorOverAllocation.
  ///
  /// In en, this message translates to:
  /// **'That is more than is left to apply, or more than an invoice\'s outstanding.'**
  String get errorOverAllocation;

  /// No description provided for @errorInvalidChequeState.
  ///
  /// In en, this message translates to:
  /// **'This cheque has changed. Refresh and try again.'**
  String get errorInvalidChequeState;

  /// No description provided for @errorDuplicateCheque.
  ///
  /// In en, this message translates to:
  /// **'This cheque is already recorded.'**
  String get errorDuplicateCheque;

  /// No description provided for @errorDuplicateBankReference.
  ///
  /// In en, this message translates to:
  /// **'This bank reference is already used.'**
  String get errorDuplicateBankReference;

  /// No description provided for @errorDuplicateBankAccount.
  ///
  /// In en, this message translates to:
  /// **'An account with this name already exists.'**
  String get errorDuplicateBankAccount;

  /// No description provided for @errorInvalidCreditState.
  ///
  /// In en, this message translates to:
  /// **'This bank credit has changed. Refresh and try again.'**
  String get errorInvalidCreditState;

  /// No description provided for @matchTitle.
  ///
  /// In en, this message translates to:
  /// **'Apply to invoices'**
  String get matchTitle;

  /// No description provided for @matchOpen.
  ///
  /// In en, this message translates to:
  /// **'Apply to invoices'**
  String get matchOpen;

  /// No description provided for @matchLeft.
  ///
  /// In en, this message translates to:
  /// **'Left to apply'**
  String get matchLeft;

  /// No description provided for @matchNotAllocatable.
  ///
  /// In en, this message translates to:
  /// **'This money can be applied once it is verified and settled (for example, once a cheque clears).'**
  String get matchNotAllocatable;

  /// No description provided for @matchAllApplied.
  ///
  /// In en, this message translates to:
  /// **'All of this money is applied.'**
  String get matchAllApplied;

  /// No description provided for @matchSuggestions.
  ///
  /// In en, this message translates to:
  /// **'Suggested invoices'**
  String get matchSuggestions;

  /// No description provided for @matchNoSuggestions.
  ///
  /// In en, this message translates to:
  /// **'No invoice stands out. Apply it by hand.'**
  String get matchNoSuggestions;

  /// No description provided for @matchStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong match'**
  String get matchStrong;

  /// No description provided for @matchWeak.
  ///
  /// In en, this message translates to:
  /// **'Weak match'**
  String get matchWeak;

  /// No description provided for @matchWeakNote.
  ///
  /// In en, this message translates to:
  /// **'Only the amount matches. Check with the customer before applying.'**
  String get matchWeakNote;

  /// No description provided for @matchRuleClaimHint.
  ///
  /// In en, this message translates to:
  /// **'Customer named this invoice'**
  String get matchRuleClaimHint;

  /// No description provided for @matchRuleInvoiceReference.
  ///
  /// In en, this message translates to:
  /// **'Reference mentions this invoice'**
  String get matchRuleInvoiceReference;

  /// No description provided for @matchRuleOldestOpen.
  ///
  /// In en, this message translates to:
  /// **'Oldest open invoice'**
  String get matchRuleOldestOpen;

  /// No description provided for @matchRuleAmountEqual.
  ///
  /// In en, this message translates to:
  /// **'Same amount'**
  String get matchRuleAmountEqual;

  /// No description provided for @matchDue.
  ///
  /// In en, this message translates to:
  /// **'due {date}'**
  String matchDue(String date);

  /// No description provided for @matchSuggested.
  ///
  /// In en, this message translates to:
  /// **'Suggested: {amount}'**
  String matchSuggested(String amount);

  /// No description provided for @matchApprove.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get matchApprove;

  /// No description provided for @matchApproveTitle.
  ///
  /// In en, this message translates to:
  /// **'Apply to this invoice?'**
  String get matchApproveTitle;

  /// No description provided for @matchApproveBody.
  ///
  /// In en, this message translates to:
  /// **'How much of this money goes to {invoice}?'**
  String matchApproveBody(String invoice);

  /// No description provided for @matchAtMost.
  ///
  /// In en, this message translates to:
  /// **'At most {amount}.'**
  String matchAtMost(String amount);

  /// No description provided for @matchApproved.
  ///
  /// In en, this message translates to:
  /// **'Applied to the invoice.'**
  String get matchApproved;

  /// No description provided for @matchReject.
  ///
  /// In en, this message translates to:
  /// **'Not this one'**
  String get matchReject;

  /// No description provided for @matchRejectTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject this suggestion?'**
  String get matchRejectTitle;

  /// No description provided for @matchRejectBody.
  ///
  /// In en, this message translates to:
  /// **'{invoice} won\'t be suggested for this money again unless something changes.'**
  String matchRejectBody(String invoice);

  /// No description provided for @matchRejected.
  ///
  /// In en, this message translates to:
  /// **'Suggestion rejected.'**
  String get matchRejected;

  /// No description provided for @matchRejectedBecause.
  ///
  /// In en, this message translates to:
  /// **'Rejected: {reason}'**
  String matchRejectedBecause(String reason);

  /// No description provided for @matchByHand.
  ///
  /// In en, this message translates to:
  /// **'Apply by hand'**
  String get matchByHand;

  /// No description provided for @matchDecisions.
  ///
  /// In en, this message translates to:
  /// **'Decisions'**
  String get matchDecisions;

  /// No description provided for @matchDecisionApproved.
  ///
  /// In en, this message translates to:
  /// **'Applied to {invoice}'**
  String matchDecisionApproved(String invoice);

  /// No description provided for @matchDecisionRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected {invoice}'**
  String matchDecisionRejected(String invoice);

  /// No description provided for @allocateHelp.
  ///
  /// In en, this message translates to:
  /// **'{customer} has {amount} to apply. Choose the invoices and how much goes to each; the rest stays for later.'**
  String allocateHelp(String customer, String amount);

  /// No description provided for @allocateOn.
  ///
  /// In en, this message translates to:
  /// **'Applied on'**
  String get allocateOn;

  /// No description provided for @allocateApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get allocateApply;

  /// No description provided for @allocateNothing.
  ///
  /// In en, this message translates to:
  /// **'Add at least one invoice.'**
  String get allocateNothing;

  /// No description provided for @allocateDone.
  ///
  /// In en, this message translates to:
  /// **'Applied to the invoices.'**
  String get allocateDone;

  /// No description provided for @allocationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing applied here.'**
  String get allocationsEmpty;

  /// No description provided for @allocationActive.
  ///
  /// In en, this message translates to:
  /// **'Applied'**
  String get allocationActive;

  /// No description provided for @allocationFrom.
  ///
  /// In en, this message translates to:
  /// **'from {number}'**
  String allocationFrom(String number);

  /// No description provided for @allocationToInvoice.
  ///
  /// In en, this message translates to:
  /// **'Invoice'**
  String get allocationToInvoice;

  /// No description provided for @allocationFromMoney.
  ///
  /// In en, this message translates to:
  /// **'Money received'**
  String get allocationFromMoney;

  /// No description provided for @allocationHow.
  ///
  /// In en, this message translates to:
  /// **'How'**
  String get allocationHow;

  /// No description provided for @allocationBy.
  ///
  /// In en, this message translates to:
  /// **'By'**
  String get allocationBy;

  /// No description provided for @allocationSourceReceipt.
  ///
  /// In en, this message translates to:
  /// **'While recording the money'**
  String get allocationSourceReceipt;

  /// No description provided for @allocationSourceManual.
  ///
  /// In en, this message translates to:
  /// **'By hand'**
  String get allocationSourceManual;

  /// No description provided for @allocationSourceMatching.
  ///
  /// In en, this message translates to:
  /// **'From a suggestion'**
  String get allocationSourceMatching;

  /// No description provided for @allocationReverse.
  ///
  /// In en, this message translates to:
  /// **'Take back'**
  String get allocationReverse;

  /// No description provided for @allocationReverseTitle.
  ///
  /// In en, this message translates to:
  /// **'Take this back?'**
  String get allocationReverseTitle;

  /// No description provided for @allocationReverseBody.
  ///
  /// In en, this message translates to:
  /// **'{invoice} becomes open again by this amount, and the money waits to be applied.'**
  String allocationReverseBody(String invoice);

  /// No description provided for @allocationReversed.
  ///
  /// In en, this message translates to:
  /// **'Taken back.'**
  String get allocationReversed;

  /// No description provided for @advancesTitle.
  ///
  /// In en, this message translates to:
  /// **'Advances'**
  String get advancesTitle;

  /// No description provided for @advancesHelp.
  ///
  /// In en, this message translates to:
  /// **'Money and credit notes a customer has that aren\'t applied to an invoice yet.'**
  String get advancesHelp;

  /// No description provided for @advancesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing waiting to be applied.'**
  String get advancesEmpty;

  /// No description provided for @advanceTypePayment.
  ///
  /// In en, this message translates to:
  /// **'Money'**
  String get advanceTypePayment;

  /// No description provided for @advanceOf.
  ///
  /// In en, this message translates to:
  /// **'of {amount}'**
  String advanceOf(String amount);

  /// No description provided for @invoicePaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get invoicePaid;

  /// No description provided for @invoicePaymentsApplied.
  ///
  /// In en, this message translates to:
  /// **'Payments applied'**
  String get invoicePaymentsApplied;

  /// No description provided for @statementCheque.
  ///
  /// In en, this message translates to:
  /// **'Cheque'**
  String get statementCheque;

  /// No description provided for @statementReceiptReversed.
  ///
  /// In en, this message translates to:
  /// **'Payment reversed'**
  String get statementReceiptReversed;

  /// No description provided for @errorInvalidAllocationState.
  ///
  /// In en, this message translates to:
  /// **'This was already taken back. Refresh to see it.'**
  String get errorInvalidAllocationState;

  /// No description provided for @voiceHelp.
  ///
  /// In en, this message translates to:
  /// **'Say or type what to do, for example “Ramesh se paanch hazaar cash mile”. Nothing happens until you check and confirm it.'**
  String get voiceHelp;

  /// No description provided for @voiceHindi.
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get voiceHindi;

  /// No description provided for @voiceEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get voiceEnglish;

  /// No description provided for @voiceTranscript.
  ///
  /// In en, this message translates to:
  /// **'What to do'**
  String get voiceTranscript;

  /// No description provided for @voiceTranscriptHint.
  ///
  /// In en, this message translates to:
  /// **'Sharma ji ko 10 carton Lux kal bhejna'**
  String get voiceTranscriptHint;

  /// No description provided for @voiceEmpty.
  ///
  /// In en, this message translates to:
  /// **'Type what to do first.'**
  String get voiceEmpty;

  /// No description provided for @voiceSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get voiceSend;

  /// No description provided for @voiceRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get voiceRecent;

  /// No description provided for @voiceStatusReceived.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get voiceStatusReceived;

  /// No description provided for @voiceStatusNeedsClarification.
  ///
  /// In en, this message translates to:
  /// **'Needs answers'**
  String get voiceStatusNeedsClarification;

  /// No description provided for @voiceStatusReady.
  ///
  /// In en, this message translates to:
  /// **'Ready to confirm'**
  String get voiceStatusReady;

  /// No description provided for @voiceStatusAnswered.
  ///
  /// In en, this message translates to:
  /// **'Answered'**
  String get voiceStatusAnswered;

  /// No description provided for @voiceStatusNeedsSplit.
  ///
  /// In en, this message translates to:
  /// **'Too many things'**
  String get voiceStatusNeedsSplit;

  /// No description provided for @voiceStatusUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Not supported'**
  String get voiceStatusUnsupported;

  /// No description provided for @voiceStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get voiceStatusFailed;

  /// No description provided for @voiceStatusExecuted.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get voiceStatusExecuted;

  /// No description provided for @voiceStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get voiceStatusCancelled;

  /// No description provided for @voiceStatusExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get voiceStatusExpired;

  /// No description provided for @voiceIntentCreateOrder.
  ///
  /// In en, this message translates to:
  /// **'New order'**
  String get voiceIntentCreateOrder;

  /// No description provided for @voiceIntentCreateDispatch.
  ///
  /// In en, this message translates to:
  /// **'Send goods'**
  String get voiceIntentCreateDispatch;

  /// No description provided for @voiceIntentCashReceipt.
  ///
  /// In en, this message translates to:
  /// **'Cash received'**
  String get voiceIntentCashReceipt;

  /// No description provided for @voiceIntentPaymentClaim.
  ///
  /// In en, this message translates to:
  /// **'Payment claim'**
  String get voiceIntentPaymentClaim;

  /// No description provided for @voiceIntentUnknown.
  ///
  /// In en, this message translates to:
  /// **'Voice command'**
  String get voiceIntentUnknown;

  /// No description provided for @voiceEffectOrder.
  ///
  /// In en, this message translates to:
  /// **'Confirming creates a draft order. You can still edit it before confirming the order.'**
  String get voiceEffectOrder;

  /// No description provided for @voiceEffectDispatch.
  ///
  /// In en, this message translates to:
  /// **'Confirming creates a draft dispatch. Stock moves only when the dispatch is confirmed.'**
  String get voiceEffectDispatch;

  /// No description provided for @voiceEffectCash.
  ///
  /// In en, this message translates to:
  /// **'Confirming records this cash as received from the customer.'**
  String get voiceEffectCash;

  /// No description provided for @voiceEffectClaim.
  ///
  /// In en, this message translates to:
  /// **'Confirming records the customer\'s claim. It is not money received.'**
  String get voiceEffectClaim;

  /// No description provided for @voiceEffectOther.
  ///
  /// In en, this message translates to:
  /// **'Confirming does this: {action}.'**
  String voiceEffectOther(String action);

  /// No description provided for @voiceNothingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing has happened yet.'**
  String get voiceNothingYet;

  /// No description provided for @voiceAnswerFirst.
  ///
  /// In en, this message translates to:
  /// **'Answer the questions below first.'**
  String get voiceAnswerFirst;

  /// No description provided for @voiceOpenItems.
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get voiceOpenItems;

  /// No description provided for @voiceHeard.
  ///
  /// In en, this message translates to:
  /// **'Heard “{words}”'**
  String voiceHeard(String words);

  /// No description provided for @voiceReasonMultiple.
  ///
  /// In en, this message translates to:
  /// **'More than one match'**
  String get voiceReasonMultiple;

  /// No description provided for @voiceReasonNotFound.
  ///
  /// In en, this message translates to:
  /// **'Not found'**
  String get voiceReasonNotFound;

  /// No description provided for @voiceReasonMissing.
  ///
  /// In en, this message translates to:
  /// **'Not said'**
  String get voiceReasonMissing;

  /// No description provided for @voiceReasonConfirmUnit.
  ///
  /// In en, this message translates to:
  /// **'Confirm the unit'**
  String get voiceReasonConfirmUnit;

  /// No description provided for @voiceRestate.
  ///
  /// In en, this message translates to:
  /// **'This can\'t be fixed here. Cancel and say it again, or enter it by hand.'**
  String get voiceRestate;

  /// No description provided for @voiceRestateItems.
  ///
  /// In en, this message translates to:
  /// **'No items were heard. Edit the words to add them (for example “10 kg rice”) and send again.'**
  String get voiceRestateItems;

  /// No description provided for @voiceNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No match found in your records.'**
  String get voiceNoMatch;

  /// No description provided for @voiceAddCustomer.
  ///
  /// In en, this message translates to:
  /// **'Add this customer'**
  String get voiceAddCustomer;

  /// No description provided for @voiceAddProduct.
  ///
  /// In en, this message translates to:
  /// **'Add this product'**
  String get voiceAddProduct;

  /// No description provided for @voiceNotInListCustomer.
  ///
  /// In en, this message translates to:
  /// **'Not in the list? Add the customer'**
  String get voiceNotInListCustomer;

  /// No description provided for @voiceNotInListProduct.
  ///
  /// In en, this message translates to:
  /// **'Not in the list? Add the product'**
  String get voiceNotInListProduct;

  /// No description provided for @voiceAdded.
  ///
  /// In en, this message translates to:
  /// **'Added {name}. Read the command again so it uses it.'**
  String voiceAdded(String name);

  /// No description provided for @voiceReadAgain.
  ///
  /// In en, this message translates to:
  /// **'Read again'**
  String get voiceReadAgain;

  /// No description provided for @voiceAskToAdd.
  ///
  /// In en, this message translates to:
  /// **'Ask the owner to add it, then send the command again.'**
  String get voiceAskToAdd;

  /// No description provided for @voiceAnswer.
  ///
  /// In en, this message translates to:
  /// **'Save answers'**
  String get voiceAnswer;

  /// No description provided for @voiceConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get voiceConfirm;

  /// No description provided for @voiceCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel command'**
  String get voiceCancel;

  /// No description provided for @voiceKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get voiceKeep;

  /// No description provided for @voiceCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this command?'**
  String get voiceCancelTitle;

  /// No description provided for @voiceCancelBody.
  ///
  /// In en, this message translates to:
  /// **'Nothing will be created.'**
  String get voiceCancelBody;

  /// No description provided for @voiceCancelled.
  ///
  /// In en, this message translates to:
  /// **'Command cancelled.'**
  String get voiceCancelled;

  /// No description provided for @voiceCancelledNote.
  ///
  /// In en, this message translates to:
  /// **'This command was cancelled. Nothing was created.'**
  String get voiceCancelledNote;

  /// No description provided for @voiceReading.
  ///
  /// In en, this message translates to:
  /// **'Understanding what you said…'**
  String get voiceReading;

  /// No description provided for @voiceCheckAgain.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get voiceCheckAgain;

  /// No description provided for @voiceExpires.
  ///
  /// In en, this message translates to:
  /// **'Confirm before {time}.'**
  String voiceExpires(String time);

  /// No description provided for @voiceProposalChanged.
  ///
  /// In en, this message translates to:
  /// **'The proposal changed. Here is the latest one.'**
  String get voiceProposalChanged;

  /// No description provided for @voiceDone.
  ///
  /// In en, this message translates to:
  /// **'Done. Here is what was created.'**
  String get voiceDone;

  /// No description provided for @voiceCreated.
  ///
  /// In en, this message translates to:
  /// **'Created by this command'**
  String get voiceCreated;

  /// No description provided for @voiceAnswerTitle.
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get voiceAnswerTitle;

  /// No description provided for @voiceNoAnswer.
  ///
  /// In en, this message translates to:
  /// **'The answer couldn\'t be read. Try again later.'**
  String get voiceNoAnswer;

  /// No description provided for @voiceSplit.
  ///
  /// In en, this message translates to:
  /// **'That was more than one thing. Say one thing at a time.'**
  String get voiceSplit;

  /// No description provided for @voiceUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This can\'t be done by voice yet.'**
  String get voiceUnsupported;

  /// No description provided for @voiceExpired.
  ///
  /// In en, this message translates to:
  /// **'This command waited too long and expired. Nothing was created.'**
  String get voiceExpired;

  /// No description provided for @voiceFailed.
  ///
  /// In en, this message translates to:
  /// **'This command couldn\'t be understood. Nothing was created.'**
  String get voiceFailed;

  /// No description provided for @voiceEditResend.
  ///
  /// In en, this message translates to:
  /// **'Edit and send again'**
  String get voiceEditResend;

  /// No description provided for @voiceOrByHand.
  ///
  /// In en, this message translates to:
  /// **'Or enter it by hand from the menu.'**
  String get voiceOrByHand;

  /// No description provided for @errorInvalidVoiceState.
  ///
  /// In en, this message translates to:
  /// **'This command has already moved on. Refresh to see where it is.'**
  String get errorInvalidVoiceState;

  /// No description provided for @speechSpeak.
  ///
  /// In en, this message translates to:
  /// **'Speak'**
  String get speechSpeak;

  /// No description provided for @speechDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get speechDiscard;

  /// No description provided for @speechListening.
  ///
  /// In en, this message translates to:
  /// **'Listening… {seconds} s. Tap Done when you finish.'**
  String speechListening(int seconds);

  /// No description provided for @speechTranscribing.
  ///
  /// In en, this message translates to:
  /// **'Writing down what you said, on this phone…'**
  String get speechTranscribing;

  /// No description provided for @speechPreparing.
  ///
  /// In en, this message translates to:
  /// **'Getting speech ready…'**
  String get speechPreparing;

  /// No description provided for @speechTooShort.
  ///
  /// In en, this message translates to:
  /// **'That was too short. Speak a little longer and try again.'**
  String get speechTooShort;

  /// No description provided for @speechNothingHeard.
  ///
  /// In en, this message translates to:
  /// **'Nothing was heard. Try again closer to the phone, or type instead.'**
  String get speechNothingHeard;

  /// No description provided for @speechFailed.
  ///
  /// In en, this message translates to:
  /// **'Speech couldn\'t be turned into text. Try again or type instead.'**
  String get speechFailed;

  /// No description provided for @speechUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Speaking isn\'t available on this phone. Type what to do instead.'**
  String get speechUnsupported;

  /// No description provided for @speechMicTitle.
  ///
  /// In en, this message translates to:
  /// **'Use the microphone?'**
  String get speechMicTitle;

  /// No description provided for @speechMicBody.
  ///
  /// In en, this message translates to:
  /// **'DispatchPay listens only while you speak a command. Your voice is turned into text on this phone. The recording is not sent anywhere and is not kept.'**
  String get speechMicBody;

  /// No description provided for @speechContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get speechContinue;

  /// No description provided for @speechNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get speechNotNow;

  /// No description provided for @speechMicBlocked.
  ///
  /// In en, this message translates to:
  /// **'The microphone is off for DispatchPay. Turn it on in Settings to speak commands, or type them instead.'**
  String get speechMicBlocked;

  /// No description provided for @speechOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get speechOpenSettings;

  /// No description provided for @speechDownloadTitle.
  ///
  /// In en, this message translates to:
  /// **'Download speech once?'**
  String get speechDownloadTitle;

  /// No description provided for @speechDownloadBody.
  ///
  /// In en, this message translates to:
  /// **'Speaking needs a one-time download of {size}. After that, speech works on this phone without internet.'**
  String speechDownloadBody(String size);

  /// No description provided for @speechMobileData.
  ///
  /// In en, this message translates to:
  /// **'You are on mobile data. Use Wi-Fi if you can.'**
  String get speechMobileData;

  /// No description provided for @speechDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get speechDownload;

  /// No description provided for @speechDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading speech… {percent}%'**
  String speechDownloading(int percent);

  /// No description provided for @speechDamaged.
  ///
  /// In en, this message translates to:
  /// **'The download was damaged, so it was deleted. Try again.'**
  String get speechDamaged;

  /// No description provided for @speechDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'The download stopped. Try again; it continues where it left off.'**
  String get speechDownloadFailed;

  /// No description provided for @speechStoppedInBackground.
  ///
  /// In en, this message translates to:
  /// **'Recording stopped because you left the app. Nothing was kept.'**
  String get speechStoppedInBackground;

  /// No description provided for @speechSettings.
  ///
  /// In en, this message translates to:
  /// **'Speech settings'**
  String get speechSettings;

  /// No description provided for @speechModelsHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose how speech is turned into text. More accurate choices are bigger downloads and take longer. Everything runs on this phone.'**
  String get speechModelsHelp;

  /// No description provided for @speechModelFast.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get speechModelFast;

  /// No description provided for @speechModelBalanced.
  ///
  /// In en, this message translates to:
  /// **'Balanced'**
  String get speechModelBalanced;

  /// No description provided for @speechModelAccurate.
  ///
  /// In en, this message translates to:
  /// **'Most accurate'**
  String get speechModelAccurate;

  /// No description provided for @speechMegabytes.
  ///
  /// In en, this message translates to:
  /// **'{count} MB'**
  String speechMegabytes(int count);

  /// No description provided for @speechDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get speechDownloaded;

  /// No description provided for @speechDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete download'**
  String get speechDelete;

  /// No description provided for @speechDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted.'**
  String get speechDeleted;

  /// No description provided for @invoicePricePendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Waiting for prices'**
  String get invoicePricePendingTitle;

  /// No description provided for @invoicePricePendingBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 line has no price yet} other{{count} lines have no price yet}}. Nothing is owed on this invoice until every line is priced.'**
  String invoicePricePendingBody(int count);

  /// No description provided for @invoiceAddPrices.
  ///
  /// In en, this message translates to:
  /// **'Add prices'**
  String get invoiceAddPrices;

  /// No description provided for @invoiceLineNoPrice.
  ///
  /// In en, this message translates to:
  /// **'No price yet'**
  String get invoiceLineNoPrice;

  /// No description provided for @invoiceLineQuantityPrice.
  ///
  /// In en, this message translates to:
  /// **'{quantity} {unit} × {price}'**
  String invoiceLineQuantityPrice(String quantity, String unit, String price);

  /// No description provided for @invoiceLineRates.
  ///
  /// In en, this message translates to:
  /// **'Discount {discount}% · Tax {tax}%'**
  String invoiceLineRates(String discount, String tax);

  /// No description provided for @invoicePriceTitle.
  ///
  /// In en, this message translates to:
  /// **'Add prices'**
  String get invoicePriceTitle;

  /// No description provided for @invoicePriceHelp.
  ///
  /// In en, this message translates to:
  /// **'Prices are per each line\'s unit. Once every line has a price the invoice is owed; after that it changes only through credit notes and adjustments.'**
  String get invoicePriceHelp;

  /// No description provided for @invoicePriceRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a price'**
  String get invoicePriceRequired;

  /// No description provided for @invoicePriceSave.
  ///
  /// In en, this message translates to:
  /// **'Save prices'**
  String get invoicePriceSave;

  /// No description provided for @invoicePricesSaved.
  ///
  /// In en, this message translates to:
  /// **'Prices saved'**
  String get invoicePricesSaved;

  /// No description provided for @invoiceNowOwed.
  ///
  /// In en, this message translates to:
  /// **'Invoice {number} is priced and now owed'**
  String invoiceNowOwed(String number);

  /// No description provided for @invoiceTotalZero.
  ///
  /// In en, this message translates to:
  /// **'The total can\'t be zero'**
  String get invoiceTotalZero;

  /// No description provided for @invoiceNew.
  ///
  /// In en, this message translates to:
  /// **'New invoice'**
  String get invoiceNew;

  /// No description provided for @invoiceIssueHelp.
  ///
  /// In en, this message translates to:
  /// **'Numbered like dispatch invoices. A line without a price takes the product\'s price; if the product has none, the invoice waits for prices.'**
  String get invoiceIssueHelp;

  /// No description provided for @invoiceIssue.
  ///
  /// In en, this message translates to:
  /// **'Issue invoice'**
  String get invoiceIssue;

  /// No description provided for @invoiceIssued.
  ///
  /// In en, this message translates to:
  /// **'Invoice {number} issued'**
  String invoiceIssued(String number);

  /// No description provided for @invoiceDueFromTerms.
  ///
  /// In en, this message translates to:
  /// **'From payment terms'**
  String get invoiceDueFromTerms;

  /// No description provided for @invoiceDueBeforeDate.
  ///
  /// In en, this message translates to:
  /// **'The due date can\'t be before the invoice date'**
  String get invoiceDueBeforeDate;

  /// No description provided for @invoiceFromDispatch.
  ///
  /// In en, this message translates to:
  /// **'Invoiced automatically when the dispatch was confirmed.'**
  String get invoiceFromDispatch;

  /// No description provided for @creditSourceReturn.
  ///
  /// In en, this message translates to:
  /// **'Built from a return'**
  String get creditSourceReturn;

  /// No description provided for @creditReturnedGoods.
  ///
  /// In en, this message translates to:
  /// **'Returned goods'**
  String get creditReturnedGoods;

  /// No description provided for @creditReprice.
  ///
  /// In en, this message translates to:
  /// **'Change prices'**
  String get creditReprice;

  /// No description provided for @creditRepriceHelp.
  ///
  /// In en, this message translates to:
  /// **'Each returned item is priced from its invoice line. Change a price here until the credit note is approved; the amount follows.'**
  String get creditRepriceHelp;

  /// No description provided for @creditRepriced.
  ///
  /// In en, this message translates to:
  /// **'Prices changed'**
  String get creditRepriced;

  /// No description provided for @returnCreditNoteBuilt.
  ///
  /// In en, this message translates to:
  /// **'A credit note was built for these goods'**
  String get returnCreditNoteBuilt;

  /// No description provided for @inspectCreditNoteAuto.
  ///
  /// In en, this message translates to:
  /// **'A credit note for the returned goods is built from the invoice prices when you save, and waits for approval.'**
  String get inspectCreditNoteAuto;

  /// No description provided for @notificationsAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get notificationsAll;

  /// No description provided for @notificationsUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get notificationsUnread;

  /// No description provided for @notificationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notifications.'**
  String get notificationsEmpty;

  /// No description provided for @notificationsUnreadEmpty.
  ///
  /// In en, this message translates to:
  /// **'No unread notifications.'**
  String get notificationsUnreadEmpty;

  /// No description provided for @notificationsMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notificationsMarkAllRead;

  /// No description provided for @notificationsMarkedAll.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing was unread} =1{1 notification marked read} other{{count} notifications marked read}}'**
  String notificationsMarkedAll(int count);

  /// No description provided for @notificationsUnreadTooltip.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 unread notification} other{{count} unread notifications}}'**
  String notificationsUnreadTooltip(int count);

  /// No description provided for @reportsAsOf.
  ///
  /// In en, this message translates to:
  /// **'As of {date}'**
  String reportsAsOf(String date);

  /// No description provided for @reportsAsOfToday.
  ///
  /// In en, this message translates to:
  /// **'As of today'**
  String get reportsAsOfToday;

  /// No description provided for @reportsToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get reportsToday;

  /// No description provided for @reportSummaryTab.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get reportSummaryTab;

  /// No description provided for @reportAgingTab.
  ///
  /// In en, this message translates to:
  /// **'Aging'**
  String get reportAgingTab;

  /// No description provided for @reportNearExpiryTab.
  ///
  /// In en, this message translates to:
  /// **'Near expiry'**
  String get reportNearExpiryTab;

  /// No description provided for @nearExpiryDefaultDays.
  ///
  /// In en, this message translates to:
  /// **'Days from settings'**
  String get nearExpiryDefaultDays;

  /// No description provided for @nearExpiryWithin.
  ///
  /// In en, this message translates to:
  /// **'Within {days} days'**
  String nearExpiryWithin(int days);

  /// No description provided for @nearExpiryExpiredBatches.
  ///
  /// In en, this message translates to:
  /// **'Expired batches'**
  String get nearExpiryExpiredBatches;

  /// No description provided for @nearExpirySoonBatches.
  ///
  /// In en, this message translates to:
  /// **'Expiring soon'**
  String get nearExpirySoonBatches;

  /// No description provided for @nearExpiryExpiredValue.
  ///
  /// In en, this message translates to:
  /// **'Expired value'**
  String get nearExpiryExpiredValue;

  /// No description provided for @nearExpirySoonValue.
  ///
  /// In en, this message translates to:
  /// **'Expiring soon value'**
  String get nearExpirySoonValue;

  /// No description provided for @nearExpiryHelp.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Batches in stock that have expired or expire that day.} =1{Batches in stock that have expired or expire within 1 day.} other{Batches in stock that have expired or expire within {days} days.}}'**
  String nearExpiryHelp(int days);

  /// No description provided for @nearExpiryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No batches to worry about.'**
  String get nearExpiryEmpty;

  /// No description provided for @exportsNearExpiryHelp.
  ///
  /// In en, this message translates to:
  /// **'Uses the expiry warning days from settings, for all your godowns.'**
  String get exportsNearExpiryHelp;

  /// No description provided for @reportUnmatchedTab.
  ///
  /// In en, this message translates to:
  /// **'Unmatched money'**
  String get reportUnmatchedTab;

  /// No description provided for @reportSummaryHelp.
  ///
  /// In en, this message translates to:
  /// **'What customers owe at the end of the day. Invoices still waiting for prices are left out.'**
  String get reportSummaryHelp;

  /// No description provided for @reportTotalOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Total owed'**
  String get reportTotalOutstanding;

  /// No description provided for @reportOverdueAmount.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get reportOverdueAmount;

  /// No description provided for @reportOpenInvoices.
  ///
  /// In en, this message translates to:
  /// **'Open invoices'**
  String get reportOpenInvoices;

  /// No description provided for @reportOverdueInvoices.
  ///
  /// In en, this message translates to:
  /// **'Overdue invoices'**
  String get reportOverdueInvoices;

  /// No description provided for @reportCustomersOwing.
  ///
  /// In en, this message translates to:
  /// **'Customers who owe'**
  String get reportCustomersOwing;

  /// No description provided for @agingNotDue.
  ///
  /// In en, this message translates to:
  /// **'Not due'**
  String get agingNotDue;

  /// No description provided for @aging1To30.
  ///
  /// In en, this message translates to:
  /// **'1–30 days late'**
  String get aging1To30;

  /// No description provided for @aging31To60.
  ///
  /// In en, this message translates to:
  /// **'31–60 days late'**
  String get aging31To60;

  /// No description provided for @aging61To90.
  ///
  /// In en, this message translates to:
  /// **'61–90 days late'**
  String get aging61To90;

  /// No description provided for @agingOver90.
  ///
  /// In en, this message translates to:
  /// **'Over 90 days late'**
  String get agingOver90;

  /// No description provided for @agingAllCustomers.
  ///
  /// In en, this message translates to:
  /// **'All customers'**
  String get agingAllCustomers;

  /// No description provided for @agingOpenInvoices.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 open invoice} other{{count} open invoices}}'**
  String agingOpenInvoices(int count);

  /// No description provided for @agingEmpty.
  ///
  /// In en, this message translates to:
  /// **'No customer owes anything.'**
  String get agingEmpty;

  /// No description provided for @unmatchedHelp.
  ///
  /// In en, this message translates to:
  /// **'Money received or claimed that is not yet matched to invoices.'**
  String get unmatchedHelp;

  /// No description provided for @unmatchedPayments.
  ///
  /// In en, this message translates to:
  /// **'Payments not yet applied'**
  String get unmatchedPayments;

  /// No description provided for @unmatchedBankCredits.
  ///
  /// In en, this message translates to:
  /// **'Bank credits without a customer'**
  String get unmatchedBankCredits;

  /// No description provided for @unmatchedClaims.
  ///
  /// In en, this message translates to:
  /// **'Open payment claims'**
  String get unmatchedClaims;

  /// No description provided for @unmatchedNone.
  ///
  /// In en, this message translates to:
  /// **'None.'**
  String get unmatchedNone;

  /// No description provided for @unmatchedUnappliedOf.
  ///
  /// In en, this message translates to:
  /// **'{unapplied} of {amount} not applied'**
  String unmatchedUnappliedOf(String unapplied, String amount);

  /// No description provided for @reportExport.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get reportExport;

  /// No description provided for @exportsHelp.
  ///
  /// In en, this message translates to:
  /// **'Spreadsheet files of a report, made in the background. Each file is kept 7 days.'**
  String get exportsHelp;

  /// No description provided for @exportsReport.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get exportsReport;

  /// No description provided for @exportsCreate.
  ///
  /// In en, this message translates to:
  /// **'Create export'**
  String get exportsCreate;

  /// No description provided for @exportsStarted.
  ///
  /// In en, this message translates to:
  /// **'Export started'**
  String get exportsStarted;

  /// No description provided for @exportsRecent.
  ///
  /// In en, this message translates to:
  /// **'Exports from this phone'**
  String get exportsRecent;

  /// No description provided for @exportsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No exports yet.'**
  String get exportsEmpty;

  /// No description provided for @exportStatusQueued.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get exportStatusQueued;

  /// No description provided for @exportStatusRunning.
  ///
  /// In en, this message translates to:
  /// **'Being made'**
  String get exportStatusRunning;

  /// No description provided for @exportStatusReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get exportStatusReady;

  /// No description provided for @exportStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get exportStatusFailed;

  /// No description provided for @exportStatusExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get exportStatusExpired;

  /// No description provided for @exportDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get exportDownload;

  /// No description provided for @exportRows.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row} other{{count} rows}}'**
  String exportRows(int count);

  /// No description provided for @exportKept.
  ///
  /// In en, this message translates to:
  /// **'Kept until'**
  String get exportKept;

  /// No description provided for @exportWorking.
  ///
  /// In en, this message translates to:
  /// **'The file is being made. This page updates by itself.'**
  String get exportWorking;

  /// No description provided for @exportExpiredHelp.
  ///
  /// In en, this message translates to:
  /// **'The file is no longer kept. Export the report again.'**
  String get exportExpiredHelp;

  /// No description provided for @exportFailedAccess.
  ///
  /// In en, this message translates to:
  /// **'No file was made: you can no longer export reports.'**
  String get exportFailedAccess;

  /// No description provided for @exportFailedHelp.
  ///
  /// In en, this message translates to:
  /// **'The file could not be made.'**
  String get exportFailedHelp;

  /// No description provided for @exportAgain.
  ///
  /// In en, this message translates to:
  /// **'Export again'**
  String get exportAgain;

  /// No description provided for @exportOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'The file couldn\'t be opened.'**
  String get exportOpenFailed;

  /// No description provided for @reportsAsOfLabel.
  ///
  /// In en, this message translates to:
  /// **'As of'**
  String get reportsAsOfLabel;

  /// No description provided for @exportFile.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get exportFile;

  /// No description provided for @remindersHelp.
  ///
  /// In en, this message translates to:
  /// **'Reminders go by SMS only to customers who agreed to them. Record a customer\'s agreement on their page.'**
  String get remindersHelp;

  /// No description provided for @remindersQuietHours.
  ///
  /// In en, this message translates to:
  /// **'Quiet hours'**
  String get remindersQuietHours;

  /// No description provided for @remindersQuietBetween.
  ///
  /// In en, this message translates to:
  /// **'No reminders from {start} to {end}'**
  String remindersQuietBetween(String start, String end);

  /// No description provided for @remindersNoQuiet.
  ///
  /// In en, this message translates to:
  /// **'No quiet hours: reminders can go at any time'**
  String get remindersNoQuiet;

  /// No description provided for @remindersQuietHelp.
  ///
  /// In en, this message translates to:
  /// **'Reminders due in quiet hours wait until they end. A customer gets at most one SMS a day.'**
  String get remindersQuietHelp;

  /// No description provided for @remindersRules.
  ///
  /// In en, this message translates to:
  /// **'Rules'**
  String get remindersRules;

  /// No description provided for @remindersRuleNew.
  ///
  /// In en, this message translates to:
  /// **'New rule'**
  String get remindersRuleNew;

  /// No description provided for @remindersRulesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No rules yet. Add one to start sending reminders.'**
  String get remindersRulesEmpty;

  /// No description provided for @remindersRuleOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get remindersRuleOn;

  /// No description provided for @remindersRuleOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get remindersRuleOff;

  /// No description provided for @remindersMinAmount.
  ///
  /// In en, this message translates to:
  /// **'Only when {amount} or more is owed'**
  String remindersMinAmount(String amount);

  /// No description provided for @reminderOnDueDate.
  ///
  /// In en, this message translates to:
  /// **'on the due date'**
  String get reminderOnDueDate;

  /// No description provided for @reminderDaysBefore.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day before} other{{count} days before}}'**
  String reminderDaysBefore(int count);

  /// No description provided for @reminderDaysAfter.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day after} other{{count} days after}}'**
  String reminderDaysAfter(int count);

  /// No description provided for @quietHoursOn.
  ///
  /// In en, this message translates to:
  /// **'Keep quiet hours'**
  String get quietHoursOn;

  /// No description provided for @quietHoursFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get quietHoursFrom;

  /// No description provided for @quietHoursUntil.
  ///
  /// In en, this message translates to:
  /// **'Until'**
  String get quietHoursUntil;

  /// No description provided for @quietHoursSameTime.
  ///
  /// In en, this message translates to:
  /// **'Pick two different times, or turn quiet hours off.'**
  String get quietHoursSameTime;

  /// No description provided for @reminderRuleNew.
  ///
  /// In en, this message translates to:
  /// **'New reminder rule'**
  String get reminderRuleNew;

  /// No description provided for @reminderRuleEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit reminder rule'**
  String get reminderRuleEdit;

  /// No description provided for @reminderRuleName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get reminderRuleName;

  /// No description provided for @reminderRuleOffsets.
  ///
  /// In en, this message translates to:
  /// **'Days from the due date'**
  String get reminderRuleOffsets;

  /// No description provided for @reminderRuleOffsetsHelp.
  ///
  /// In en, this message translates to:
  /// **'Up to 10, separated by commas. Use minus for days before the due date, like -3, 0, 7, 15.'**
  String get reminderRuleOffsetsHelp;

  /// No description provided for @reminderRuleOffsetsInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter 1 to 10 whole days from -30 to 365, separated by commas.'**
  String get reminderRuleOffsetsInvalid;

  /// No description provided for @reminderRuleTemplate.
  ///
  /// In en, this message translates to:
  /// **'SMS template ID'**
  String get reminderRuleTemplate;

  /// No description provided for @reminderRuleTemplateHelp.
  ///
  /// In en, this message translates to:
  /// **'The DLT-registered template ID from your SMS provider. The message can use customer, amount, invoice, dueDate and business.'**
  String get reminderRuleTemplateHelp;

  /// No description provided for @reminderRuleTemplateInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use only letters, digits, dot, underscore and hyphen.'**
  String get reminderRuleTemplateInvalid;

  /// No description provided for @reminderRuleMinAmount.
  ///
  /// In en, this message translates to:
  /// **'Minimum amount owed'**
  String get reminderRuleMinAmount;

  /// No description provided for @reminderRuleMinAmountHelp.
  ///
  /// In en, this message translates to:
  /// **'No reminder goes when less is owed. Leave blank for any amount.'**
  String get reminderRuleMinAmountHelp;

  /// No description provided for @reminderRuleActive.
  ///
  /// In en, this message translates to:
  /// **'Send reminders for this rule'**
  String get reminderRuleActive;

  /// No description provided for @reminderRuleSendsAs.
  ///
  /// In en, this message translates to:
  /// **'Once you save, reminders for this rule go out in your name while you may send reminders.'**
  String get reminderRuleSendsAs;

  /// No description provided for @reminderRuleSaved.
  ///
  /// In en, this message translates to:
  /// **'Rule saved'**
  String get reminderRuleSaved;

  /// No description provided for @deliveriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminder messages'**
  String get deliveriesTitle;

  /// No description provided for @deliveriesHelp.
  ///
  /// In en, this message translates to:
  /// **'What was sent, what is waiting and what was skipped'**
  String get deliveriesHelp;

  /// No description provided for @deliveriesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No reminder messages.'**
  String get deliveriesEmpty;

  /// No description provided for @deliveryStatusPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get deliveryStatusPlanned;

  /// No description provided for @deliveryStatusHeld.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get deliveryStatusHeld;

  /// No description provided for @deliveryStatusSending.
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get deliveryStatusSending;

  /// No description provided for @deliveryStatusRetrying.
  ///
  /// In en, this message translates to:
  /// **'Trying again'**
  String get deliveryStatusRetrying;

  /// No description provided for @deliveryStatusSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get deliveryStatusSent;

  /// No description provided for @deliveryStatusDead.
  ///
  /// In en, this message translates to:
  /// **'Not delivered'**
  String get deliveryStatusDead;

  /// No description provided for @deliveryStatusSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get deliveryStatusSkipped;

  /// No description provided for @deliveryReasonQuietHours.
  ///
  /// In en, this message translates to:
  /// **'Waiting for quiet hours to end'**
  String get deliveryReasonQuietHours;

  /// No description provided for @deliveryReasonDailyLimit.
  ///
  /// In en, this message translates to:
  /// **'This customer already got an SMS today'**
  String get deliveryReasonDailyLimit;

  /// No description provided for @deliveryReasonRuleOff.
  ///
  /// In en, this message translates to:
  /// **'The rule is off'**
  String get deliveryReasonRuleOff;

  /// No description provided for @deliveryReasonNoPermission.
  ///
  /// In en, this message translates to:
  /// **'Whoever last saved the rule can no longer send reminders'**
  String get deliveryReasonNoPermission;

  /// No description provided for @deliveryReasonInvoiceClosed.
  ///
  /// In en, this message translates to:
  /// **'The invoice is no longer open'**
  String get deliveryReasonInvoiceClosed;

  /// No description provided for @deliveryReasonPaid.
  ///
  /// In en, this message translates to:
  /// **'Already paid'**
  String get deliveryReasonPaid;

  /// No description provided for @deliveryReasonBelowMinimum.
  ///
  /// In en, this message translates to:
  /// **'Owes less than the rule\'s minimum'**
  String get deliveryReasonBelowMinimum;

  /// No description provided for @deliveryReasonNoConsent.
  ///
  /// In en, this message translates to:
  /// **'The customer hasn\'t agreed to SMS reminders'**
  String get deliveryReasonNoConsent;

  /// No description provided for @deliveryReasonNoPhone.
  ///
  /// In en, this message translates to:
  /// **'The customer has no phone number'**
  String get deliveryReasonNoPhone;

  /// No description provided for @deliveryReasonInvalidPhone.
  ///
  /// In en, this message translates to:
  /// **'The phone number isn\'t a valid Indian mobile number'**
  String get deliveryReasonInvalidPhone;

  /// No description provided for @deliveryAttemptRetryable.
  ///
  /// In en, this message translates to:
  /// **'Failed, will try again'**
  String get deliveryAttemptRetryable;

  /// No description provided for @deliveryAttemptFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get deliveryAttemptFailed;

  /// No description provided for @deliveryPlannedFor.
  ///
  /// In en, this message translates to:
  /// **'For'**
  String get deliveryPlannedFor;

  /// No description provided for @deliverySentAt.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get deliverySentAt;

  /// No description provided for @deliveryNextTry.
  ///
  /// In en, this message translates to:
  /// **'Next try'**
  String get deliveryNextTry;

  /// No description provided for @deliveryProviderStatus.
  ///
  /// In en, this message translates to:
  /// **'Provider status'**
  String get deliveryProviderStatus;

  /// No description provided for @deliveryError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get deliveryError;

  /// No description provided for @deliveryAttempts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No attempts yet} =1{1 attempt} other{{count} attempts}}'**
  String deliveryAttempts(int count);

  /// No description provided for @consentTitle.
  ///
  /// In en, this message translates to:
  /// **'SMS reminders'**
  String get consentTitle;

  /// No description provided for @consentNone.
  ///
  /// In en, this message translates to:
  /// **'Not asked yet: no reminders are sent'**
  String get consentNone;

  /// No description provided for @consentOptedIn.
  ///
  /// In en, this message translates to:
  /// **'Agreed to SMS reminders'**
  String get consentOptedIn;

  /// No description provided for @consentOptedOut.
  ///
  /// In en, this message translates to:
  /// **'Said no: no reminders are sent'**
  String get consentOptedOut;

  /// No description provided for @consentSourceVerbal.
  ///
  /// In en, this message translates to:
  /// **'Told us'**
  String get consentSourceVerbal;

  /// No description provided for @consentSourceWritten.
  ///
  /// In en, this message translates to:
  /// **'In writing'**
  String get consentSourceWritten;

  /// No description provided for @consentSourceApp.
  ///
  /// In en, this message translates to:
  /// **'In the app'**
  String get consentSourceApp;

  /// No description provided for @consentNoPhone.
  ///
  /// In en, this message translates to:
  /// **'This customer has no phone number, so no SMS can go to them.'**
  String get consentNoPhone;

  /// No description provided for @consentOptIn.
  ///
  /// In en, this message translates to:
  /// **'Customer agreed'**
  String get consentOptIn;

  /// No description provided for @consentOptOut.
  ///
  /// In en, this message translates to:
  /// **'Stop reminders'**
  String get consentOptOut;

  /// No description provided for @consentOptInTitle.
  ///
  /// In en, this message translates to:
  /// **'Customer agreed to SMS reminders'**
  String get consentOptInTitle;

  /// No description provided for @consentHow.
  ///
  /// In en, this message translates to:
  /// **'How did they agree?'**
  String get consentHow;

  /// No description provided for @consentOptOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop SMS reminders?'**
  String get consentOptOutTitle;

  /// No description provided for @consentOptOutBody.
  ///
  /// In en, this message translates to:
  /// **'No more reminders will go to this customer, including ones already planned.'**
  String get consentOptOutBody;

  /// No description provided for @syncCmdOrderCreate.
  ///
  /// In en, this message translates to:
  /// **'New order draft'**
  String get syncCmdOrderCreate;

  /// No description provided for @syncCmdOrderUpdate.
  ///
  /// In en, this message translates to:
  /// **'Change to an order draft'**
  String get syncCmdOrderUpdate;

  /// No description provided for @syncCmdDispatchCreate.
  ///
  /// In en, this message translates to:
  /// **'New dispatch draft'**
  String get syncCmdDispatchCreate;

  /// No description provided for @syncCmdDispatchConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm a dispatch'**
  String get syncCmdDispatchConfirm;

  /// No description provided for @syncCmdStockInward.
  ///
  /// In en, this message translates to:
  /// **'Stock inward'**
  String get syncCmdStockInward;

  /// No description provided for @syncCmdReturnRecord.
  ///
  /// In en, this message translates to:
  /// **'Record a return'**
  String get syncCmdReturnRecord;

  /// No description provided for @syncCmdReturnInspect.
  ///
  /// In en, this message translates to:
  /// **'Inspect a return'**
  String get syncCmdReturnInspect;

  /// No description provided for @syncCmdVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice command'**
  String get syncCmdVoice;

  /// No description provided for @syncDependencyFailed.
  ///
  /// In en, this message translates to:
  /// **'An earlier change to the same record was not accepted.'**
  String get syncDependencyFailed;

  /// No description provided for @syncOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get syncOnline;

  /// No description provided for @syncOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get syncOffline;

  /// No description provided for @syncNotDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Nothing is saved on this phone yet. It downloads when you\'re online.'**
  String get syncNotDownloaded;

  /// No description provided for @syncDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Saved on this phone'**
  String get syncDownloaded;

  /// No description provided for @syncLastSynced.
  ///
  /// In en, this message translates to:
  /// **'Last synced {time}'**
  String syncLastSynced(String time);

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNow;

  /// No description provided for @syncDownloadAgain.
  ///
  /// In en, this message translates to:
  /// **'Download again'**
  String get syncDownloadAgain;

  /// No description provided for @syncDownloadAgainBody.
  ///
  /// In en, this message translates to:
  /// **'The copy saved on this phone is replaced with a fresh one. Actions waiting to be sent are kept.'**
  String get syncDownloadAgainBody;

  /// No description provided for @syncHelp.
  ///
  /// In en, this message translates to:
  /// **'Orders, dispatches, returns, products, customers and godowns are saved on this phone, so you can see them and keep working offline. Stock balances, invoices and payments need a connection.'**
  String get syncHelp;

  /// No description provided for @syncQueue.
  ///
  /// In en, this message translates to:
  /// **'Waiting to be sent'**
  String get syncQueue;

  /// No description provided for @syncQueueEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing is waiting. Everything done on this phone has reached the server.'**
  String get syncQueueEmpty;

  /// No description provided for @syncStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting to sync'**
  String get syncStatusPending;

  /// No description provided for @syncStatusHeld.
  ///
  /// In en, this message translates to:
  /// **'Waiting on an earlier change'**
  String get syncStatusHeld;

  /// No description provided for @syncStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Not accepted'**
  String get syncStatusRejected;

  /// No description provided for @syncStatusConflict.
  ///
  /// In en, this message translates to:
  /// **'Needs a look'**
  String get syncStatusConflict;

  /// No description provided for @syncCorrect.
  ///
  /// In en, this message translates to:
  /// **'Correct and send again'**
  String get syncCorrect;

  /// No description provided for @syncCorrectHelp.
  ///
  /// In en, this message translates to:
  /// **'Opens it filled in, so you can change what is wrong.'**
  String get syncCorrectHelp;

  /// No description provided for @syncRetry.
  ///
  /// In en, this message translates to:
  /// **'Send again'**
  String get syncRetry;

  /// No description provided for @syncRetryHelp.
  ///
  /// In en, this message translates to:
  /// **'Sends it again over the record as it is on the server now.'**
  String get syncRetryHelp;

  /// No description provided for @syncDiscard.
  ///
  /// In en, this message translates to:
  /// **'Give it up'**
  String get syncDiscard;

  /// No description provided for @syncDiscardHelp.
  ///
  /// In en, this message translates to:
  /// **'Removes it from this phone. Nothing of it reaches the server.'**
  String get syncDiscardHelp;

  /// No description provided for @syncBannerOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline: showing what is saved on this phone.'**
  String get syncBannerOffline;

  /// No description provided for @syncBannerPending.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 action waits to be sent.} other{{count} actions wait to be sent.}}'**
  String syncBannerPending(int count);

  /// No description provided for @syncBannerFailed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 action was not accepted.} other{{count} actions were not accepted.}}'**
  String syncBannerFailed(int count);

  /// No description provided for @syncPendingChip.
  ///
  /// In en, this message translates to:
  /// **'Waiting to sync'**
  String get syncPendingChip;

  /// No description provided for @syncPendingBanner.
  ///
  /// In en, this message translates to:
  /// **'Saved on this phone, not yet on the server. It isn\'t done until it syncs.'**
  String get syncPendingBanner;

  /// No description provided for @syncFailedBanner.
  ///
  /// In en, this message translates to:
  /// **'The server did not accept a change made offline. Open sync to deal with it.'**
  String get syncFailedBanner;

  /// No description provided for @syncQueuedOffline.
  ///
  /// In en, this message translates to:
  /// **'Saved on this phone. It will be sent when you\'re back online.'**
  String get syncQueuedOffline;

  /// No description provided for @syncNotOnPhone.
  ///
  /// In en, this message translates to:
  /// **'This isn\'t saved on this phone. Connect to the internet to see it.'**
  String get syncNotOnPhone;

  /// No description provided for @syncOpen.
  ///
  /// In en, this message translates to:
  /// **'Open sync'**
  String get syncOpen;

  /// No description provided for @payDashSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track and manage all your payments'**
  String get payDashSubtitle;

  /// No description provided for @payDashPeriodDays.
  ///
  /// In en, this message translates to:
  /// **'Last {days} days'**
  String payDashPeriodDays(int days);

  /// No description provided for @payDashReceived.
  ///
  /// In en, this message translates to:
  /// **'Total Received'**
  String get payDashReceived;

  /// No description provided for @payDashOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get payDashOutstanding;

  /// No description provided for @payDashOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get payDashOverdue;

  /// No description provided for @payDashOverdueInvoices.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 invoice} other{{count} invoices}}'**
  String payDashOverdueInvoices(int count);

  /// No description provided for @payDashUnapplied.
  ///
  /// In en, this message translates to:
  /// **'Unapplied money'**
  String get payDashUnapplied;

  /// No description provided for @payDashViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get payDashViewDetails;

  /// No description provided for @payDashTrend.
  ///
  /// In en, this message translates to:
  /// **'{change} vs previous {days} days'**
  String payDashTrend(String change, int days);

  /// No description provided for @payDashPartial.
  ///
  /// In en, this message translates to:
  /// **'Older payments not counted'**
  String get payDashPartial;

  /// No description provided for @payDashUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load. Tap to retry.'**
  String get payDashUnavailable;

  /// No description provided for @payDashActionRecord.
  ///
  /// In en, this message translates to:
  /// **'Record payment'**
  String get payDashActionRecord;

  /// No description provided for @payDashActionClaim.
  ///
  /// In en, this message translates to:
  /// **'Payment claim'**
  String get payDashActionClaim;

  /// No description provided for @payDashActionCheque.
  ///
  /// In en, this message translates to:
  /// **'Add cheque'**
  String get payDashActionCheque;

  /// No description provided for @payDashActionBank.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer'**
  String get payDashActionBank;

  /// No description provided for @payDashRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent payments'**
  String get payDashRecent;

  /// No description provided for @payDashReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment reminder'**
  String get payDashReminderTitle;

  /// No description provided for @payDashReminderBody.
  ///
  /// In en, this message translates to:
  /// **'{amount} is overdue for {customer}'**
  String payDashReminderBody(String amount, String customer);

  /// No description provided for @payDashView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get payDashView;

  /// No description provided for @payDashToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get payDashToday;

  /// No description provided for @payDashYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get payDashYesterday;

  /// No description provided for @payListTitle.
  ///
  /// In en, this message translates to:
  /// **'All payments'**
  String get payListTitle;

  /// No description provided for @payListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Every cash receipt, cheque and bank credit'**
  String get payListSubtitle;

  /// No description provided for @payListSettlementChip.
  ///
  /// In en, this message translates to:
  /// **'Settlement: {state}'**
  String payListSettlementChip(String state);

  /// No description provided for @payFactClaim.
  ///
  /// In en, this message translates to:
  /// **'Claim'**
  String get payFactClaim;

  /// No description provided for @payFactMoney.
  ///
  /// In en, this message translates to:
  /// **'Money'**
  String get payFactMoney;

  /// No description provided for @payFactSettlement.
  ///
  /// In en, this message translates to:
  /// **'Settlement'**
  String get payFactSettlement;

  /// No description provided for @payFactApplied.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get payFactApplied;

  /// No description provided for @payDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get payDetailsTitle;

  /// No description provided for @payStatusReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get payStatusReceived;

  /// No description provided for @dashQuickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get dashQuickActions;

  /// No description provided for @dashPartial.
  ///
  /// In en, this message translates to:
  /// **'Older records not counted'**
  String get dashPartial;

  /// No description provided for @dashVsPrevious.
  ///
  /// In en, this message translates to:
  /// **'compared to previous {days} days'**
  String dashVsPrevious(int days);

  /// No description provided for @salesDashSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your orders, dispatches and returns'**
  String get salesDashSubtitle;

  /// No description provided for @salesDashTotalOrders.
  ///
  /// In en, this message translates to:
  /// **'Total orders'**
  String get salesDashTotalOrders;

  /// No description provided for @salesDashDispatched.
  ///
  /// In en, this message translates to:
  /// **'Dispatched'**
  String get salesDashDispatched;

  /// No description provided for @salesDashTotalSales.
  ///
  /// In en, this message translates to:
  /// **'Total sales'**
  String get salesDashTotalSales;

  /// No description provided for @salesDashNewOrder.
  ///
  /// In en, this message translates to:
  /// **'New order'**
  String get salesDashNewOrder;

  /// No description provided for @salesDashDispatchOrder.
  ///
  /// In en, this message translates to:
  /// **'Dispatch order'**
  String get salesDashDispatchOrder;

  /// No description provided for @salesDashProcessReturn.
  ///
  /// In en, this message translates to:
  /// **'Process return'**
  String get salesDashProcessReturn;

  /// No description provided for @salesDashSalesReport.
  ///
  /// In en, this message translates to:
  /// **'Sales report'**
  String get salesDashSalesReport;

  /// No description provided for @salesDashOrderNumber.
  ///
  /// In en, this message translates to:
  /// **'Order {number}'**
  String salesDashOrderNumber(String number);

  /// No description provided for @salesDashGrowth.
  ///
  /// In en, this message translates to:
  /// **'Sales growth'**
  String get salesDashGrowth;

  /// No description provided for @salesDashViewInsights.
  ///
  /// In en, this message translates to:
  /// **'View insights'**
  String get salesDashViewInsights;

  /// No description provided for @homeGreetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get homeGreetingMorning;

  /// No description provided for @homeGreetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get homeGreetingAfternoon;

  /// No description provided for @homeGreetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get homeGreetingEvening;

  /// No description provided for @homeOverviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Here\'s your business overview'**
  String get homeOverviewTitle;

  /// No description provided for @homeOrdersToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Orders to confirm'**
  String get homeOrdersToConfirm;

  /// No description provided for @homeInvoicesDue.
  ///
  /// In en, this message translates to:
  /// **'Invoices due'**
  String get homeInvoicesDue;

  /// No description provided for @homeDispatchesPending.
  ///
  /// In en, this message translates to:
  /// **'Dispatches pending'**
  String get homeDispatchesPending;

  /// No description provided for @homeReturnsToInspect.
  ///
  /// In en, this message translates to:
  /// **'Returns to inspect'**
  String get homeReturnsToInspect;

  /// No description provided for @homeQuickCreateInvoice.
  ///
  /// In en, this message translates to:
  /// **'Create invoice'**
  String get homeQuickCreateInvoice;

  /// No description provided for @homeQuickReceivePayment.
  ///
  /// In en, this message translates to:
  /// **'Receive payment'**
  String get homeQuickReceivePayment;

  /// No description provided for @homeQuickDispatch.
  ///
  /// In en, this message translates to:
  /// **'Dispatch'**
  String get homeQuickDispatch;

  /// No description provided for @homeInventoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Inventory & godowns'**
  String get homeInventoryTitle;

  /// No description provided for @homeInStock.
  ///
  /// In en, this message translates to:
  /// **'In stock'**
  String get homeInStock;

  /// No description provided for @homeOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of stock'**
  String get homeOutOfStock;

  /// No description provided for @homeCustomerPayments.
  ///
  /// In en, this message translates to:
  /// **'Customer payment status'**
  String get homeCustomerPayments;

  /// No description provided for @homeWithinDue.
  ///
  /// In en, this message translates to:
  /// **'Within due date'**
  String get homeWithinDue;

  /// No description provided for @homeTotalReceivables.
  ///
  /// In en, this message translates to:
  /// **'Total Receivables'**
  String get homeTotalReceivables;

  /// No description provided for @homeReceivedInPeriod.
  ///
  /// In en, this message translates to:
  /// **'Received in last {days} days'**
  String homeReceivedInPeriod(int days);

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @moreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Access all features and settings'**
  String get moreSubtitle;

  /// No description provided for @moreGrowTitle.
  ///
  /// In en, this message translates to:
  /// **'Grow your business'**
  String get moreGrowTitle;

  /// No description provided for @moreGrowBody.
  ///
  /// In en, this message translates to:
  /// **'Manage your wholesale business with DispatchPay'**
  String get moreGrowBody;

  /// No description provided for @moreExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore features'**
  String get moreExplore;

  /// No description provided for @moreGroupBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business management'**
  String get moreGroupBusiness;

  /// No description provided for @moreGroupReports.
  ///
  /// In en, this message translates to:
  /// **'Reports & insights'**
  String get moreGroupReports;

  /// No description provided for @moreGroupSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings & others'**
  String get moreGroupSettings;

  /// No description provided for @moreHelp.
  ///
  /// In en, this message translates to:
  /// **'Help & support'**
  String get moreHelp;

  /// No description provided for @moreAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get moreAbout;

  /// No description provided for @moreAboutBody.
  ///
  /// In en, this message translates to:
  /// **'Orders, dispatch, invoices and payments for wholesale businesses.'**
  String get moreAboutBody;

  /// No description provided for @moreNeedHelp.
  ///
  /// In en, this message translates to:
  /// **'Need help?'**
  String get moreNeedHelp;

  /// No description provided for @moreNeedHelpBody.
  ///
  /// In en, this message translates to:
  /// **'Our support team is here to help you'**
  String get moreNeedHelpBody;

  /// No description provided for @moreContactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get moreContactUs;

  /// No description provided for @hintGodowns.
  ///
  /// In en, this message translates to:
  /// **'Manage warehouses'**
  String get hintGodowns;

  /// No description provided for @hintProducts.
  ///
  /// In en, this message translates to:
  /// **'Manage products'**
  String get hintProducts;

  /// No description provided for @hintCustomers.
  ///
  /// In en, this message translates to:
  /// **'View & manage customers'**
  String get hintCustomers;

  /// No description provided for @hintWorkers.
  ///
  /// In en, this message translates to:
  /// **'Manage your team'**
  String get hintWorkers;

  /// No description provided for @hintStock.
  ///
  /// In en, this message translates to:
  /// **'Stock levels and movements'**
  String get hintStock;

  /// No description provided for @hintImports.
  ///
  /// In en, this message translates to:
  /// **'Bring in data from files'**
  String get hintImports;

  /// No description provided for @hintOwnershipTransfer.
  ///
  /// In en, this message translates to:
  /// **'Hand the business to a new owner'**
  String get hintOwnershipTransfer;

  /// No description provided for @hintInvoices.
  ///
  /// In en, this message translates to:
  /// **'Bills and what is owed'**
  String get hintInvoices;

  /// No description provided for @hintInvoiceIssuance.
  ///
  /// In en, this message translates to:
  /// **'Make a new invoice'**
  String get hintInvoiceIssuance;

  /// No description provided for @hintCreditNotes.
  ///
  /// In en, this message translates to:
  /// **'Credits, discounts and TDS'**
  String get hintCreditNotes;

  /// No description provided for @hintReports.
  ///
  /// In en, this message translates to:
  /// **'Business reports'**
  String get hintReports;

  /// No description provided for @hintExports.
  ///
  /// In en, this message translates to:
  /// **'Download reports'**
  String get hintExports;

  /// No description provided for @hintReminders.
  ///
  /// In en, this message translates to:
  /// **'Remind customers to pay'**
  String get hintReminders;

  /// No description provided for @hintAudit.
  ///
  /// In en, this message translates to:
  /// **'Track all activities'**
  String get hintAudit;

  /// No description provided for @hintSettings.
  ///
  /// In en, this message translates to:
  /// **'App preferences'**
  String get hintSettings;

  /// No description provided for @hintOfflineSync.
  ///
  /// In en, this message translates to:
  /// **'Work without internet'**
  String get hintOfflineSync;

  /// No description provided for @hintHelp.
  ///
  /// In en, this message translates to:
  /// **'Get help'**
  String get hintHelp;

  /// No description provided for @hintAbout.
  ///
  /// In en, this message translates to:
  /// **'App info'**
  String get hintAbout;

  /// No description provided for @hintSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get hintSignOut;

  /// No description provided for @drawerAllFeatures.
  ///
  /// In en, this message translates to:
  /// **'All features'**
  String get drawerAllFeatures;

  /// No description provided for @drawerAbout.
  ///
  /// In en, this message translates to:
  /// **'About {app}'**
  String drawerAbout(String app);

  /// No description provided for @homePricePending.
  ///
  /// In en, this message translates to:
  /// **'Prices pending'**
  String get homePricePending;

  /// No description provided for @homeOverdueInvoices.
  ///
  /// In en, this message translates to:
  /// **'Overdue invoices'**
  String get homeOverdueInvoices;

  /// No description provided for @cashListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Cash received from customers'**
  String get cashListSubtitle;

  /// No description provided for @chequeListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Cheques received and whether they cleared'**
  String get chequeListSubtitle;

  /// No description provided for @bankListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Credits from your bank statements'**
  String get bankListSubtitle;

  /// No description provided for @claimsListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What customers say they paid'**
  String get claimsListSubtitle;

  /// No description provided for @allocationsListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Money applied to invoices'**
  String get allocationsListSubtitle;

  /// No description provided for @moneyCardCashUnapplied.
  ///
  /// In en, this message translates to:
  /// **'Cash not applied'**
  String get moneyCardCashUnapplied;

  /// No description provided for @moneyCardChequeUnapplied.
  ///
  /// In en, this message translates to:
  /// **'Cheques not applied'**
  String get moneyCardChequeUnapplied;

  /// No description provided for @moneyCardBankUnapplied.
  ///
  /// In en, this message translates to:
  /// **'Bank money not applied'**
  String get moneyCardBankUnapplied;

  /// No description provided for @moneyCardUnassigned.
  ///
  /// In en, this message translates to:
  /// **'Credits without a customer'**
  String get moneyCardUnassigned;

  /// No description provided for @moneyCardOpenClaims.
  ///
  /// In en, this message translates to:
  /// **'Open claims'**
  String get moneyCardOpenClaims;

  /// No description provided for @moneyCountRecords.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 record} other{{count} records}}'**
  String moneyCountRecords(int count);

  /// No description provided for @moneyCountClaims.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 claim} other{{count} claims}}'**
  String moneyCountClaims(int count);

  /// No description provided for @moneyCountCredits.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 credit} other{{count} credits}}'**
  String moneyCountCredits(int count);

  /// No description provided for @ordersListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Orders from your customers'**
  String get ordersListSubtitle;

  /// No description provided for @dispatchesListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Goods sent out to customers'**
  String get dispatchesListSubtitle;

  /// No description provided for @returnsListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Goods customers sent back'**
  String get returnsListSubtitle;

  /// No description provided for @invoicesListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What customers owe, invoice by invoice'**
  String get invoicesListSubtitle;

  /// No description provided for @creditsListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Credit notes and adjustments to invoices'**
  String get creditsListSubtitle;

  /// No description provided for @statementCardBilled.
  ///
  /// In en, this message translates to:
  /// **'Billed'**
  String get statementCardBilled;

  /// No description provided for @statementCardCredited.
  ///
  /// In en, this message translates to:
  /// **'Paid and credited'**
  String get statementCardCredited;

  /// No description provided for @chequeDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Cheque details'**
  String get chequeDetailsTitle;

  /// No description provided for @invoiceAmountsTitle.
  ///
  /// In en, this message translates to:
  /// **'Amounts'**
  String get invoiceAmountsTitle;

  /// No description provided for @customersCardOwing.
  ///
  /// In en, this message translates to:
  /// **'Customers owing'**
  String get customersCardOwing;

  /// No description provided for @customersListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Everyone you sell to'**
  String get customersListSubtitle;

  /// No description provided for @productsListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What you sell, with prices and units'**
  String get productsListSubtitle;

  /// No description provided for @godownsListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Where your stock is kept'**
  String get godownsListSubtitle;

  /// No description provided for @stockListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Stock on hand in each godown'**
  String get stockListSubtitle;

  /// No description provided for @customerDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact details'**
  String get customerDetailsTitle;

  /// No description provided for @workersListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The people who work in your business'**
  String get workersListSubtitle;

  /// No description provided for @workersCardTotal.
  ///
  /// In en, this message translates to:
  /// **'Workers'**
  String get workersCardTotal;

  /// No description provided for @workersCardInvites.
  ///
  /// In en, this message translates to:
  /// **'Invites waiting'**
  String get workersCardInvites;

  /// No description provided for @remindersCardActive.
  ///
  /// In en, this message translates to:
  /// **'Rules on'**
  String get remindersCardActive;

  /// No description provided for @importsListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Bring customers, products and stock in from a file'**
  String get importsListSubtitle;

  /// No description provided for @importsCardOnPhone.
  ///
  /// In en, this message translates to:
  /// **'Started on this phone'**
  String get importsCardOnPhone;

  /// No description provided for @importFileTitle.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get importFileTitle;

  /// No description provided for @reportsListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Owed, aging and unmatched money'**
  String get reportsListSubtitle;

  /// No description provided for @exportsCardOnPhone.
  ///
  /// In en, this message translates to:
  /// **'Started on this phone'**
  String get exportsCardOnPhone;

  /// No description provided for @exportsNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New export'**
  String get exportsNewTitle;

  /// No description provided for @auditListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Who changed what, and when'**
  String get auditListSubtitle;

  /// No description provided for @auditCardTotal.
  ///
  /// In en, this message translates to:
  /// **'Changes found'**
  String get auditCardTotal;

  /// No description provided for @businessCardTotal.
  ///
  /// In en, this message translates to:
  /// **'Businesses'**
  String get businessCardTotal;

  /// No description provided for @businessCardOwned.
  ///
  /// In en, this message translates to:
  /// **'You own'**
  String get businessCardOwned;

  /// No description provided for @syncCardWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting to send'**
  String get syncCardWaiting;

  /// No description provided for @syncCardFailed.
  ///
  /// In en, this message translates to:
  /// **'Need a look'**
  String get syncCardFailed;

  /// No description provided for @voiceCardOnPhone.
  ///
  /// In en, this message translates to:
  /// **'Sent from this phone'**
  String get voiceCardOnPhone;

  /// No description provided for @voiceSayTitle.
  ///
  /// In en, this message translates to:
  /// **'Say or type'**
  String get voiceSayTitle;

  /// No description provided for @voiceIntentQueryOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Amount owed'**
  String get voiceIntentQueryOutstanding;

  /// No description provided for @voiceIntentQueryStock.
  ///
  /// In en, this message translates to:
  /// **'Stock in hand'**
  String get voiceIntentQueryStock;

  /// No description provided for @voiceIntentQueryOrder.
  ///
  /// In en, this message translates to:
  /// **'Order status'**
  String get voiceIntentQueryOrder;

  /// No description provided for @voiceAnswerNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing to show.'**
  String get voiceAnswerNone;

  /// No description provided for @voiceAnswerYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get voiceAnswerYes;

  /// No description provided for @voiceAnswerNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get voiceAnswerNo;

  /// No description provided for @errorUpdateRequired.
  ///
  /// In en, this message translates to:
  /// **'This version of the app is no longer supported. Update to continue.'**
  String get errorUpdateRequired;

  /// No description provided for @updateRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Update required'**
  String get updateRequiredTitle;

  /// No description provided for @updateRequiredBody.
  ///
  /// In en, this message translates to:
  /// **'This version of the app is no longer supported. Update it to keep working.'**
  String get updateRequiredBody;

  /// No description provided for @updateRequiredSafe.
  ///
  /// In en, this message translates to:
  /// **'Changes waiting to sync stay on this phone and sync after the update.'**
  String get updateRequiredSafe;

  /// No description provided for @updateNow.
  ///
  /// In en, this message translates to:
  /// **'Update now'**
  String get updateNow;

  /// No description provided for @updateAvailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Update available'**
  String get updateAvailableTitle;

  /// No description provided for @updateAvailableBody.
  ///
  /// In en, this message translates to:
  /// **'A newer version of the app is ready.'**
  String get updateAvailableBody;

  /// No description provided for @updateLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get updateLater;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
