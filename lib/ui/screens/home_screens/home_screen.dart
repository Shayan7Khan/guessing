import 'package:flutter/material.dart';
import 'package:flutter_antonx_boilerplate/ui/screens/home_screens/home_screen_view_model.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:flutter_antonx_boilerplate/core/enums/view_state.dart';
import 'package:flutter_antonx_boilerplate/ui/screens/auth_signup/login/login_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HomeScreenViewModel(),
      child: Consumer<HomeScreenViewModel>(builder: (context, model, child) {
        return ModalProgressHUD(
          inAsyncCall: model.state == ViewState.busy,
          child: SafeArea(
            child: Scaffold(
              appBar: AppBar(
                title: const Text('Home Screen'),
                actions: [
                  IconButton(
                    onPressed: () async {
                      await model.logout();
                     Get.offAll(LoginScreen());
                    },
                    icon: const Icon(Icons.logout),
                  )
                ],
              ),
              body: const Center(child: Text('Welcome')),
            ),
          ),
        );
      }),
    );

    
  }
}
