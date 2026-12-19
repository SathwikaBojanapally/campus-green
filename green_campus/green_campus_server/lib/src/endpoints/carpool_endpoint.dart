import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../util/green_logic.dart';

class CarpoolEndpoint extends Endpoint {
  Future<RideDoc?> postRide(
    Session session,
    int driverId,
    String driverName,
    String fromId,
    String toId,
    double fromLat,
    double fromLon,
    double toLat,
    double toLon,
    int seatsTotal,
    String? meetingPlace,
    String? vehicleNumber,
  ) async {
    final distance = GreenLogic.haversineKm(fromLat, fromLon, toLat, toLon);
    final co2PerRider = distance * 0.113;

    var ride = RideDoc(
      driverId: driverId.toString(),
      driverName: driverName,
      fromId: fromId,
      toId: toId,
      departAt: DateTime.now().add(const Duration(hours: 1)),
      seatsTotal: seatsTotal,
      seatsLeft: seatsTotal,
      ridersJson: '[]',
      status: 'open',
      confirmationsJson: '{}',
      awardedJson: '{}',
      distanceKm: distance,
      co2PerRider: co2PerRider,
      meetingPlace: meetingPlace ?? '',
      vehicleNumber: vehicleNumber ?? '',
      createdAt: DateTime.now(),
    );

    return await RideDoc.db.insertRow(session, ride);
  }

  Future<List<RideDoc>> getOpenRides(Session session) async {
    final rides = await RideDoc.db.find(
      session,
      where: (t) => t.status.equals('open'),
    );
    rides.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return rides;
  }
}
