// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'auto_send_config.dart';

class AutoSendConfigMapper extends ClassMapperBase<AutoSendConfig> {
  AutoSendConfigMapper._();

  static AutoSendConfigMapper? _instance;
  static AutoSendConfigMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = AutoSendConfigMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'AutoSendConfig';

  static bool _$enabled(AutoSendConfig v) => v.enabled;
  static const Field<AutoSendConfig, bool> _f$enabled = Field(
    'enabled',
    _$enabled,
    opt: true,
    def: false,
  );
  static String? _$defaultRecipientFingerprint(AutoSendConfig v) =>
      v.defaultRecipientFingerprint;
  static const Field<AutoSendConfig, String> _f$defaultRecipientFingerprint =
      Field(
        'defaultRecipientFingerprint',
        _$defaultRecipientFingerprint,
        opt: true,
      );
  static String? _$defaultRecipientAlias(AutoSendConfig v) =>
      v.defaultRecipientAlias;
  static const Field<AutoSendConfig, String> _f$defaultRecipientAlias = Field(
    'defaultRecipientAlias',
    _$defaultRecipientAlias,
    opt: true,
  );
  static String _$sourceFolder(AutoSendConfig v) => v.sourceFolder;
  static const Field<AutoSendConfig, String> _f$sourceFolder = Field(
    'sourceFolder',
    _$sourceFolder,
    opt: true,
    def: r'C:\Users\%USERNAME%\Documents\LocalSend\AutoSend',
  );
  static String _$sentFolder(AutoSendConfig v) => v.sentFolder;
  static const Field<AutoSendConfig, String> _f$sentFolder = Field(
    'sentFolder',
    _$sentFolder,
    opt: true,
    def: r'C:\Users\%USERNAME%\Documents\LocalSend\AutoSend\Sent',
  );
  static bool _$moveToSentAfterSuccess(AutoSendConfig v) =>
      v.moveToSentAfterSuccess;
  static const Field<AutoSendConfig, bool> _f$moveToSentAfterSuccess = Field(
    'moveToSentAfterSuccess',
    _$moveToSentAfterSuccess,
    opt: true,
    def: true,
  );

  @override
  final MappableFields<AutoSendConfig> fields = const {
    #enabled: _f$enabled,
    #defaultRecipientFingerprint: _f$defaultRecipientFingerprint,
    #defaultRecipientAlias: _f$defaultRecipientAlias,
    #sourceFolder: _f$sourceFolder,
    #sentFolder: _f$sentFolder,
    #moveToSentAfterSuccess: _f$moveToSentAfterSuccess,
  };

  static AutoSendConfig _instantiate(DecodingData data) {
    return AutoSendConfig(
      enabled: data.dec(_f$enabled),
      defaultRecipientFingerprint: data.dec(_f$defaultRecipientFingerprint),
      defaultRecipientAlias: data.dec(_f$defaultRecipientAlias),
      sourceFolder: data.dec(_f$sourceFolder),
      sentFolder: data.dec(_f$sentFolder),
      moveToSentAfterSuccess: data.dec(_f$moveToSentAfterSuccess),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static AutoSendConfig fromJson(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<AutoSendConfig>(map);
  }

  static AutoSendConfig deserialize(String json) {
    return ensureInitialized().decodeJson<AutoSendConfig>(json);
  }
}

mixin AutoSendConfigMappable {
  String serialize() {
    return AutoSendConfigMapper.ensureInitialized().encodeJson<AutoSendConfig>(
      this as AutoSendConfig,
    );
  }

  Map<String, dynamic> toJson() {
    return AutoSendConfigMapper.ensureInitialized().encodeMap<AutoSendConfig>(
      this as AutoSendConfig,
    );
  }

  AutoSendConfigCopyWith<AutoSendConfig, AutoSendConfig, AutoSendConfig>
  get copyWith => _AutoSendConfigCopyWithImpl<AutoSendConfig, AutoSendConfig>(
    this as AutoSendConfig,
    $identity,
    $identity,
  );
  @override
  String toString() {
    return AutoSendConfigMapper.ensureInitialized().stringifyValue(
      this as AutoSendConfig,
    );
  }

  @override
  bool operator ==(Object other) {
    return AutoSendConfigMapper.ensureInitialized().equalsValue(
      this as AutoSendConfig,
      other,
    );
  }

  @override
  int get hashCode {
    return AutoSendConfigMapper.ensureInitialized().hashValue(
      this as AutoSendConfig,
    );
  }
}

extension AutoSendConfigValueCopy<$R, $Out>
    on ObjectCopyWith<$R, AutoSendConfig, $Out> {
  AutoSendConfigCopyWith<$R, AutoSendConfig, $Out> get $asAutoSendConfig =>
      $base.as((v, t, t2) => _AutoSendConfigCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class AutoSendConfigCopyWith<$R, $In extends AutoSendConfig, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    bool? enabled,
    String? defaultRecipientFingerprint,
    String? defaultRecipientAlias,
    String? sourceFolder,
    String? sentFolder,
    bool? moveToSentAfterSuccess,
  });
  AutoSendConfigCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _AutoSendConfigCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, AutoSendConfig, $Out>
    implements AutoSendConfigCopyWith<$R, AutoSendConfig, $Out> {
  _AutoSendConfigCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<AutoSendConfig> $mapper =
      AutoSendConfigMapper.ensureInitialized();
  @override
  $R call({
    bool? enabled,
    Object? defaultRecipientFingerprint = $none,
    Object? defaultRecipientAlias = $none,
    String? sourceFolder,
    String? sentFolder,
    bool? moveToSentAfterSuccess,
  }) => $apply(
    FieldCopyWithData({
      if (enabled != null) #enabled: enabled,
      if (defaultRecipientFingerprint != $none)
        #defaultRecipientFingerprint: defaultRecipientFingerprint,
      if (defaultRecipientAlias != $none)
        #defaultRecipientAlias: defaultRecipientAlias,
      if (sourceFolder != null) #sourceFolder: sourceFolder,
      if (sentFolder != null) #sentFolder: sentFolder,
      if (moveToSentAfterSuccess != null)
        #moveToSentAfterSuccess: moveToSentAfterSuccess,
    }),
  );
  @override
  AutoSendConfig $make(CopyWithData data) => AutoSendConfig(
    enabled: data.get(#enabled, or: $value.enabled),
    defaultRecipientFingerprint: data.get(
      #defaultRecipientFingerprint,
      or: $value.defaultRecipientFingerprint,
    ),
    defaultRecipientAlias: data.get(
      #defaultRecipientAlias,
      or: $value.defaultRecipientAlias,
    ),
    sourceFolder: data.get(#sourceFolder, or: $value.sourceFolder),
    sentFolder: data.get(#sentFolder, or: $value.sentFolder),
    moveToSentAfterSuccess: data.get(
      #moveToSentAfterSuccess,
      or: $value.moveToSentAfterSuccess,
    ),
  );

  @override
  AutoSendConfigCopyWith<$R2, AutoSendConfig, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _AutoSendConfigCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

