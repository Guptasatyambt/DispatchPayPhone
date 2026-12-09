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
  /// **'Sales and dispatch'**
  String get navSectionSales;

  /// No description provided for @navSectionReceivables.
  ///
  /// In en, this message translates to:
  /// **'Receivables'**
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
