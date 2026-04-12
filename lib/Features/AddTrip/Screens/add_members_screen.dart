import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:trippzo/Common/Widgets/Custom_button.dart';
import 'package:trippzo/Common/Widgets/custom_back_button2.dart';
import 'package:trippzo/Features/AddTrip/Screens/group_name.dart';

class AddMembersScreen extends StatefulWidget {
  const AddMembersScreen({super.key});

  @override
  State<AddMembersScreen> createState() => _AddMembersScreenState();
}

class _AddMembersScreenState extends State<AddMembersScreen> {
  List<Contact> contacts = [];
  Set<String> selectedIds = {};

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchContacts();
  }

  Future<void> fetchContacts() async {
    setState(() {
      isLoading = true;
    });

    final permission = await FlutterContacts.requestPermission(readonly: true);

    if (!permission) {
      setState(() {
        isLoading = false;
      });
      return;
    }

    final data = await FlutterContacts.getContacts(
      withProperties: true,
      withPhoto: true,
    );

    setState(() {
      contacts = data;
      isLoading = false; // ✅ stop loading
    });
  }

  void toggleSelect(Contact contact) {
    setState(() {
      if (selectedIds.contains(contact.id)) {
        selectedIds.remove(contact.id);
      } else {
        selectedIds.add(contact.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDEDED),
      body: SafeArea(
        child: Column(
          children: [
            // 🔝 Header
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CustomBackButton2(),
                  const SizedBox(width: 20),
                  const Text(
                    "Add People to group",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            // 🔍 Search UI
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "search",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            SizedBox(height: 10),

            if (selectedIds.isNotEmpty)
              SizedBox(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: contacts
                      .where((c) => selectedIds.contains(c.id))
                      .map((contact) {
                        final name = contact.displayName ?? "No Name";

                        return Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: Column(
                            children: [
                              Stack(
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

                                  Positioned(
                                    right: -2,
                                    top: -2,
                                    child: GestureDetector(
                                      onTap: () => toggleSelect(contact),
                                      child: const CircleAvatar(
                                        radius: 10,
                                        backgroundColor: Colors.red,
                                        child: Icon(
                                          Icons.close,
                                          size: 12,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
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
                      })
                      .toList(),
                ),
              ),

            const SizedBox(height: 10),

            // 📋 Contact List
            Expanded(
              child: isLoading
              // 🔄 LOADING UI
                  ? const Center(
                child: CircularProgressIndicator(),
              )

              // ❌ EMPTY STATE
                  : contacts.isEmpty
                  ? const Center(child: Text("No contacts found"))

              // ✅ DATA LIST
                  : ListView.builder(
                itemCount: contacts.length,
                itemBuilder: (context, index) {
                  final contact = contacts[index];
                  final isSelected =
                  selectedIds.contains(contact.id);

                  final name = contact.displayName ?? "No Name";

                  final phone = contact.phones.isNotEmpty
                      ? contact.phones.first.number
                      : "No number";

                  return ListTile(
                    onTap: () => toggleSelect(contact),

                    leading: contact.photo != null
                        ? CircleAvatar(
                      backgroundImage:
                      MemoryImage(contact.photo!),
                    )
                        : CircleAvatar(
                      child: Text(
                        name.isNotEmpty ? name[0] : "?",
                      ),
                    ),

                    title: Text(name),
                    subtitle: Text(phone),

                    trailing: isSelected
                        ? const Icon(Icons.check_circle,
                        color: Colors.blue)
                        : const Icon(
                        Icons.radio_button_unchecked),
                  );
                },
              ),
            ),

            // 🔵 Button
            Padding(
              padding: const EdgeInsets.all(16),
              child: GestureDetector(
                onTap: () {
                  final selected = contacts
                      .where((c) => selectedIds.contains(c.id))
                      .toList();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => GroupName(selectedContacts: selected),
                    ),
                  );

                  Navigator.pop(context, selected);
                },
                child: CustomButton(
                  text: "Add People",
                  onPressed: () {
                    final selected = contacts
                        .where((c) => selectedIds.contains(c.id))
                        .toList();

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => GroupName(selectedContacts: selected),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
