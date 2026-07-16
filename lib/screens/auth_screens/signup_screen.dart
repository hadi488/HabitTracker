import 'package:fl_sdp/fl_sdp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habittracker/Ui_helper_widgets/bottom_text_button.dart';
import 'package:habittracker/Ui_helper_widgets/long_buttons.dart';
import 'package:habittracker/controllers/auth_controller/create_account_controller.dart';
import 'package:habittracker/routes/routes.dart';
import 'package:habittracker/utilities/theme_settings.dart';

import '../../Ui_helper_widgets/inputfields.dart';
import '../../Ui_helper_widgets/password_inputs.dart';
import '../../Ui_helper_widgets/social_buttons.dart';

class CreateAccountScreen extends StatelessWidget {
  CreateAccountScreen({super.key});

  final CreateAccountController controller = Get.put(CreateAccountController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    double h = SDP.height;
    double w = SDP.width;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: SDP.padding(all: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: SDP.sdp(34),
                      height: SDP.sdp(34),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(SDP.sdp(50)),
                        boxShadow: [
                          BoxShadow(
                            color: theme.colorScheme.onPrimary.withValues(
                              alpha: 0.3,
                            ),
                            blurRadius: SDP.sdp(10),
                            offset: const Offset(2, 2),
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
                          Get.toNamed(mainIntroRoute);
                        },
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        Get..to(() => ThemeSettings());
                        print("Theme settings tapped");
                        // Get.back();
                      },
                      child: Container(
                        width: SDP.sdp(32),
                        height: SDP.sdp(32),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xffbfa47d), Color(0xffa38b68)],
                          ),
                          borderRadius: BorderRadius.circular(SDP.sdp(50)),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: SDP.height * 0.02),

                // TITLE
                Text(
                  "Create Account",
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                    fontSize: SDP.fontSdp(22),
                  ),
                ),

                SizedBox(height: h * 0.005),

                Text(
                  "Start building better habits today.",
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    fontSize: SDP.fontSdp(12),
                  ),
                ),

                SizedBox(height: h * 0.025),

                // FORM
                buildInput(
                  context: context,
                  label: "Full Name",
                  hint: "Enter your full name",
                  controller: controller.nameController,
                ),
                buildInput(
                  context: context,
                  label: "Email",
                  hint: "Enter your email address",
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

                buildPasswordInput(
                  context: context,
                  label: "Confirm Password",
                  hint: "Confirm your password",
                  controller: controller.confirmPassController,
                  isVisible: controller.isConfirmPasswordVisible,
                  onToggle: controller.toggleConfirmPassword,
                ),

                SizedBox(height: h * 0.02),
                Obx(
                  () => longButton(
                    "Sign Up",
                    Icons.arrow_forward,
                    controller.isLoading.value ? null : controller.signup,
                    isLoading: controller.isLoading.value,
                  ),
                ),

                // SIGN UP BUTTON
                SizedBox(height: h * 0.03),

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

                SizedBox(height: h * 0.026),

                // SOCIAL BUTTONS
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    socialButton(
                      context,
                      Icons.g_mobiledata,
                      controller.signUpWithGoogle,
                    ),
                    SizedBox(width: SDP.width * 0.03),
                    socialButton(
                      context,
                      Icons.apple,
                      controller.signUpWithApple,
                    ),
                  ],
                ),

                SizedBox(height: h * 0.02),

                // FOOTER
                bottomTextButton(
                  context,
                  "Already have an account? ",
                  " Login",
                  () {
                    Get.toNamed(loginRoute);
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
