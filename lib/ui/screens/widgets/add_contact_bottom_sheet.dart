import 'dart:io';

import 'package:contact/models/contact_model.dart';
import 'package:contact/ui/screens/widgets/custom_text_form_filed.dart';
import 'package:contact/utils/app_assets.dart';
import 'package:contact/utils/app_color.dart';
import 'package:contact/utils/image_picker_utils.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class AddContactBottomSheet extends StatefulWidget {
  const AddContactBottomSheet({super.key});

  @override
  State<AddContactBottomSheet> createState() => _AddContactBottomSheetState();
}

class _AddContactBottomSheetState extends State<AddContactBottomSheet> {
  File? pickedImage;
  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController phoneController;
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    emailController = TextEditingController();
    phoneController = TextEditingController();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  void _onEnterUser() {
    if (formKey.currentState?.validate() ?? false) {
      final newContact = ContactModel(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        image: pickedImage,
      );
      Navigator.pop(context, newContact);
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: 16 + bottomInset,
      ),
      decoration: BoxDecoration(
        color: AppColor.darkBlueColor,
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(24),
          topLeft: Radius.circular(24),
        ),
      ),
      child: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                spacing: 10,
                children: [
                  Expanded(
                    flex: 4,
                    child: Container(
                      height: height * 0.15,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColor.goldColor),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: pickedImage == null
                          ? Center(
                              child: GestureDetector(
                                onTap: () async {
                                  pickedImage =
                                      await ImagePickerUtils.cameraPicker();
                                  if (pickedImage != null) {
                                    setState(() {});
                                  }
                                },
                                child: Lottie.asset(
                                  AppAssets.animation_image_picker,
                                ),
                              ),
                            )
                          : ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.file(
                                pickedImage!,
                                fit: BoxFit.cover,
                              ),
                            ),
                    ),
                  ),
                  Expanded(
                    flex: 5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ValueListenableBuilder(
                          valueListenable: nameController,
                          builder: (context, value, child) {
                            return Text(
                              value.text.isEmpty ? 'User Name' : value.text,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: AppColor.goldColor,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            );
                          },
                        ),
                        Divider(color: AppColor.goldColor),
                        ValueListenableBuilder(
                          valueListenable: emailController,
                          builder: (context, value, child) {
                            return Text(
                              value.text.isEmpty ? 'User Email' : value.text,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: AppColor.goldColor,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            );
                          },
                        ),
                        Divider(color: AppColor.goldColor),
                        ValueListenableBuilder(
                          valueListenable: phoneController,
                          builder: (context, value, child) {
                            return Text(
                              value.text.isEmpty ? 'User Phone' : value.text,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: AppColor.goldColor,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.02),
              CustomTextFormField(
                hintText: "Enter your name",
                controller: nameController,
              ),
              SizedBox(height: height * 0.01),
              CustomTextFormField(
                hintText: "Enter your email",
                controller: emailController,
              ),
              SizedBox(height: height * 0.01),
              CustomTextFormField(
                hintText: "Enter your phone",
                controller: phoneController,
              ),
              SizedBox(height: height * 0.01),
              ElevatedButton(
                onPressed: _onEnterUser,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.goldColor,
                  foregroundColor: AppColor.darkBlueColor,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  "Enter User",
                  style: TextStyle(fontWeight: FontWeight.w400, fontSize: 20),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
