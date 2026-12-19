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

abstract class RideDoc
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideDoc._({
    this.id,
    required this.driverId,
    required this.driverName,
    required this.fromId,
    required this.toId,
    required this.departAt,
    required this.seatsTotal,
    required this.seatsLeft,
    required this.ridersJson,
    required this.status,
    required this.confirmationsJson,
    required this.awardedJson,
    required this.distanceKm,
    required this.co2PerRider,
    required this.meetingPlace,
    required this.vehicleNumber,
    required this.createdAt,
  });

  factory RideDoc({
    int? id,
    required String driverId,
    required String driverName,
    required String fromId,
    required String toId,
    required DateTime departAt,
    required int seatsTotal,
    required int seatsLeft,
    required String ridersJson,
    required String status,
    required String confirmationsJson,
    required String awardedJson,
    required double distanceKm,
    required double co2PerRider,
    required String meetingPlace,
    required String vehicleNumber,
    required DateTime createdAt,
  }) = _RideDocImpl;

  factory RideDoc.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideDoc(
      id: jsonSerialization['id'] as int?,
      driverId: jsonSerialization['driverId'] as String,
      driverName: jsonSerialization['driverName'] as String,
      fromId: jsonSerialization['fromId'] as String,
      toId: jsonSerialization['toId'] as String,
      departAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['departAt'],
      ),
      seatsTotal: jsonSerialization['seatsTotal'] as int,
      seatsLeft: jsonSerialization['seatsLeft'] as int,
      ridersJson: jsonSerialization['ridersJson'] as String,
      status: jsonSerialization['status'] as String,
      confirmationsJson: jsonSerialization['confirmationsJson'] as String,
      awardedJson: jsonSerialization['awardedJson'] as String,
      distanceKm: (jsonSerialization['distanceKm'] as num).toDouble(),
      co2PerRider: (jsonSerialization['co2PerRider'] as num).toDouble(),
      meetingPlace: jsonSerialization['meetingPlace'] as String,
      vehicleNumber: jsonSerialization['vehicleNumber'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String driverId;

  String driverName;

  String fromId;

  String toId;

  DateTime departAt;

  int seatsTotal;

  int seatsLeft;

  String ridersJson;

  String status;

  String confirmationsJson;

  String awardedJson;

  double distanceKm;

  double co2PerRider;

  String meetingPlace;

  String vehicleNumber;

  DateTime createdAt;

  /// Returns a shallow copy of this [RideDoc]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideDoc copyWith({
    int? id,
    String? driverId,
    String? driverName,
    String? fromId,
    String? toId,
    DateTime? departAt,
    int? seatsTotal,
    int? seatsLeft,
    String? ridersJson,
    String? status,
    String? confirmationsJson,
    String? awardedJson,
    double? distanceKm,
    double? co2PerRider,
    String? meetingPlace,
    String? vehicleNumber,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideDoc',
      if (id != null) 'id': id,
      'driverId': driverId,
      'driverName': driverName,
      'fromId': fromId,
      'toId': toId,
      'departAt': departAt.toJson(),
      'seatsTotal': seatsTotal,
      'seatsLeft': seatsLeft,
      'ridersJson': ridersJson,
      'status': status,
      'confirmationsJson': confirmationsJson,
      'awardedJson': awardedJson,
      'distanceKm': distanceKm,
      'co2PerRider': co2PerRider,
      'meetingPlace': meetingPlace,
      'vehicleNumber': vehicleNumber,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideDoc',
      if (id != null) 'id': id,
      'driverId': driverId,
      'driverName': driverName,
      'fromId': fromId,
      'toId': toId,
      'departAt': departAt.toJson(),
      'seatsTotal': seatsTotal,
      'seatsLeft': seatsLeft,
      'ridersJson': ridersJson,
      'status': status,
      'confirmationsJson': confirmationsJson,
      'awardedJson': awardedJson,
      'distanceKm': distanceKm,
      'co2PerRider': co2PerRider,
      'meetingPlace': meetingPlace,
      'vehicleNumber': vehicleNumber,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideDocImpl extends RideDoc {
  _RideDocImpl({
    int? id,
    required String driverId,
    required String driverName,
    required String fromId,
    required String toId,
    required DateTime departAt,
    required int seatsTotal,
    required int seatsLeft,
    required String ridersJson,
    required String status,
    required String confirmationsJson,
    required String awardedJson,
    required double distanceKm,
    required double co2PerRider,
    required String meetingPlace,
    required String vehicleNumber,
    required DateTime createdAt,
  }) : super._(
         id: id,
         driverId: driverId,
         driverName: driverName,
         fromId: fromId,
         toId: toId,
         departAt: departAt,
         seatsTotal: seatsTotal,
         seatsLeft: seatsLeft,
         ridersJson: ridersJson,
         status: status,
         confirmationsJson: confirmationsJson,
         awardedJson: awardedJson,
         distanceKm: distanceKm,
         co2PerRider: co2PerRider,
         meetingPlace: meetingPlace,
         vehicleNumber: vehicleNumber,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideDoc]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideDoc copyWith({
    Object? id = _Undefined,
    String? driverId,
    String? driverName,
    String? fromId,
    String? toId,
    DateTime? departAt,
    int? seatsTotal,
    int? seatsLeft,
    String? ridersJson,
    String? status,
    String? confirmationsJson,
    String? awardedJson,
    double? distanceKm,
    double? co2PerRider,
    String? meetingPlace,
    String? vehicleNumber,
    DateTime? createdAt,
  }) {
    return RideDoc(
      id: id is int? ? id : this.id,
      driverId: driverId ?? this.driverId,
      driverName: driverName ?? this.driverName,
      fromId: fromId ?? this.fromId,
      toId: toId ?? this.toId,
      departAt: departAt ?? this.departAt,
      seatsTotal: seatsTotal ?? this.seatsTotal,
      seatsLeft: seatsLeft ?? this.seatsLeft,
      ridersJson: ridersJson ?? this.ridersJson,
      status: status ?? this.status,
      confirmationsJson: confirmationsJson ?? this.confirmationsJson,
      awardedJson: awardedJson ?? this.awardedJson,
      distanceKm: distanceKm ?? this.distanceKm,
      co2PerRider: co2PerRider ?? this.co2PerRider,
      meetingPlace: meetingPlace ?? this.meetingPlace,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
