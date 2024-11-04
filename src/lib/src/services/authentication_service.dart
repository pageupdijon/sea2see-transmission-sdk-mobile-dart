import 'package:amazon_cognito_identity_dart_2/cognito.dart';

class AuthenticationService {
  static final AuthenticationService _instance =
      AuthenticationService._internal();

  String? _poolId;
  String? _clientId;
  CognitoUserPool? _userPool;
  CognitoUser? _cognitoUser;
  CognitoUserSession? _cognitoUserSession;

  // Singleton constructor
  factory AuthenticationService() {
    return _instance;
  }

  AuthenticationService._internal();

  void initialize(String poolId, String clientId) {
    _poolId = poolId;
    _clientId = clientId;
  }

  String? get currentToken =>
      _cognitoUserSession?.getAccessToken().getJwtToken();

  Future<bool> signInUser(String username, String password) async {
    // Check existing valid session first
    final existingSession = _isSessionsStillValid();
    if (existingSession) {
      return existingSession;
    }

    // Initialize Cognito objects
    _userPool = CognitoUserPool(_poolId!, _clientId!);
    _cognitoUser = CognitoUser(username, _userPool!);

    try {
      _cognitoUserSession = await _cognitoUser!.authenticateUser(
          AuthenticationDetails(username: username, password: password));
      await _cognitoUser!.cacheTokens();

      final token = _cognitoUserSession?.getAccessToken().getJwtToken();
      final refreshToken = _cognitoUserSession?.refreshToken?.token;
      final expirationDate =
          _cognitoUserSession?.getAccessToken().getExpiration();

      if (token != null && refreshToken != null && expirationDate != null) {
        return true;
      }
    } catch (_) {
      rethrow;
    }

    return false;
  }

  bool _isSessionsStillValid() {
    if (_cognitoUserSession?.isValid() ?? false) {
      final token = _cognitoUserSession?.getAccessToken().getJwtToken();
      final refreshToken = _cognitoUserSession?.refreshToken?.token;
      final expirationDate =
          _cognitoUserSession?.getAccessToken().getExpiration();

      if (token != null && refreshToken != null && expirationDate != null) {
        return true;
      }
    }
    return false;
  }

  Future<bool> signOutUser() async {
    try {
      await _cognitoUser?.signOut();
      await _cognitoUser?.clearCachedTokens();
      _userPool = null;
      _cognitoUser = null;
      _cognitoUserSession = null;
      return true;
    } catch (_) {
      rethrow;
    }
  }

  Future<bool> refreshToken() async {
    try {
      if (_cognitoUserSession?.refreshToken != null) {
        await _cognitoUser?.refreshSession(_cognitoUserSession!.refreshToken!);
        return true;
      }
      return false;
    } catch (_) {
      rethrow;
    }
  }
}
