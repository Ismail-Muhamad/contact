import 'dart:io';

import 'package:contact/app_colors.dart';
import 'package:contact/images.dart';
import 'package:contact/models/user.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

File? userImage;
final ImagePicker picker = ImagePicker();
TextEditingController nameController = TextEditingController();
TextEditingController emailController = TextEditingController();
TextEditingController phoneController = TextEditingController();

class BottomSheetWidget {
  static Future<User?> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: StatefulBuilder(
            builder: (context, setState) {
              return Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.darkBlue,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(40),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      /// indicator
                      Container(
                        width: 60,
                        height: 6,
                        decoration: BoxDecoration(
                          color: AppColors.white.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),

                      const SizedBox(height: 16),

                      /// user preview
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () async {
                                await pickImage();
                                setState(() {});
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(28),
                                  border: Border.all(
                                    width: 1,
                                    color: AppColors.gold,
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(28),
                                  child: userImage == null
                                      ? Image.asset(
                                          Images.user,
                                          height: 146,
                                          width: 146,
                                          fit: BoxFit.cover,
                                        )
                                      : Image.file(
                                          userImage!,
                                          height: 146,
                                          width: 146,
                                          fit: BoxFit.cover,
                                        ),
                                ),
                              ),
                            ),

                            const SizedBox(width: 16),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _underlineText(
                                    txt: nameController.text.isEmpty
                                        ? "User Name"
                                        : nameController.text,
                                  ),
                                  _underlineText(
                                    txt: emailController.text.isEmpty
                                        ? "example@email.com"
                                        : emailController.text,
                                  ),
                                  _underlineText(
                                    txt: phoneController.text.isEmpty
                                        ? "+200000000000"
                                        : phoneController.text,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      /// text fields
                      const SizedBox(height: 16),
                      _textField(
                        hint: "Enter User Name",
                        controller: nameController,
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 8),
                      _textField(
                        hint: "Enter User Email",
                        controller: emailController,
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 8),
                      _textField(
                        hint: "Enter User Phone",
                        controller: phoneController,
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 32),

                      /// enter user button
                      Container(
                        width: double.infinity,
                        height: 60,
                        decoration: BoxDecoration(
                          color: AppColors.gold,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.gold,
                            foregroundColor: AppColors.darkBlue,
                            elevation: 0,
                            textStyle: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          onPressed: () {
                            // add user to list
                            Navigator.pop(
                              context,
                              User(
                                name: nameController.text,
                                email: emailController.text,
                                phone: phoneController.text,
                                img: userImage!.path,
                              ),
                            );

                            // clear text fields
                            nameController.clear();
                            emailController.clear();
                            phoneController.clear();
                            userImage = null;

                            // print all users
                            users.forEach((element) {
                              debugPrint(element.name);
                              debugPrint(element.email);
                              debugPrint(element.phone);
                              debugPrint(element.img);
                              debugPrint(
                                "------------------------------------",
                              );
                            });
                          },
                          child: const Text("Enter user"),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  /// pick image
  static Future<void> pickImage() async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      userImage = File(image.path);
    }
  }

  /// underline text
  static Widget _underlineText({required String txt}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          style: const TextStyle(
            color: AppColors.gold,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          txt,
        ),
        Container(height: 1, color: AppColors.gold),
        const SizedBox(height: 10),
      ],
    );
  }

  /// text field
  static Widget _textField({
    required String hint,
    required TextEditingController controller,
    required Function(String) onChanged,
  }) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.gold, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.gold, width: 2),
        ),
      ),
    );
  }
}
