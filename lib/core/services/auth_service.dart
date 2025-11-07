import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_antonx_boilerplate/core/models/body/login_body.dart';
import 'package:flutter_antonx_boilerplate/core/models/body/signup_body.dart';
import 'package:flutter_antonx_boilerplate/core/models/other_models/user_profile.dart';
import 'package:flutter_antonx_boilerplate/core/models/responses/auth_response.dart';
import 'package:flutter_antonx_boilerplate/core/models/user.dart';
import 'package:flutter_antonx_boilerplate/core/others/logger_customizations/custom_logger.dart';
// import 'package:flutter_antonx_boilerplate/core/services/database_service.dart';
// import 'package:flutter_antonx_boilerplate/core/services/device_info_service.dart';
// import 'package:flutter_antonx_boilerplate/core/services/mock_database_service.dart';
// import 'package:flutter_antonx_boilerplate/locator.dart';
import 'package:logger/logger.dart';

///
/// [AuthService] class contains all authentication related logic with following
/// methods:
///
/// [doSetup]: This method contains all the initial authentication like checking
/// login status, onboarding status and other related initial app flow setup.
///
/// [signupWithEmailAndPassword]: This method is used for signup with email and password.
///
/// [signupWithApple]:
///
/// [signupWithGmail]:
///
/// [signupWithFacebook]:
///
/// [logout]:
///

class AuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  late bool isLogin;
  // final _dbService = locator<DatabaseService>();
  // final _mockDbService = locator<MockDatabaseService>();
  UserProfile? userProfile;
  CurrentUser? currentUser;
  String? fcmToken;
  static final Logger log = CustomLogger(className: 'AuthService');

  //ye function check kr raha k user logged in ha ya nai.....
  Future<void> doSetup() async {
    log.d('Setting up authentication...');

    _firebaseAuth.authStateChanges().listen((User? firebaseUser) {
      if (firebaseUser != null) {
        currentUser = CurrentUser(
          id: firebaseUser.uid,
          email: firebaseUser.email,
          name: firebaseUser.displayName,
        );
        isLogin = true;
        log.d('User is logged in: ${firebaseUser.email}');
      } else {
        firebaseUser = null;
        isLogin = false;
        log.d('User is not logged in');
      }
    });
  }

  //fucntion to sign in user
  Future<AuthResponse> signupWithEmailAndPassword(SignUpBody body) async {
    try {
      log.d('Attempting signup for: ${body.email}');
      final credentials = await _firebaseAuth.createUserWithEmailAndPassword(
        email: body.email!,
        password: body.password!,
      );

      if (credentials.user != null) {
        currentUser = CurrentUser(
          id: credentials.user!.uid,
          email: credentials.user!.email,
          name: credentials.user!.displayName,
        );

        isLogin = true;
        log.d('User signed up successfully: ${body.email}');
      }
      return AuthResponse(true);
    } on FirebaseAuthException catch (e) {
      log.e('Firebase signup error: ${e.code} - ${e.message}');
      return AuthResponse(false, error: (e));
    } catch (e) {
      log.e('Signup error: $e');
      return AuthResponse(false, error: 'Signup failed. Please try again.');
    }
  }

  //function to login user
  Future<AuthResponse> loginWithEmailAndPassword(LoginBody body) async {
    try {
      log.d('Attempting to login...');
      final loginCredentials = await _firebaseAuth.signInWithEmailAndPassword(
        email: body.email!,
        password: body.password!,
      );
      if (loginCredentials.user != null) {
        currentUser = CurrentUser(
          id: loginCredentials.user!.uid,
          email: loginCredentials.user!.email,
          name: loginCredentials.user!.displayName,
        );
      }
      return AuthResponse(true);
    } on FirebaseAuthException catch (e) {
      log.d('Firebase login error: ${e.code} - ${e.message}');
      return AuthResponse(false, error: (e));
    } catch (e) {
      log.d('Login error: $e');
      return AuthResponse(false, error: 'Login failed. Please try again.');
    }
  }

  //function to logout user
  Future<void> logout() async {
    log.d('Logging out..');
    isLogin = false;
    userProfile = null;
    currentUser = null;

    try {
      await _firebaseAuth.signOut();
      log.d('LoggedOut Successfully');
    } catch (e) {
      log.e('Error clearing FCM token: $e');
    }

    log.d('User logged out successfully');
  }
}
