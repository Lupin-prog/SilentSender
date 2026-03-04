import 'package:dart_mappable/dart_mappable.dart';

part 'auto_send_config.mapper.dart';

@MappableClass()
class AutoSendConfig with AutoSendConfigMappable {
  final bool enabled;
  final String? defaultRecipientFingerprint;
  final String? defaultRecipientAlias;
  final String sourceFolder;
  final String sentFolder;
  final bool moveToSentAfterSuccess;

  const AutoSendConfig({
    this.enabled = false,
    this.defaultRecipientFingerprint,
    this.defaultRecipientAlias,
    this.sourceFolder = r'C:\Users\%USERNAME%\Documents\LocalSend\AutoSend',
    this.sentFolder = r'C:\Users\%USERNAME%\Documents\LocalSend\AutoSend\Sent',
    this.moveToSentAfterSuccess = true,
  });
}