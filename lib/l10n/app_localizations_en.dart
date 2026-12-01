// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get welcome => 'Welcome to Bank App';

  @override
  String get slogan => 'Secure. Simple. Seamless.';

  @override
  String get enter => 'Enter';

  @override
  String get email => 'Email';

  @override
  String get username => 'Username';

  @override
  String get sign_in => 'Sign in';

  @override
  String get sign_up => 'Sign up';

  @override
  String get welcome_back => 'Welcome Back';

  @override
  String get password => 'Password';

  @override
  String get forgot_password => 'Forgot your password?';

  @override
  String get login => 'Login';

  @override
  String get register => 'Register now';

  @override
  String get not_member => 'Don\'t have account? ';

  @override
  String get hi_there => 'Hi there, sign in to continue ';

  @override
  String get create_new_account => 'Create a new account';

  @override
  String get or_continue => 'O continue with';

  @override
  String get invalid_credentials => 'Invalid credentials, please try again';

  @override
  String get logout => 'Log out';

  @override
  String get confirmation_logout => 'Do you want to log out?';

  @override
  String get confirmation => 'Confirm';

  @override
  String get cancel => 'Cancel';

  @override
  String get settings => 'Settings';

  @override
  String get notification_settings => 'Notification Settings';

  @override
  String get password_settings => 'Password Settings';

  @override
  String get block_account => 'Block Account';

  @override
  String get preferences => 'Preferences';

  @override
  String get general_notifications => 'General Notifications';

  @override
  String get sound => 'Sound';

  @override
  String get sound_call => 'Sound Call';

  @override
  String get vibrate => 'Vibrate';

  @override
  String get transaction_update => 'Transaction Update';

  @override
  String get expense_reminder => 'Expense Reminder';

  @override
  String get budget_notifications => 'Budget Notifications';

  @override
  String get low_balance_alerts => 'Low Balance Alerts';

  @override
  String get select_language => 'Select a language';

  @override
  String get current_password => 'Current Password';

  @override
  String get new_password => 'New Password';

  @override
  String get confirm_new_password => 'Confirm New Password';

  @override
  String get change_password => 'Change Password';

  @override
  String get confirm_password => 'Confirm Password';

  @override
  String get important_message => 'Important Message';

  @override
  String get block_account_warning =>
      'By blocking your account, all outgoing transactions, transfers, and card payments will be paused until you contact support or reactivate your access.';

  @override
  String get block => 'Block';

  @override
  String get transfers => 'Transfers';

  @override
  String get transfer => 'Transfer';

  @override
  String get source_account => 'Source account';

  @override
  String get source_account_balance => 'Source account balance';

  @override
  String get destination_account => 'Destination account';

  @override
  String get manage_third_party_accounts => 'Manage third-party accounts';

  @override
  String get transfer_amount => 'Transfer amount';

  @override
  String get confirm_transfer => 'Confirm transfer';

  @override
  String get transfer_from_to => 'Transfer from account XXX to account YYY';

  @override
  String get good_morning => 'Good morning 👋';

  @override
  String get user_name => 'User Name';

  @override
  String get account_number => 'Account Number';

  @override
  String get balance => 'Balance';

  @override
  String get transactions => 'Transactions';

  @override
  String get all_transactions => 'All transactions';

  @override
  String get movements => 'Movements';

  @override
  String get total_spendings => 'Total Spendings';

  @override
  String get from_selection => 'From selection';

  @override
  String get recent_transactions => 'Recent Transactions';

  @override
  String get your_email => 'Your email';

  @override
  String get already_have_account => 'Already have an account? ';

  @override
  String get security_center_title => 'Security Center';

  @override
  String get security_center_empty => 'No suspicious transactions right now';

  @override
  String get security_center_amount => 'Amount';

  @override
  String get security_center_transaction => 'Transaction';

  @override
  String get security_center_confirm_action => 'It was me';

  @override
  String get security_center_deny_action => 'It wasn\'t me';

  @override
  String get security_center_confirmed_message =>
      'Transaction confirmed successfully';

  @override
  String security_center_locked_message(Object caseId) {
    return 'Card locked. Case $caseId was created';
  }
}
