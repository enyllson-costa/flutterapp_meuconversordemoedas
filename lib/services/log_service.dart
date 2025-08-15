import 'package:logger/logger.dart';

class LogService {
  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2, // Número de métodos na stack trace
      errorMethodCount: 5,
      lineLength: 80,
      colors: true,
      printEmojis: true,
      dateTimeFormat: DateTimeFormat.dateAndTime,
    ),
  );

  // Logs informativos
  static void info(String message) => _logger.i(message);

  // Logs de debug
  static void debug(String message) => _logger.d(message);

  // Avisos
  static void warning(String message) => _logger.w(message);

  // Erros com exceção e stackTrace
  static void error(String message, [dynamic error, StackTrace? stackTrace]) =>
      _logger.e(message, error: error, stackTrace: stackTrace);

  // WTF (Should Never Happen)
  static void fatalError(String message) => _logger.f(message);
}
