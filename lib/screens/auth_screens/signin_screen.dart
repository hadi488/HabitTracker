import 'package:fl_sdp/fl_sdp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habittracker/Ui_helper_widgets/bottom_text_button.dart';
import 'package:habittracker/Ui_helper_widgets/long_buttons.dart';
import 'package:habittracker/controllers/auth_controller/sign_in_controller.dart';
import 'package:habittracker/routes/routes.dart';

import '../../Ui_helper_widgets/inputfields.dart';
import '../../Ui_helper_widgets/password_inputs.dart';
import '../../Ui_helper_widgets/social_buttons.dart';

class SignInScreen extends StatelessWidget {
  SignInScreen({super.key});

  final LoginController controller = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    double h = SDP.height;
    double w = SDP.width;

    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: SDP.padding(all: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(50),
                        boxShadow: [
                          BoxShadow(
                            color: theme.colorScheme.onPrimary.withValues(
                              alpha: 0.3,
                            ),
                            blurRadius: 10,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: Icon(
                          Icons.arrow_back,
                          color: theme.iconTheme.color,
                          size: SDP.sdp(17),
                        ),
                        onPressed: () {
                          Get.back();
                        },
                      ),
                    ),

                    Container(
                      width: SDP.sdp(32),
                      height: SDP.sdp(32),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xffbfa47d), Color(0xffa38b68)],
                        ),
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: h * 0.02),

                // TITLE
                Text(
                  "Welcome Back",
                  style: theme.textTheme.headlineMedium!.copyWith(
                    color: theme.colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: h * 0.005),

                Text(
                  "Login to continue tracking your habits.",
                  style: theme.textTheme.bodyMedium!.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    fontSize: SDP.fontSdp(12),
                  ),
                ),

                SizedBox(height: h * 0.025),

                // FORM
                buildInput(
                  context: context,
                  label: "Email",
                  hint: "Enter your email",
                  controller: controller.emailController,
                ),
                buildPasswordInput(
                  context: context,
                  label: "Password",
                  hint: "Enter your password",
                  controller: controller.passController,
                  isVisible: controller.isPasswordVisible,
                  onToggle: controller.togglePassword,
                ),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      "Forgot Password?",
                      style: TextStyle(
                        color: theme.colorScheme.secondary,
                        fontSize: SDP.fontSdp(10),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: h * 0.02),

                // LOGIN BUTTON
                Obx(
                  () => longButton(
                    "Sign In",
                    Icons.login,
                    controller.isLoading.value ? null : controller.login,
                    isLoading: controller.isLoading.value,
                  ),
                ),

                SizedBox(height: h * 0.04),

                // DIVIDER
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: 0.5,
                        ),
                      ),
                    ),
                    Padding(
                      padding: SDP.padding(horizontal: 10),
                      child: Text(
                        "OR CONTINUE WITH",
                        style: theme.textTheme.bodyMedium!.copyWith(
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.7,
                          ),
                          fontSize: SDP.fontSdp(9),
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: h * 0.03),

                // SOCIAL BUTTONS
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    socialButton(
                      context,
                      Icons.g_mobiledata,
                      controller.loginWithGoogle,
                    ),
                    SizedBox(width: w * 0.04),
                    socialButton(
                      context,
                      Icons.apple,
                      controller.loginWithApple,
                    ),
                  ],
                ),

                SizedBox(height: h * 0.05),

                // FOOTER
                bottomTextButton(
                  context,
                  "Don't have an account? ",
                  " Sign Up",
                  () {
                    Get.toNamed(registerRoute);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
