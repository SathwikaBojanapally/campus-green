/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:green_campus_client/src/protocol/action_doc.dart' as _i0dglyu2;
import 'package:green_campus_client/src/protocol/redemption_doc.dart'
    as _i5bc0chp;
import 'package:green_campus_client/src/protocol/ride_doc.dart' as _izj065pc;
import 'package:green_campus_client/src/protocol/user_doc.dart' as _iklyqoll;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'action_doc.dart' as _iefa9g6h;
import 'campus_stats.dart' as _iqtttd7u;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'photo_claim.dart' as _ip1007r5;
import 'redemption_doc.dart' as _i5gn949l;
import 'ride_doc.dart' as _imdnfi0s;
import 'user_doc.dart' as _iowc125v;
export 'action_doc.dart';
export 'campus_stats.dart';
export 'greetings/greeting.dart';
export 'photo_claim.dart';
export 'redemption_doc.dart';
export 'ride_doc.dart';
export 'user_doc.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_iefa9g6h.ActionDoc>,
          _isc.getType<_iqtttd7u.CampusStats>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ip1007r5.PhotoClaim>,
          _isc.getType<_i5gn949l.RedemptionDoc>,
          _isc.getType<_imdnfi0s.RideDoc>,
          _isc.getType<_iowc125v.UserDoc>,
          _isc.getType<_iefa9g6h.ActionDoc?>,
          _isc.getType<_iqtttd7u.CampusStats?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ip1007r5.PhotoClaim?>,
          _isc.getType<_i5gn949l.RedemptionDoc?>,
          _isc.getType<_imdnfi0s.RideDoc?>,
          _isc.getType<_iowc125v.UserDoc?>,
          _isc.getType<List<_i0dglyu2.ActionDoc>>,
          _isc.getType<List<_i5bc0chp.RedemptionDoc>>,
          _isc.getType<List<_izj065pc.RideDoc>>,
          _isc.getType<List<_iklyqoll.UserDoc>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'ActionDoc',
          'CampusStats',
          'Greeting',
          'PhotoClaim',
          'RedemptionDoc',
          'RideDoc',
          'UserDoc',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iefa9g6h.ActionDoc) {
      return _iefa9g6h.ActionDoc.fromJson(data) as T;
    }
    if (t == _iqtttd7u.CampusStats) {
      return _iqtttd7u.CampusStats.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ip1007r5.PhotoClaim) {
      return _ip1007r5.PhotoClaim.fromJson(data) as T;
    }
    if (t == _i5gn949l.RedemptionDoc) {
      return _i5gn949l.RedemptionDoc.fromJson(data) as T;
    }
    if (t == _imdnfi0s.RideDoc) {
      return _imdnfi0s.RideDoc.fromJson(data) as T;
    }
    if (t == _iowc125v.UserDoc) {
      return _iowc125v.UserDoc.fromJson(data) as T;
    }
    if (t == _isc.getType<_iefa9g6h.ActionDoc?>()) {
      return (data != null ? _iefa9g6h.ActionDoc.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqtttd7u.CampusStats?>()) {
      return (data != null ? _iqtttd7u.CampusStats.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ip1007r5.PhotoClaim?>()) {
      return (data != null ? _ip1007r5.PhotoClaim.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5gn949l.RedemptionDoc?>()) {
      return (data != null ? _i5gn949l.RedemptionDoc.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_imdnfi0s.RideDoc?>()) {
      return (data != null ? _imdnfi0s.RideDoc.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iowc125v.UserDoc?>()) {
      return (data != null ? _iowc125v.UserDoc.fromJson(data) : null) as T;
    }
    if (t == List<_i0dglyu2.ActionDoc>) {
      return (data as List)
              .map((e) => deserialize<_i0dglyu2.ActionDoc>(e))
              .toList()
          as T;
    }
    if (t == List<_i5bc0chp.RedemptionDoc>) {
      return (data as List)
              .map((e) => deserialize<_i5bc0chp.RedemptionDoc>(e))
              .toList()
          as T;
    }
    if (t == List<_izj065pc.RideDoc>) {
      return (data as List)
              .map((e) => deserialize<_izj065pc.RideDoc>(e))
              .toList()
          as T;
    }
    if (t == List<_iklyqoll.UserDoc>) {
      return (data as List)
              .map((e) => deserialize<_iklyqoll.UserDoc>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iefa9g6h.ActionDoc => 'ActionDoc',
      _iqtttd7u.CampusStats => 'CampusStats',
      _izw8z7ou.Greeting => 'Greeting',
      _ip1007r5.PhotoClaim => 'PhotoClaim',
      _i5gn949l.RedemptionDoc => 'RedemptionDoc',
      _imdnfi0s.RideDoc => 'RideDoc',
      _iowc125v.UserDoc => 'UserDoc',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'green_campus.',
        '',
      );
    }

    switch (data) {
      case _iefa9g6h.ActionDoc():
        return 'ActionDoc';
      case _iqtttd7u.CampusStats():
        return 'CampusStats';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ip1007r5.PhotoClaim():
        return 'PhotoClaim';
      case _i5gn949l.RedemptionDoc():
        return 'RedemptionDoc';
      case _imdnfi0s.RideDoc():
        return 'RideDoc';
      case _iowc125v.UserDoc():
        return 'UserDoc';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'ActionDoc') {
      return deserialize<_iefa9g6h.ActionDoc>(data['data']);
    }
    if (dataClassName == 'CampusStats') {
      return deserialize<_iqtttd7u.CampusStats>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'PhotoClaim') {
      return deserialize<_ip1007r5.PhotoClaim>(data['data']);
    }
    if (dataClassName == 'RedemptionDoc') {
      return deserialize<_i5gn949l.RedemptionDoc>(data['data']);
    }
    if (dataClassName == 'RideDoc') {
      return deserialize<_imdnfi0s.RideDoc>(data['data']);
    }
    if (dataClassName == 'UserDoc') {
      return deserialize<_iowc125v.UserDoc>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('green_campus', this);
    _iacc.Protocol().registerHostProtocol('green_campus', this);
  }

  @override
  String getModuleName() => 'green_campus';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
