import 'package:fl_sdp/fl_sdp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habittracker/controllers/profile_controller/edit_profile_controller.dart';

class EditProfileScreen extends StatelessWidget {
  EditProfileScreen({super.key});
  EditProfileController controller = Get.put(EditProfileController());
  final data = Get.arguments;
  @override
  Widget build(BuildContext context) {
    print("Data received in EditProfileScreen: $data");
    print("Name in received data: ${data["name"]}");
    print("Image URL in received data: ${data["imageUrl"]}");
    final theme = Theme.of(context);
    String imageUrl = data["imageUrl"];
    controller.nameController.text = data["name"];
    print(
      "Controller nameController text set to: ${controller.nameController.text}",
    );
    print(
      "Controller selectedImage initial value: ${controller.selectedImage.value}",
    );
    print("Controller imageUrl variable initial value: $imageUrl");

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: theme.iconTheme.color,
            size: SDP.sdp(18),
          ),
          onPressed: Get.back,
        ),
        backgroundColor: theme.appBarTheme.backgroundColor,
        elevation: 0,
        title: Text(
          "Edit Profile",
          style: theme.textTheme.headlineSmall?.copyWith(
            fontSize: SDP.fontSdp(16),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        iconTheme: theme.iconTheme.copyWith(size: SDP.sdp(18)),
      ),

      body: Padding(
        padding: SDP.padding(horizontal: 16),
        child: Column(
          children: [
            SizedBox(height: SDP.sdp(30)),

            /// PROFILE IMAGE
            Obx(
              () => Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    width: SDP.sdp(110),
                    height: SDP.sdp(110),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: controller.selectedImage.value != null
                            ? FileImage(controller.selectedImage.value!)
                            : imageUrl.isNotEmpty
                            ? NetworkImage(imageUrl)
                            : AssetImage("assets/images/defualt_image.png")
                                  as ImageProvider,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  GestureDetector(
                    onTap: controller.pickImage,
                    child: Container(
                      padding: SDP.padding(all: 6),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.camera_alt_outlined,
                        color: theme.colorScheme.onSurface,
                        size: SDP.sdp(20),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: SDP.sdp(30)),

            /// NAME FIELD
            Container(
              padding: SDP.padding(horizontal: 14, vertical: 4),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(SDP.sdp(16)),
              ),
              child: TextField(
                controller: controller.nameController,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontSize: SDP.fontSdp(12),
                  color: theme.colorScheme.onSurface,
                ),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  icon: Icon(
                    Icons.person,
                    color: theme.colorScheme.onSurface,
                    size: SDP.sdp(20),
                  ),
                  hintText: "Your Name",
                  hintStyle: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: SDP.fontSdp(12),
                    color: theme.colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
              ),
            ),

            SizedBox(height: SDP.sdp(30)),

            /// SAVE BUTTON
            Obx(
              () => SizedBox(
                width: double.infinity,
                height: SDP.sdp(45),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(SDP.sdp(16)),
                    ),
                  ),
                  onPressed: () {
                    if (!controller.isLoading.value) {
                      controller.saveProfile();
                    }
                  },
                  child: controller.isLoading.value
                      ? CircularProgressIndicator(
                          color: theme.colorScheme.onPrimary,
                        )
                      : Text(
                          "Save",
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontSize: SDP.fontSdp(14),
                            color: theme.colorScheme.onSurface,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
