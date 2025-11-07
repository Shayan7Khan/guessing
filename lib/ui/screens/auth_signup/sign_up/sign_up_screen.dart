import 'package:flutter/material.dart';
import 'package:flutter_antonx_boilerplate/core/enums/view_state.dart';
import 'package:flutter_antonx_boilerplate/ui/custom_widgets/custom_text_field.dart';
import 'package:flutter_antonx_boilerplate/ui/custom_widgets/rectangular_button.dart';
import 'package:flutter_antonx_boilerplate/ui/screens/auth_signup/sign_up/sign_up_view_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:provider/provider.dart';

class SignUpScreen extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();

  SignUpScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SignUpViewModel(),
      child: Consumer<SignUpViewModel>(
        builder: (context, model, child) => ModalProgressHUD(
          inAsyncCall: model.state == ViewState.busy,
          child: SafeArea(
            child: Scaffold(
              backgroundColor: Colors.white,
              body: Stack(
                children: [
                  Container(
                    // color: Colors.blue,
                  ),

                  ///
                  /// Column Contain app Bar And  User profile Image
                  ///
                  SingleChildScrollView(
                    child: Column(
                      children: [
                        ///
                        /// ========== This Section Contain Back Button And Avatar =============
                        ///
                        Container(
                          decoration: BoxDecoration(
                            
                            border: Border.all(
                              color: Colors.transparent,
                              width: 0.0,
                            ),
                          ),
                          child: Column(
                            children: [
                              const SizedBox(height: 60),
                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 60,
                                  bottom: 24,
                                ),
                                child: Center(
                                  child: Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      CircleAvatar(
                                        radius: 50,
                                        backgroundColor: const Color(
                                          0xFFEFEFEF,
                                        ),
                                        backgroundImage:
                                            (model.signUpBody.image != null)
                                            ? FileImage(model.signUpBody.image!)
                                            : null,
                                        child: (model.signUpBody.image == null)
                                            ? const Icon(
                                                Icons.person,
                                                size: 48,
                                                color: Colors.grey,
                                              )
                                            : null,
                                      ),
                                      Positioned(
                                        right: -4,
                                        bottom: -4,
                                        child: InkWell(
                                          onTap: () {
                                            debugPrint(
                                              'Pick Image button Clicked',
                                            );
                                            model.pickImage();
                                          },
                                          child: Container(
                                            height: 32,
                                            width: 32,
                                            decoration: BoxDecoration(
                                              color: Theme.of(
                                                context,
                                              ).colorScheme.primary,
                                              shape: BoxShape.circle,
                                            ),
                                            child: const Icon(
                                              Icons.add,
                                              size: 18,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        ///
                        /// =============== This Section Contain Login Form ==============
                        ///
                        Stack(
                          children: [
                            Container(
                              height: 100,
                              decoration: BoxDecoration(
                                // color: backgroundColor,
                                border: Border.all(
                                  color: Colors.transparent,
                                  width: 0.0,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 27,
                                horizontal: 31,
                              ),
                              decoration: const BoxDecoration(
                              
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(24),
                                  topLeft: Radius.circular(24),
                                ),
                              ),
                              child: Form(
                                key: _formKey,
                                child: Column(
                                  //                          crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    /// Contain Facebook, google, apple sign Button
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: const [
                                        // SocialAuthButtons(),
                                      ],
                                    ),

                                    const SizedBox(height: 23),

                                    /// user name field
                                    CustomTextField(
                                      controller: model.userNameController,
                                      validator: (val) {
                                        if (val == null || val.length < 1) {
                                          return 'Please enter your user name';
                                        } else {
                                          return null;
                                        }
                                      },
                                      onTap: () {},
                                      onSaved: (val) {
                                        model.signUpBody.name = val;
                                      },
                                      hintText: "Username",
                                      prefixIcon: Icon(
                                        Icons.person,
                                        size: 22.h,
                                        color: const Color(0xFFB1B1B1),
                                      ),
                                    ),

                                    const SizedBox(height: 24),

                                    /// Password field
                                    CustomTextField(
                                      controller: model.passwordController,
                                      obscure: model.passwordVisibility,
                                      validator: (val) {
                                        if (val.length < 1) {
                                          return 'Please enter your password';
                                        } else if (val.length < 8) {
                                          return 'password must include 8 characters';
                                        } else {
                                          return null;
                                        }
                                      },
                                      onTap: () {},
                                      onSaved: (val) {
                                        model.signUpBody.password = val;
                                      },
                                      hintText: "Password",
                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          model.passwordVisibility
                                              ? Icons.visibility_off
                                              : Icons.visibility,
                                          size: 18.h,
                                          color: const Color(0xFFB1B1B1),
                                        ),
                                        onPressed: () {
                                          model.togglePasswordVisibility();
                                        },
                                      ),
                                      prefixIcon: Icon(
                                        Icons.lock,
                                        size: 22.h,
                                        color: const Color(0xFFB1B1B1),
                                      ),
                                    ),

                                    const SizedBox(height: 24),

                                    /// Email field
                                    CustomTextField(
                                      controller: model.emailController,
                                      validator: (val) {
                                        if (!val.toString().trim().isEmail) {
                                          return 'Please Enter a Valid Email';
                                        } else {
                                          return null;
                                        }
                                      },
                                      onTap: () {},
                                      onSaved: (val) {
                                        model.signUpBody.email = val;
                                      },
                                      hintText: "Email",
                                      prefixIcon: Icon(
                                        Icons.email,
                                        size: 22.h,
                                        color: const Color(0xFFB1B1B1),
                                      ),
                                    ),

                                    const SizedBox(height: 100),

                                    Container(
                                      width: 300.w,
                                      height: 45.h,
                                      child: RectangularButton(
                                        backgroundColor: Colors.black,
                                        radius: 15,
                                        text: "Sign Up",
                                        onPressed: () async {
                                          if (_formKey.currentState!
                                              .validate()) {
                                            _formKey.currentState!.save();
                                            model.requestSignUp();
                                          }
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
