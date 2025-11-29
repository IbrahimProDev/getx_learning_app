import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

// 🧠 Controller for Image Picker
class ProfileController extends GetxController {
  final ImagePicker _picker = ImagePicker();
  Rx<File?> profileImage = Rx<File?>(null);

  Future<void> pickFromCamera() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) profileImage.value = File(pickedFile.path);
  }

  Future<void> pickFromGallery() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) profileImage.value = File(pickedFile.path);
  }

  void removeImage() => profileImage.value = null;
}

// 🎨 Profile Page UI
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile"),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 30),

            // 🖼️ Profile Image with GetX
            Obx(() {
              final image = controller.profileImage.value;
              return Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 80,
                    backgroundColor: Colors.grey[300],
                    backgroundImage: image != null ? FileImage(image) : null,
                    child: image == null
                        ? const Icon(
                            Icons.person,
                            size: 80,
                            color: Colors.white,
                          )
                        : null,
                  ),
                  Positioned(
                    bottom: 5,
                    right: 5,
                    child: GestureDetector(
                      onTap: () => _showImagePickerDialog(context, controller),
                      child: const CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.blueAccent,
                        child: Icon(Icons.camera_alt, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              );
            }),

            const SizedBox(height: 20),
            const Text(
              "Mohammad Ibrahim",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Flutter Developer | YouTube SEO Expert",
              style: TextStyle(fontSize: 15, color: Colors.grey),
            ),

            const SizedBox(height: 30),
            const Divider(),

            // 📋 User Info Section
            _buildInfoTile(Icons.email, "Email", "md.ibrahimwww@gmail.com"),
            _buildInfoTile(Icons.phone, "Phone", "+8801740802743"),
            _buildInfoTile(
              Icons.location_on,
              "Location",
              "Mirpur,Dhaka, Bangladesh",
            ),

            const SizedBox(height: 20),

            // 🚀 Action Buttons
            ElevatedButton.icon(
              onPressed: () => controller.removeImage(),
              icon: const Icon(Icons.delete_forever),
              label: const Text("Remove Profile Picture"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.yellowAccent,
                minimumSize: const Size(double.infinity, 40),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.logout),
              label: const Text("Logout"),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 243, 115, 123),
                minimumSize: const Size(double.infinity, 40),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🧩 Info Tile Widget
  Widget _buildInfoTile(IconData icon, String title, String value) {
    return ListTile(
      leading: Icon(icon, color: Colors.blueAccent),
      title: Text(title),
      subtitle: Text(value),
    );
  }

  // 📷 Dialog for Camera/Gallery
  void _showImagePickerDialog(
    BuildContext context,
    ProfileController controller,
  ) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        height: 180,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        child: Column(
          children: [
            const Text(
              "Change Profile Picture",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    controller.pickFromCamera();
                    Get.back();
                  },
                  icon: const Icon(Icons.camera_alt),
                  label: const Text("Camera"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 138, 161, 201),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    controller.pickFromGallery();
                    Get.back();
                  },
                  icon: const Icon(Icons.photo),
                  label: const Text("Gallery"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 30, 218, 36),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
