import 'package:dart_mappable/dart_mappable.dart';

part 'auto_send_log.mapper.dart';

@MappableClass()
class AutoSendLog with AutoSendLogMappable {
  final DateTime timestamp;
  final String message;
  final bool isError;

  const AutoSendLog({
    required this.timestamp,
    required this.message,
    this.isError = false,
  });

  String get formattedTime => '${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}:${timestamp.second.toString().padLeft(2, '0')}';
}