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

abstract class CampusStats
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CampusStats._({
    this.id,
    required this.totalCo2,
    required this.totalActions,
    required this.carpoolCo2,
    required this.wetWastePotentialCo2,
  });

  factory CampusStats({
    int? id,
    required double totalCo2,
    required int totalActions,
    required double carpoolCo2,
    required double wetWastePotentialCo2,
  }) = _CampusStatsImpl;

  factory CampusStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusStats(
      id: jsonSerialization['id'] as int?,
      totalCo2: (jsonSerialization['totalCo2'] as num).toDouble(),
      totalActions: jsonSerialization['totalActions'] as int,
      carpoolCo2: (jsonSerialization['carpoolCo2'] as num).toDouble(),
      wetWastePotentialCo2: (jsonSerialization['wetWastePotentialCo2'] as num)
          .toDouble(),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  double totalCo2;

  int totalActions;

  double carpoolCo2;

  double wetWastePotentialCo2;

  /// Returns a shallow copy of this [CampusStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CampusStats copyWith({
    int? id,
    double? totalCo2,
    int? totalActions,
    double? carpoolCo2,
    double? wetWastePotentialCo2,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusStats',
      if (id != null) 'id': id,
      'totalCo2': totalCo2,
      'totalActions': totalActions,
      'carpoolCo2': carpoolCo2,
      'wetWastePotentialCo2': wetWastePotentialCo2,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusStats',
      if (id != null) 'id': id,
      'totalCo2': totalCo2,
      'totalActions': totalActions,
      'carpoolCo2': carpoolCo2,
      'wetWastePotentialCo2': wetWastePotentialCo2,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampusStatsImpl extends CampusStats {
  _CampusStatsImpl({
    int? id,
    required double totalCo2,
    required int totalActions,
    required double carpoolCo2,
    required double wetWastePotentialCo2,
  }) : super._(
         id: id,
         totalCo2: totalCo2,
         totalActions: totalActions,
         carpoolCo2: carpoolCo2,
         wetWastePotentialCo2: wetWastePotentialCo2,
       );

  /// Returns a shallow copy of this [CampusStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CampusStats copyWith({
    Object? id = _Undefined,
    double? totalCo2,
    int? totalActions,
    double? carpoolCo2,
    double? wetWastePotentialCo2,
  }) {
    return CampusStats(
      id: id is int? ? id : this.id,
      totalCo2: totalCo2 ?? this.totalCo2,
      totalActions: totalActions ?? this.totalActions,
      carpoolCo2: carpoolCo2 ?? this.carpoolCo2,
      wetWastePotentialCo2: wetWastePotentialCo2 ?? this.wetWastePotentialCo2,
    );
  }
}
