import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:trippzo/Common/Widgets/custom_back_button2.dart';
import 'package:trippzo/Core/Constants/colors.dart';

class GroupName extends StatefulWidget {
  final List<Contact> selectedContacts;

  const GroupName({super.key, required this.selectedContacts});

  @override
  State<GroupName> createState() => _GroupNameState();
}

class _GroupNameState extends State<GroupName> {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
          
              // 🔙 Header
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CustomBackButton2(),
                    const SizedBox(width: 20),
                    const Text(
                      "Name Your group",
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
          
              // ✏️ Input
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  controller: controller,
                  maxLength: 30,
                  decoration: InputDecoration(
                    hintText: "Enter your group name",
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
          
              // 🔵 Create button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GestureDetector(
                  // ✅ FIXED CREATE
                  onTap: () {
                    Navigator.pop(context); // close GroupName
          
                    Navigator.pop(context, {
                      "groupName": controller.text,
                      "members": widget.selectedContacts,
                    }); // send data to AddTrip
                  },
                  child: Container(
                    height: 45,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2FA8CC),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const Center(
                      child: Text(
                        "create",
                        style:
                        TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ),
              ),
          
              const SizedBox(height: 20),
          
              // 👥 Members count
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "${widget.selectedContacts.length} members",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
          
              const SizedBox(height: 10),
          
              // 👤 Members list
              SizedBox(
                height: 90,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: widget.selectedContacts.length,
                  itemBuilder: (context, index) {
                    final contact = widget.selectedContacts[index];
                    final name = contact.displayName ?? "No Name";
          
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundImage: contact.photo != null
                                ? MemoryImage(contact.photo!)
                                : null,
                            child: contact.photo == null
                                ? Text(name[0])
                                : null,
                          ),
                          const SizedBox(height: 5),
                          SizedBox(
                            width: 60,
                            child: Text(
                              name,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
          
              SizedBox(height: 150),
          
              Center(
                child: Opacity(
                  opacity: 0.4,
                  child: Image.asset(
                    "assets/images/group_travell.png",
                    height: 200,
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