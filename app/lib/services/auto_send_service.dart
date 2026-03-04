import 'dart:async';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:common/model/file_type.dart';
import 'package:localsend_app/model/auto_send_config.dart';
import 'package:localsend_app/model/auto_send_log.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:path/path.dart' as p;
import 'package:refena_flutter/refena_flutter.dart';

final autoSendServiceProvider = Provider<AutoSendService>((ref) => AutoSendService(ref));

class AutoSendService {
  final Ref _ref;
  StreamSubscription? _watcher;
  Timer? _timer;
  final List<AutoSendLog> _logs = [];
  bool _running = false;

  AutoSendService(this._ref);

  List<AutoSendLog> get logs => List.unmodifiable(_logs);

  void start() {
    if (_running) return;
    _running = true;
    _addLog('🚀 Silent Auto-Send uruchomiony');

    final config = _ref.read(settingsProvider).autoSendConfig;
    if (!config.enabled) return;

    // Tworzymy foldery OD RAZU (z prawdziwą nazwą użytkownika)
    final realSource = _getRealPath(config.sourceFolder);
    final realSent = _getRealPath(config.sentFolder);

    Directory(realSource).createSync(recursive: true);
    Directory(realSent).createSync(recursive: true);

    _addLog('📁 Foldery utworzone:');
    _addLog('   → AutoSend: $realSource');
    _addLog('   → Sent: $realSent');

    _startWatcher(config);
    _startTimer();
  }

  String _getRealPath(String path) {
    final username = Platform.environment['USERNAME'] ?? 'User';
    return path.replaceAll('%USERNAME%', username);
  }

  void stop() {
    _running = false;
    _watcher?.cancel();
    _timer?.cancel();
    _addLog('⛔ Silent Auto-Send zatrzymany');
  }

  void _startWatcher(AutoSendConfig config) {
    final dir = Directory(_getRealPath(config.sourceFolder));
    _watcher = dir.watch().listen((_) => _checkAndSend(config));
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      final config = _ref.read(settingsProvider).autoSendConfig;
      _checkAndSend(config);
    });
  }

  Future<void> _checkAndSend(AutoSendConfig config) async {
    if (!config.enabled || config.defaultRecipientFingerprint == null) return;

    final nearbyState = _ref.read(nearbyDevicesProvider);
    final target = nearbyState.devices.values.firstWhereOrNull(
      (d) => d.fingerprint == config.defaultRecipientFingerprint,
    );

    if (target == null) return;

    final sourceDir = Directory(_getRealPath(config.sourceFolder));
    final files = sourceDir.listSync().whereType<File>().toList();
    if (files.isEmpty) return;

    _addLog('📤 Znaleziono ${files.length} plików – wysyłam do ${target.alias}');

    final crossFiles = files.map((f) {
      final stat = f.statSync();
      return CrossFile(
        name: p.basename(f.path),
        fileType: FileType.other,
        size: f.lengthSync(),
        thumbnail: null,
        asset: null,
        path: f.path,
        bytes: null,
        lastModified: stat.modified,
        lastAccessed: stat.accessed,
      );
    }).toList();

    try {
      await _ref.notifier(sendProvider).startSession(
        target: target,
        files: crossFiles,
        background: true,
      );

      await _moveToSent(files, config);
      _addLog('✅ Wysłano ${files.length} plików i przeniesiono do Sent', isError: false);
    } catch (e) {
      _addLog('❌ Błąd wysyłania: $e', isError: true);
    }
  }

  Future<void> _moveToSent(List<File> files, AutoSendConfig config) async {
    final date = DateTime.now();
    final folderName = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    final sentDir = Directory(p.join(_getRealPath(config.sentFolder), folderName));
    sentDir.createSync(recursive: true);

    for (final file in files) {
      final newPath = p.join(sentDir.path, p.basename(file.path));
      await file.rename(newPath);
    }
  }

  void _addLog(String msg, {bool isError = false}) {
    _logs.insert(0, AutoSendLog(
      timestamp: DateTime.now(),
      message: msg,
      isError: isError,
    ));
    if (_logs.length > 50) _logs.removeLast();
  }

  void clearLogs() => _logs.clear();
}