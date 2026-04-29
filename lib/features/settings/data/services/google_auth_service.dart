import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {
  static final _signIn = GoogleSignIn(
    scopes: [
      'email',
      'https://www.googleapis.com/auth/drive.file',
    ],
  );

  static GoogleSignInAccount? _currentUser;

  static GoogleSignInAccount? get currentUser => _currentUser;
  static bool get isSignedIn => _currentUser != null;

  static Future<void> initialize() async {
    _signIn.onCurrentUserChanged.listen((account) {
      _currentUser = account;
    });
    _currentUser = await _signIn.signInSilently();
  }

  static Future<GoogleSignInAccount?> signIn() async {
    _currentUser = await _signIn.signIn();
    return _currentUser;
  }

  static Future<void> signOut() async {
    await _signIn.signOut();
    _currentUser = null;
  }

  static Future<Map<String, String>?> getAuthHeaders() async {
    final account = _currentUser;
    if (account == null) return null;
    final auth = await account.authentication;
    return {
      'Authorization': 'Bearer ${auth.accessToken}',
      'Content-Type': 'application/json',
    };
  }
}
