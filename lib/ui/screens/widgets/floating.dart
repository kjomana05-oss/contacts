import 'package:contact/utils/app_color.dart';
import 'package:flutter/material.dart';

class Floating extends StatelessWidget {
  final Function addContact;
  final Function deleteContact;

  const Floating({
    super.key,
    required this.addContact,
    required this.deleteContact,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      mainAxisAlignment: .end,
      children: [
        FloatingActionButton(
          onPressed: () {
            deleteContact();
          },
          tooltip: "Delete Last Contact",
          backgroundColor: AppColor.redColor,
          child: Icon(Icons.delete, color: AppColor.whiteColor),
        ),

        FloatingActionButton(
          onPressed: () {
            addContact();
          },
          tooltip: "Add Contact",
          backgroundColor: AppColor.goldColor,
          child: Icon(Icons.add, color: AppColor.darkBlueColor),
        ),
      ],
    );
  }
}
