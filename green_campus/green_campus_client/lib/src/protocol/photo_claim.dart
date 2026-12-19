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

abstract class PhotoClaim
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PhotoClaim._({
    this.id,
    required this.photoHash,
    required this.userId,
    required this.createdAt,
  });

  factory PhotoClaim({
    int? id,
    required String photoHash,
    required String userId,
    required DateTime createdAt,
  }) = _PhotoClaimImpl;

  factory PhotoClaim.fromJson(Map<String, dynamic> jsonSerialization) {
    return PhotoClaim(
      id: jsonSerialization['id'] as int?,
      photoHash: jsonSerialization['photoHash'] as String,
      userId: jsonSerialization['userId'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String photoHash;

  String userId;

  DateTime createdAt;

  /// Returns a shallow copy of this [PhotoClaim]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PhotoClaim copyWith({
    int? id,
    String? photoHash,
    String? userId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PhotoClaim',
      if (id != null) 'id': id,
      'photoHash': photoHash,
      'userId': userId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PhotoClaim',
      if (id != null) 'id': id,
      'photoHash': photoHash,
      'userId': userId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PhotoClaimImpl extends PhotoClaim {
  _PhotoClaimImpl({
    int? id,
    required String photoHash,
    required String userId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         photoHash: photoHash,
         userId: userId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PhotoClaim]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PhotoClaim copyWith({
    Object? id = _Undefined,
    String? photoHash,
    String? userId,
    DateTime? createdAt,
  }) {
    return PhotoClaim(
      id: id is int? ? id : this.id,
      photoHash: photoHash ?? this.photoHash,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
