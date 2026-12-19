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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/action_endpoint.dart' as _ijw7ga6v;
import '../endpoints/admin_endpoint.dart' as _i5t1w2d2;
import '../endpoints/ai_endpoint.dart' as _igsjf4zh;
import '../endpoints/carpool_endpoint.dart' as _iuvqi2ij;
import '../endpoints/home_endpoint.dart' as _irvjcuq7;
import '../endpoints/rewards_endpoint.dart' as _i8yqs4fz;
import '../endpoints/user_endpoint.dart' as _iymy5306;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'action': _ijw7ga6v.ActionEndpoint()
        ..initialize(
          server,
          'action',
          null,
        ),
      'admin': _i5t1w2d2.AdminEndpoint()
        ..initialize(
          server,
          'admin',
          null,
        ),
      'ai': _igsjf4zh.AiEndpoint()
        ..initialize(
          server,
          'ai',
          null,
        ),
      'carpool': _iuvqi2ij.CarpoolEndpoint()
        ..initialize(
          server,
          'carpool',
          null,
        ),
      'home': _irvjcuq7.HomeEndpoint()
        ..initialize(
          server,
          'home',
          null,
        ),
      'rewards': _i8yqs4fz.RewardsEndpoint()
        ..initialize(
          server,
          'rewards',
          null,
        ),
      'user': _iymy5306.UserEndpoint()
        ..initialize(
          server,
          'user',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['action'] = _is.EndpointConnector(
      name: 'action',
      endpoint: endpoints['action']!,
      methodConnectors: {
        'addAction': _is.MethodConnector(
          name: 'addAction',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'userName': _is.ParameterDescription(
              name: 'userName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'actionType': _is.ParameterDescription(
              name: 'actionType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'co2Saved': _is.ParameterDescription(
              name: 'co2Saved',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'points': _is.ParameterDescription(
              name: 'points',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'proofPhotoUrl': _is.ParameterDescription(
              name: 'proofPhotoUrl',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'bin': _is.ParameterDescription(
              name: 'bin',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'detail': _is.ParameterDescription(
              name: 'detail',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'photoHash': _is.ParameterDescription(
              name: 'photoHash',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['action'] as _ijw7ga6v.ActionEndpoint).addAction(
                    session,
                    params['userId'],
                    params['userName'],
                    params['actionType'],
                    params['co2Saved'],
                    params['points'],
                    params['proofPhotoUrl'],
                    params['bin'],
                    params['detail'],
                    params['photoHash'],
                  ),
        ),
        'flagAction': _is.MethodConnector(
          name: 'flagAction',
          params: {
            'adminEmail': _is.ParameterDescription(
              name: 'adminEmail',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'actionId': _is.ParameterDescription(
              name: 'actionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['action'] as _ijw7ga6v.ActionEndpoint).flagAction(
                    session,
                    params['adminEmail'],
                    params['actionId'],
                  ),
        ),
      },
    );
    connectors['admin'] = _is.EndpointConnector(
      name: 'admin',
      endpoint: endpoints['admin']!,
      methodConnectors: {
        'getRecentSubmissions': _is.MethodConnector(
          name: 'getRecentSubmissions',
          params: {
            'adminEmail': _is.ParameterDescription(
              name: 'adminEmail',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .getRecentSubmissions(
                    session,
                    params['adminEmail'],
                  ),
        ),
        'getAllRedemptions': _is.MethodConnector(
          name: 'getAllRedemptions',
          params: {
            'adminEmail': _is.ParameterDescription(
              name: 'adminEmail',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .getAllRedemptions(
                    session,
                    params['adminEmail'],
                  ),
        ),
      },
    );
    connectors['ai'] = _is.EndpointConnector(
      name: 'ai',
      endpoint: endpoints['ai']!,
      methodConnectors: {
        'classifyWaste': _is.MethodConnector(
          name: 'classifyWaste',
          params: {
            'base64Image': _is.ParameterDescription(
              name: 'base64Image',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ai'] as _igsjf4zh.AiEndpoint).classifyWaste(
                    session,
                    params['base64Image'],
                  ),
        ),
      },
    );
    connectors['carpool'] = _is.EndpointConnector(
      name: 'carpool',
      endpoint: endpoints['carpool']!,
      methodConnectors: {
        'postRide': _is.MethodConnector(
          name: 'postRide',
          params: {
            'driverId': _is.ParameterDescription(
              name: 'driverId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'driverName': _is.ParameterDescription(
              name: 'driverName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'fromId': _is.ParameterDescription(
              name: 'fromId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'toId': _is.ParameterDescription(
              name: 'toId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'fromLat': _is.ParameterDescription(
              name: 'fromLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'fromLon': _is.ParameterDescription(
              name: 'fromLon',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'toLat': _is.ParameterDescription(
              name: 'toLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'toLon': _is.ParameterDescription(
              name: 'toLon',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'seatsTotal': _is.ParameterDescription(
              name: 'seatsTotal',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'meetingPlace': _is.ParameterDescription(
              name: 'meetingPlace',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'vehicleNumber': _is.ParameterDescription(
              name: 'vehicleNumber',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['carpool'] as _iuvqi2ij.CarpoolEndpoint).postRide(
                    session,
                    params['driverId'],
                    params['driverName'],
                    params['fromId'],
                    params['toId'],
                    params['fromLat'],
                    params['fromLon'],
                    params['toLat'],
                    params['toLon'],
                    params['seatsTotal'],
                    params['meetingPlace'],
                    params['vehicleNumber'],
                  ),
        ),
        'getOpenRides': _is.MethodConnector(
          name: 'getOpenRides',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['carpool'] as _iuvqi2ij.CarpoolEndpoint)
                  .getOpenRides(session),
        ),
      },
    );
    connectors['home'] = _is.EndpointConnector(
      name: 'home',
      endpoint: endpoints['home']!,
      methodConnectors: {
        'getStats': _is.MethodConnector(
          name: 'getStats',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['home'] as _irvjcuq7.HomeEndpoint).getStats(
                session,
              ),
        ),
        'getTopStudents': _is.MethodConnector(
          name: 'getTopStudents',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['home'] as _irvjcuq7.HomeEndpoint)
                  .getTopStudents(session),
        ),
      },
    );
    connectors['rewards'] = _is.EndpointConnector(
      name: 'rewards',
      endpoint: endpoints['rewards']!,
      methodConnectors: {
        'redeemPerk': _is.MethodConnector(
          name: 'redeemPerk',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'userName': _is.ParameterDescription(
              name: 'userName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'perkId': _is.ParameterDescription(
              name: 'perkId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'perkName': _is.ParameterDescription(
              name: 'perkName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'cost': _is.ParameterDescription(
              name: 'cost',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rewards'] as _i8yqs4fz.RewardsEndpoint)
                  .redeemPerk(
                    session,
                    params['userId'],
                    params['userName'],
                    params['perkId'],
                    params['perkName'],
                    params['cost'],
                  ),
        ),
        'getMyRedemptions': _is.MethodConnector(
          name: 'getMyRedemptions',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rewards'] as _i8yqs4fz.RewardsEndpoint)
                  .getMyRedemptions(
                    session,
                    params['userId'],
                  ),
        ),
        'hideRedemption': _is.MethodConnector(
          name: 'hideRedemption',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'redemptionId': _is.ParameterDescription(
              name: 'redemptionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rewards'] as _i8yqs4fz.RewardsEndpoint)
                  .hideRedemption(
                    session,
                    params['userId'],
                    params['redemptionId'],
                  ),
        ),
        'adminMarkUsed': _is.MethodConnector(
          name: 'adminMarkUsed',
          params: {
            'adminEmail': _is.ParameterDescription(
              name: 'adminEmail',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'redemptionId': _is.ParameterDescription(
              name: 'redemptionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rewards'] as _i8yqs4fz.RewardsEndpoint)
                  .adminMarkUsed(
                    session,
                    params['adminEmail'],
                    params['redemptionId'],
                  ),
        ),
      },
    );
    connectors['user'] = _is.EndpointConnector(
      name: 'user',
      endpoint: endpoints['user']!,
      methodConnectors: {
        'getOrCreateUser': _is.MethodConnector(
          name: 'getOrCreateUser',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'photoUrl': _is.ParameterDescription(
              name: 'photoUrl',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['user'] as _iymy5306.UserEndpoint).getOrCreateUser(
                    session,
                    params['email'],
                    params['name'],
                    params['photoUrl'],
                  ),
        ),
        'updateProfile': _is.MethodConnector(
          name: 'updateProfile',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'department': _is.ParameterDescription(
              name: 'department',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'year': _is.ParameterDescription(
              name: 'year',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['user'] as _iymy5306.UserEndpoint).updateProfile(
                    session,
                    params['userId'],
                    params['department'],
                    params['year'],
                  ),
        ),
        'isAdmin': _is.MethodConnector(
          name: 'isAdmin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['user'] as _iymy5306.UserEndpoint).isAdmin(
                session,
                params['email'],
              ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
