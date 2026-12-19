/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class ActionDoc
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ActionDoc._({
    this.id,
    required this.userId,
    required this.userName,
    required this.actionType,
    required this.co2Saved,
    required this.points,
    required this.proofPhotoUrl,
    required this.status,
    required this.createdAt,
    this.bin,
    this.detail,
    this.flaggedAt,
  });

  factory ActionDoc({
    int? id,
    required String userId,
    required String userName,
    required String actionType,
    required double co2Saved,
    required int points,
    required String proofPhotoUrl,
    required String status,
    required DateTime createdAt,
    String? bin,
    String? detail,
    DateTime? flaggedAt,
  }) = _ActionDocImpl;

  factory ActionDoc.fromJson(Map<String, dynamic> jsonSerialization) {
    return ActionDoc(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String,
      userName: jsonSerialization['userName'] as String,
      actionType: jsonSerialization['actionType'] as String,
      co2Saved: (jsonSerialization['co2Saved'] as num).toDouble(),
      points: jsonSerialization['points'] as int,
      proofPhotoUrl: jsonSerialization['proofPhotoUrl'] as String,
      status: jsonSerialization['status'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      bin: jsonSerialization['bin'] as String?,
      detail: jsonSerialization['detail'] as String?,
      flaggedAt: jsonSerialization['flaggedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['flaggedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String userId;

  String userName;

  String actionType;

  double co2Saved;

  int points;

  String proofPhotoUrl;

  String status;

  DateTime createdAt;

  String? bin;

  String? detail;

  DateTime? flaggedAt;

  /// Returns a shallow copy of this [ActionDoc]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ActionDoc copyWith({
    int? id,
    String? userId,
    String? userName,
    String? actionType,
    double? co2Saved,
    int? points,
    String? proofPhotoUrl,
    String? status,
    DateTime? createdAt,
    String? bin,
    String? detail,
    DateTime? flaggedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ActionDoc',
      if (id != null) 'id': id,
      'userId': userId,
      'userName': userName,
      'actionType': actionType,
      'co2Saved': co2Saved,
      'points': points,
      'proofPhotoUrl': proofPhotoUrl,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (bin != null) 'bin': bin,
      if (detail != null) 'detail': detail,
      if (flaggedAt != null) 'flaggedAt': flaggedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ActionDoc',
      if (id != null) 'id': id,
      'userId': userId,
      'userName': userName,
      'actionType': actionType,
      'co2Saved': co2Saved,
      'points': points,
      'proofPhotoUrl': proofPhotoUrl,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (bin != null) 'bin': bin,
      if (detail != null) 'detail': detail,
      if (flaggedAt != null) 'flaggedAt': flaggedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ActionDocImpl extends ActionDoc {
  _ActionDocImpl({
    int? id,
    required String userId,
    required String userName,
    required String actionType,
    required double co2Saved,
    required int points,
    required String proofPhotoUrl,
    required String status,
    required DateTime createdAt,
    String? bin,
    String? detail,
    DateTime? flaggedAt,
  }) : super._(
         id: id,
         userId: userId,
         userName: userName,
         actionType: actionType,
         co2Saved: co2Saved,
         points: points,
         proofPhotoUrl: proofPhotoUrl,
         status: status,
         createdAt: createdAt,
         bin: bin,
         detail: detail,
         flaggedAt: flaggedAt,
       );

  /// Returns a shallow copy of this [ActionDoc]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ActionDoc copyWith({
    Object? id = _Undefined,
    String? userId,
    String? userName,
    String? actionType,
    double? co2Saved,
    int? points,
    String? proofPhotoUrl,
    String? status,
    DateTime? createdAt,
    Object? bin = _Undefined,
    Object? detail = _Undefined,
    DateTime? flaggedAt = const _isc.$UndefinedDateTime(),
  }) {
    return ActionDoc(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      actionType: actionType ?? this.actionType,
      co2Saved: co2Saved ?? this.co2Saved,
      points: points ?? this.points,
      proofPhotoUrl: proofPhotoUrl ?? this.proofPhotoUrl,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      bin: bin is String? ? bin : this.bin,
      detail: detail is String? ? detail : this.detail,
      flaggedAt: flaggedAt is _isc.UndefinedSentinel
          ? this.flaggedAt
          : flaggedAt,
    );
  }
}
