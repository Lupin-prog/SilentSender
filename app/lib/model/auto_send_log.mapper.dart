// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'auto_send_log.dart';

class AutoSendLogMapper extends ClassMapperBase<AutoSendLog> {
  AutoSendLogMapper._();

  static AutoSendLogMapper? _instance;
  static AutoSendLogMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = AutoSendLogMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'AutoSendLog';

  static DateTime _$timestamp(AutoSendLog v) => v.timestamp;
  static const Field<AutoSendLog, DateTime> _f$timestamp = Field(
    'timestamp',
    _$timestamp,
  );
  static String _$message(AutoSendLog v) => v.message;
  static const Field<AutoSendLog, String> _f$message = Field(
    'message',
    _$message,
  );
  static bool _$isError(AutoSendLog v) => v.isError;
  static const Field<AutoSendLog, bool> _f$isError = Field(
    'isError',
    _$isError,
    opt: true,
    def: false,
  );
  static String _$formattedTime(AutoSendLog v) => v.formattedTime;
  static const Field<AutoSendLog, String> _f$formattedTime = Field(
    'formattedTime',
    _$formattedTime,
    mode: FieldMode.member,
  );

  @override
  final MappableFields<AutoSendLog> fields = const {
    #timestamp: _f$timestamp,
    #message: _f$message,
    #isError: _f$isError,
    #formattedTime: _f$formattedTime,
  };

  static AutoSendLog _instantiate(DecodingData data) {
    return AutoSendLog(
      timestamp: data.dec(_f$timestamp),
      message: data.dec(_f$message),
      isError: data.dec(_f$isError),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static AutoSendLog fromJson(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<AutoSendLog>(map);
  }

  static AutoSendLog deserialize(String json) {
    return ensureInitialized().decodeJson<AutoSendLog>(json);
  }
}

mixin AutoSendLogMappable {
  String serialize() {
    return AutoSendLogMapper.ensureInitialized().encodeJson<AutoSendLog>(
      this as AutoSendLog,
    );
  }

  Map<String, dynamic> toJson() {
    return AutoSendLogMapper.ensureInitialized().encodeMap<AutoSendLog>(
      this as AutoSendLog,
    );
  }

  AutoSendLogCopyWith<AutoSendLog, AutoSendLog, AutoSendLog> get copyWith =>
      _AutoSendLogCopyWithImpl<AutoSendLog, AutoSendLog>(
        this as AutoSendLog,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return AutoSendLogMapper.ensureInitialized().stringifyValue(
      this as AutoSendLog,
    );
  }

  @override
  bool operator ==(Object other) {
    return AutoSendLogMapper.ensureInitialized().equalsValue(
      this as AutoSendLog,
      other,
    );
  }

  @override
  int get hashCode {
    return AutoSendLogMapper.ensureInitialized().hashValue(this as AutoSendLog);
  }
}

extension AutoSendLogValueCopy<$R, $Out>
    on ObjectCopyWith<$R, AutoSendLog, $Out> {
  AutoSendLogCopyWith<$R, AutoSendLog, $Out> get $asAutoSendLog =>
      $base.as((v, t, t2) => _AutoSendLogCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class AutoSendLogCopyWith<$R, $In extends AutoSendLog, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({DateTime? timestamp, String? message, bool? isError});
  AutoSendLogCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _AutoSendLogCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, AutoSendLog, $Out>
    implements AutoSendLogCopyWith<$R, AutoSendLog, $Out> {
  _AutoSendLogCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<AutoSendLog> $mapper =
      AutoSendLogMapper.ensureInitialized();
  @override
  $R call({DateTime? timestamp, String? message, bool? isError}) => $apply(
    FieldCopyWithData({
      if (timestamp != null) #timestamp: timestamp,
      if (message != null) #message: message,
      if (isError != null) #isError: isError,
    }),
  );
  @override
  AutoSendLog $make(CopyWithData data) => AutoSendLog(
    timestamp: data.get(#timestamp, or: $value.timestamp),
    message: data.get(#message, or: $value.message),
    isError: data.get(#isError, or: $value.isError),
  );

  @override
  AutoSendLogCopyWith<$R2, AutoSendLog, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _AutoSendLogCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

