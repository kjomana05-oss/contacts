import 'package:contact/models/contact_model.dart';
import 'package:contact/ui/screens/widgets/add_contact_bottom_sheet.dart';
import 'package:contact/ui/screens/widgets/contact_card.dart';
import 'package:contact/ui/screens/widgets/floating.dart';
import 'package:contact/ui/screens/widgets/place_holder_widget.dart';
import 'package:contact/utils/app_assets.dart';
import 'package:contact/utils/app_color.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<ContactModel> contactList = [];

  Future<void> _openAddContactSheet() async {
    final ContactModel? result = await showModalBottomSheet<ContactModel>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColor.darkBlueColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => const AddContactBottomSheet(),
    );

    if (result != null) {
      setState(() {
        contactList.add(result);
      });
    }
  }

  void _deleteLastContact() {
    if (contactList.isNotEmpty) {
      setState(() {
        contactList.removeLast();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColor.darkBlueColor,
      appBar: AppBar(
        backgroundColor: AppColor.transparentColor,
        leadingWidth: width * 0.3,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Image.asset(AppAssets.routeLogo),
        ),
      ),
      body: contactList.isEmpty
          ? const PlaceHolderWidget()
          : GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: contactList.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.72,
        ),
        itemBuilder: (context, index) {
          final item = contactList[index];
          return ContactCard(
            contact: item,
            onDelete: () {
              setState(() {
                contactList.removeAt(index);
              });
            },
          );
        },
      ),
      floatingActionButton: Floating(
        deleteContact: _deleteLastContact,
        addContact: _openAddContactSheet,
      ),
    );
  }
}