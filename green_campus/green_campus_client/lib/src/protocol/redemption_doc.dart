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

abstract class RedemptionDoc
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RedemptionDoc._({
    this.id,
    required this.userId,
    required this.userName,
    required this.perkId,
    required this.perkName,
    required this.pointsCost,
    required this.code,
    required this.status,
    required this.hidden,
    required this.createdAt,
  });

  factory RedemptionDoc({
    int? id,
    required String userId,
    required String userName,
    required String perkId,
    required String perkName,
    required int pointsCost,
    required String code,
    required String status,
    required bool hidden,
    required DateTime createdAt,
  }) = _RedemptionDocImpl;

  factory RedemptionDoc.fromJson(Map<String, dynamic> jsonSerialization) {
    return RedemptionDoc(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String,
      userName: jsonSerialization['userName'] as String,
      perkId: jsonSerialization['perkId'] as String,
      perkName: jsonSerialization['perkName'] as String,
      pointsCost: jsonSerialization['pointsCost'] as int,
      code: jsonSerialization['code'] as String,
      status: jsonSerialization['status'] as String,
      hidden: _isc.BoolJsonExtension.fromJson(jsonSerialization['hidden']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String userId;

  String userName;

  String perkId;

  String perkName;

  int pointsCost;

  String code;

  String status;

  bool hidden;

  DateTime createdAt;

  /// Returns a shallow copy of this [RedemptionDoc]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RedemptionDoc copyWith({
    int? id,
    String? userId,
    String? userName,
    String? perkId,
    String? perkName,
    int? pointsCost,
    String? code,
    String? status,
    bool? hidden,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RedemptionDoc',
      if (id != null) 'id': id,
      'userId': userId,
      'userName': userName,
      'perkId': perkId,
      'perkName': perkName,
      'pointsCost': pointsCost,
      'code': code,
      'status': status,
      'hidden': hidden,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RedemptionDoc',
      if (id != null) 'id': id,
      'userId': userId,
      'userName': userName,
      'perkId': perkId,
      'perkName': perkName,
      'pointsCost': pointsCost,
      'code': code,
      'status': status,
      'hidden': hidden,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RedemptionDocImpl extends RedemptionDoc {
  _RedemptionDocImpl({
    int? id,
    required String userId,
    required String userName,
    required String perkId,
    required String perkName,
    required int pointsCost,
    required String code,
    required String status,
    required bool hidden,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         userName: userName,
         perkId: perkId,
         perkName: perkName,
         pointsCost: pointsCost,
         code: code,
         status: status,
         hidden: hidden,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RedemptionDoc]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RedemptionDoc copyWith({
    Object? id = _Undefined,
    String? userId,
    String? userName,
    String? perkId,
    String? perkName,
    int? pointsCost,
    String? code,
    String? status,
    bool? hidden,
    DateTime? createdAt,
  }) {
    return RedemptionDoc(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      perkId: perkId ?? this.perkId,
      perkName: perkName ?? this.perkName,
      pointsCost: pointsCost ?? this.pointsCost,
      code: code ?? this.code,
      status: status ?? this.status,
      hidden: hidden ?? this.hidden,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
