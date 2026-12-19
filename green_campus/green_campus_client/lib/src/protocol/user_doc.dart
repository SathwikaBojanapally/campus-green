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

abstract class UserDoc
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserDoc._({
    this.id,
    required this.email,
    required this.name,
    required this.photoUrl,
    required this.department,
    required this.year,
    required this.lifetimePoints,
    required this.lifetimeCo2,
    required this.pointsSpent,
    required this.createdAt,
    required this.onboarded,
  });

  factory UserDoc({
    int? id,
    required String email,
    required String name,
    required String photoUrl,
    required String department,
    required String year,
    required int lifetimePoints,
    required double lifetimeCo2,
    required int pointsSpent,
    required DateTime createdAt,
    required bool onboarded,
  }) = _UserDocImpl;

  factory UserDoc.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserDoc(
      id: jsonSerialization['id'] as int?,
      email: jsonSerialization['email'] as String,
      name: jsonSerialization['name'] as String,
      photoUrl: jsonSerialization['photoUrl'] as String,
      department: jsonSerialization['department'] as String,
      year: jsonSerialization['year'] as String,
      lifetimePoints: jsonSerialization['lifetimePoints'] as int,
      lifetimeCo2: (jsonSerialization['lifetimeCo2'] as num).toDouble(),
      pointsSpent: jsonSerialization['pointsSpent'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      onboarded: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['onboarded'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String email;

  String name;

  String photoUrl;

  String department;

  String year;

  int lifetimePoints;

  double lifetimeCo2;

  int pointsSpent;

  DateTime createdAt;

  bool onboarded;

  /// Returns a shallow copy of this [UserDoc]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserDoc copyWith({
    int? id,
    String? email,
    String? name,
    String? photoUrl,
    String? department,
    String? year,
    int? lifetimePoints,
    double? lifetimeCo2,
    int? pointsSpent,
    DateTime? createdAt,
    bool? onboarded,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserDoc',
      if (id != null) 'id': id,
      'email': email,
      'name': name,
      'photoUrl': photoUrl,
      'department': department,
      'year': year,
      'lifetimePoints': lifetimePoints,
      'lifetimeCo2': lifetimeCo2,
      'pointsSpent': pointsSpent,
      'createdAt': createdAt.toJson(),
      'onboarded': onboarded,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserDoc',
      if (id != null) 'id': id,
      'email': email,
      'name': name,
      'photoUrl': photoUrl,
      'department': department,
      'year': year,
      'lifetimePoints': lifetimePoints,
      'lifetimeCo2': lifetimeCo2,
      'pointsSpent': pointsSpent,
      'createdAt': createdAt.toJson(),
      'onboarded': onboarded,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserDocImpl extends UserDoc {
  _UserDocImpl({
    int? id,
    required String email,
    required String name,
    required String photoUrl,
    required String department,
    required String year,
    required int lifetimePoints,
    required double lifetimeCo2,
    required int pointsSpent,
    required DateTime createdAt,
    required bool onboarded,
  }) : super._(
         id: id,
         email: email,
         name: name,
         photoUrl: photoUrl,
         department: department,
         year: year,
         lifetimePoints: lifetimePoints,
         lifetimeCo2: lifetimeCo2,
         pointsSpent: pointsSpent,
         createdAt: createdAt,
         onboarded: onboarded,
       );

  /// Returns a shallow copy of this [UserDoc]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserDoc copyWith({
    Object? id = _Undefined,
    String? email,
    String? name,
    String? photoUrl,
    String? department,
    String? year,
    int? lifetimePoints,
    double? lifetimeCo2,
    int? pointsSpent,
    DateTime? createdAt,
    bool? onboarded,
  }) {
    return UserDoc(
      id: id is int? ? id : this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      photoUrl: photoUrl ?? this.photoUrl,
      department: department ?? this.department,
      year: year ?? this.year,
      lifetimePoints: lifetimePoints ?? this.lifetimePoints,
      lifetimeCo2: lifetimeCo2 ?? this.lifetimeCo2,
      pointsSpent: pointsSpent ?? this.pointsSpent,
      createdAt: createdAt ?? this.createdAt,
      onboarded: onboarded ?? this.onboarded,
    );
  }
}
