import 'package:flutter/material.dart';

import '../services/profile_service.dart';

class EditProfileScreen extends StatefulWidget {

  final String token;
  final Map<String, dynamic> profile;

  const EditProfileScreen({
    super.key,
    required this.token,
    required this.profile,
  });

  @override
  State<EditProfileScreen> createState() =>
      _EditProfileScreenState();
}

class _EditProfileScreenState
    extends State<EditProfileScreen> {

  late TextEditingController nameController;
  late TextEditingController phoneController;

  late TextEditingController currentPasswordController;
  late TextEditingController newPasswordController;
  late TextEditingController confirmPasswordController;

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(
      text: widget.profile["name"] ?? "",
    );

    phoneController = TextEditingController(
      text: widget.profile["phone"] ?? "",
    );

    currentPasswordController = TextEditingController();

    newPasswordController = TextEditingController();

    confirmPasswordController = TextEditingController();
  }

  Future<void> updateProfile() async {

    setState(() {
      isLoading = true;
    });

    try {

      await ProfileService.updateProfile(

        token: widget.token,

        name: nameController.text.trim(),

        phone: phoneController.text.trim(),
      );

      if (currentPasswordController.text.isNotEmpty &&
          newPasswordController.text.isNotEmpty &&
          confirmPasswordController.text.isNotEmpty) {

        if (newPasswordController.text !=
            confirmPasswordController.text) {

          throw Exception(
            "Passwords do not match",
          );
        }

        await ProfileService.changePassword(

          token: widget.token,

          currentPassword:
          currentPasswordController.text.trim(),

          newPassword:
          newPasswordController.text.trim(),
        );
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(

          content: Text(
            "Profile Updated Successfully",
          ),
        ),
      );

      Navigator.pop(context, true);

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(
          content: Text(
            e.toString(),
          ),
        ),
      );
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFF020617),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        title: const Text("Edit Profile"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: SingleChildScrollView(
          child: Column(

            children: [

              const SizedBox(height: 20),

              TextField(

                controller: nameController,

                style: const TextStyle(
                  color: Colors.white,
                ),

                decoration: InputDecoration(

                  labelText: "Name",

                  labelStyle: const TextStyle(
                    color: Colors.white70,
                  ),

                  filled: true,

                  fillColor:
                  const Color(0xFF0F172A),

                  border: OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(15),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextField(

                controller: phoneController,

                keyboardType:
                TextInputType.phone,

                style: const TextStyle(
                  color: Colors.white,
                ),

                decoration: InputDecoration(

                  labelText: "Phone",

                  labelStyle: const TextStyle(
                    color: Colors.white70,
                  ),

                  filled: true,

                  fillColor:
                  const Color(0xFF0F172A),

                  border: OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(15),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Change Password (Optional)",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              TextField(
                controller: currentPasswordController,
                obscureText: true,
                style: const TextStyle(
                  color: Colors.white,
                ),
                decoration: InputDecoration(
                  labelText: "Current Password",
                  labelStyle: const TextStyle(
                    color: Colors.white70,
                  ),
                  filled: true,
                  fillColor: const Color(0xFF0F172A),
                  border: OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(15),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: newPasswordController,
                obscureText: true,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "New Password",
                  labelStyle: const TextStyle(color: Colors.white70),
                  filled: true,
                  fillColor: const Color(0xFF0F172A),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: confirmPasswordController,
                obscureText: true,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Confirm Password",
                  labelStyle: const TextStyle(color: Colors.white70),
                  filled: true,
                  fillColor: const Color(0xFF0F172A),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              SizedBox(

                width: double.infinity,
                height: 55,

                child: ElevatedButton(

                  onPressed:
                  isLoading
                      ? null
                      : updateProfile,

                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    Colors.blue,
                  ),

                  child:
                  isLoading

                      ? const CircularProgressIndicator(
                    color: Colors.white,
                  )

                      : const Text(

                    "Update Profile",

                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}