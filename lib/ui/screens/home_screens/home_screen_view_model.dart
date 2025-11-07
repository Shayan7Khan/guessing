import 'package:flutter_antonx_boilerplate/core/enums/view_state.dart';
import 'package:flutter_antonx_boilerplate/core/others/base_view_model.dart';
import 'package:flutter_antonx_boilerplate/core/services/auth_service.dart';
import 'package:flutter_antonx_boilerplate/locator.dart';

class HomeScreenViewModel extends BaseViewModel {
  final AuthService _authService = locator<AuthService>();

  Future<void> logout() async {
    setState(ViewState.busy);
    try {
      await _authService.logout();
    } finally {
      setState(ViewState.idle);
    }
  }
}
