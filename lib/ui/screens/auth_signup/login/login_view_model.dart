import 'package:flutter/widgets.dart';
import 'package:flutter_antonx_boilerplate/core/enums/view_state.dart';
import 'package:flutter_antonx_boilerplate/core/models/body/login_body.dart';
import 'package:flutter_antonx_boilerplate/core/models/responses/auth_response.dart';
import 'package:flutter_antonx_boilerplate/core/others/base_view_model.dart';
import 'package:flutter_antonx_boilerplate/core/services/auth_service.dart';
import 'package:flutter_antonx_boilerplate/locator.dart';
// Navigation is handled in the LoginScreen; keep ViewModel focused on logic
import 'package:logger/logger.dart';

class LoginViewModel extends BaseViewModel {
  final log = Logger();
  bool isRememberMe = false;
  final AuthService authService = locator<AuthService>();
  LoginBody loginBody = LoginBody();
  late AuthResponse response;

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool passwordVisibility = true;

  void togglePasswordVisibility() {
    setState(ViewState.busy);
    passwordVisibility = !passwordVisibility;
    setState(ViewState.idle);
  }

  Future<void> requestLogin() async {
    final email = loginBody.email?.trim() ?? '';
    final password = loginBody.password?.trim() ?? '';

    if (email.isEmpty) {
      response = AuthResponse(false, error: 'Email is required');
      return;
    }
    if (password.isEmpty) {
      response = AuthResponse(false, error: 'Password is required');
      return;
    }

    setState(ViewState.busy);
    try {
      response = await authService.loginWithEmailAndPassword(
        LoginBody(email: email, password: password),
      );
    } catch (e) {
      response = AuthResponse(false, error: e.toString());
    } finally {
      setState(ViewState.idle);
    }
  }

  void toggleIsRememberMe() {
    debugPrint('@toggleIsRememberMe: isRememberMe: $isRememberMe');
    isRememberMe = !isRememberMe;
    notifyListeners();
  }
}
