// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get welcome => 'Bienvenido a Bank App';

  @override
  String get slogan => 'Seguro. Simple. Sencillo.';

  @override
  String get enter => 'Entrar';

  @override
  String get email => 'Correo';

  @override
  String get username => 'Nombre';

  @override
  String get sign_in => 'Iniciar sesión';

  @override
  String get sign_up => 'Regístrate';

  @override
  String get welcome_back => 'Bienvenido de nuevo';

  @override
  String get password => 'Contraseña';

  @override
  String get forgot_password => '¿Olvidaste tu contraseña?';

  @override
  String get login => 'Iniciar sesión';

  @override
  String get register => 'Regístrate ahora';

  @override
  String get not_member => '¿No tienes una cuenta? ';

  @override
  String get hi_there => 'Hola, inicia sesión para continuar ';

  @override
  String get create_new_account => 'Crea una nueva cuenta';

  @override
  String get or_continue => 'O continuar con';

  @override
  String get invalid_credentials => 'Credenciales inválidas, vuelve a intentar';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get confirmation_logout => '¿Deseas cerrar sesión?';

  @override
  String get confirmation => 'Confirmar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get settings => 'Configuración';

  @override
  String get notification_settings => 'Configuración de Notificaciones';

  @override
  String get password_settings => 'Configuración de Contraseña';

  @override
  String get block_account => 'Bloquear Cuenta';

  @override
  String get preferences => 'Preferencias';

  @override
  String get general_notifications => 'Notificaciones Generales';

  @override
  String get sound => 'Sonido';

  @override
  String get sound_call => 'Sonido de Llamada';

  @override
  String get vibrate => 'Vibración';

  @override
  String get transaction_update => 'Actualización de Transacción';

  @override
  String get expense_reminder => 'Recordatorio de Gastos';

  @override
  String get budget_notifications => 'Notificaciones de Presupuesto';

  @override
  String get low_balance_alerts => 'Alertas de Saldo Bajo';

  @override
  String get select_language => 'Seleccione un idioma';

  @override
  String get current_password => 'Contraseña Actual';

  @override
  String get new_password => 'Nueva Contraseña';

  @override
  String get confirm_new_password => 'Confirmar Nueva Contraseña';

  @override
  String get change_password => 'Cambiar Contraseña';

  @override
  String get confirm_password => 'Confirmar Contraseña';

  @override
  String get important_message => 'Mensaje Importante';

  @override
  String get block_account_warning =>
      'Al bloquear tu cuenta, se pausarán todas las transacciones salientes, transferencias y pagos con tarjeta hasta que contactes a soporte técnico o reactives tu acceso.';

  @override
  String get block => 'Bloquear';

  @override
  String get transfers => 'Transferencias';

  @override
  String get transfer => 'Transferir';

  @override
  String get source_account => 'Cuenta origen';

  @override
  String get source_account_balance => 'Saldo en cuenta origen';

  @override
  String get destination_account => 'Cuenta destino';

  @override
  String get manage_third_party_accounts => 'Gestionar cuentas de terceros';

  @override
  String get transfer_amount => 'Monto a transferir';

  @override
  String get confirm_transfer => 'Confirmar transferencia';

  @override
  String get transfer_from_to => 'Transferir de cuenta XXX a cuenta YYY';

  @override
  String get good_morning => 'Buenos días 👋';

  @override
  String get user_name => 'Nombre de Usuario';

  @override
  String get account_number => 'Número de Cuenta';

  @override
  String get balance => 'Saldo';

  @override
  String get transactions => 'Transacciones';

  @override
  String get all_transactions => 'Todas las transacciones';

  @override
  String get movements => 'Movimientos';

  @override
  String get total_spendings => 'Gastos Totales';

  @override
  String get from_selection => 'De la selección';

  @override
  String get recent_transactions => 'Transacciones Recientes';

  @override
  String get your_email => 'Tu correo';

  @override
  String get already_have_account => '¿Ya tienes una cuenta? ';

  @override
  String get security_center_title => 'Centro de Seguridad';

  @override
  String get security_center_empty =>
      'No hay transacciones sospechosas por ahora';

  @override
  String get security_center_amount => 'Monto';

  @override
  String get security_center_transaction => 'Transacción';

  @override
  String get security_center_confirm_action => 'Fui yo';

  @override
  String get security_center_deny_action => 'No fui yo';

  @override
  String get security_center_confirmed_message =>
      'Transacción confirmada correctamente';

  @override
  String security_center_locked_message(Object caseId) {
    return 'Tarjeta bloqueada. Se creó el caso $caseId';
  }
}
