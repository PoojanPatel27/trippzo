import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:slide_to_act/slide_to_act.dart';
import 'package:trippzo/Features/AddTrip/Screens/select_date.dart';
import 'package:trippzo/Features/AddTrip/Screens/select_destination.dart';
import 'package:trippzo/common/widgets/custom_text.dart';
import 'package:trippzo/core/constants/colors.dart';
import 'package:trippzo/main.dart';
import '../../../Common/Widgets/cutom_back_button1.dart';
import '../../TripDashboard/Screens/expense.dart';
import '../Widgets/trip_input_title.dart';
import 'add_members_screen.dart';

class AddTrip extends StatefulWidget {
  const AddTrip({super.key});

  @override
  State<AddTrip> createState() => _AddTripState();
}

class _AddTripState extends State<AddTrip> {
  String selectedDestination = "Select your Destination ?";
  DateTime? startDate;
  DateTime? endDate;
  String? budget;
  bool isConfirmed = false;

  String groupName = "";
  List<Contact> members = [];

  String formatDate(DateTime? date) {
    if (date == null) return "--/--/----";
    return "${date.day.toString().padLeft(2, '0')}/"
        "${date.month.toString().padLeft(2, '0')}/"
        "${date.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20),

                // 🔙 Header
                Row(
                  children: const [
                    CustomBackButton1(),
                    SizedBox(width: 10),
                    CustomText(
                      text: "Add Trip",
                      size: 16,
                      weight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ],
                ),

                const SizedBox(height: 80),

                const CustomText(
                  text: "Add Trip",
                  size: 20,
                  weight: FontWeight.w600,
                  color: Colors.white,
                ),

                const SizedBox(height: 30),

                // 📍 Destination
                TripInputTile(
                  text: selectedDestination,
                  onTap: () async {
                    final selected = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SelectDestination(),
                      ),
                    );

                    if (selected != null) {
                      setState(() {
                        selectedDestination = selected;
                      });
                    }
                  },
                ),

                const SizedBox(height: 15),

                // 📅 Date
                TripInputTile(
                  text: startDate == null
                      ? "Select your Date ?"
                      : "Deport : ${formatDate(startDate)}\nReturn : ${formatDate(endDate)}",
                  onTap: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SelectDate(
                          initialStart: startDate,
                          initialEnd: endDate,
                        ),
                      ),
                    );

                    if (result != null) {
                      setState(() {
                        startDate = result["start"];
                        endDate = result["end"];
                      });
                    }
                  },
                ),

                const SizedBox(height: 15),

                // 👥 Members (INPUT FIELD ONLY INITIALLY)
                TripInputTile(
                  text: groupName.isEmpty
                      ? "Add members ?"
                      : groupName,
                  onTap: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AddMembersScreen(),
                      ),
                    );

                    if (result != null) {
                      setState(() {
                        groupName = result["groupName"];
                        members = result["members"];
                      });
                    }
                  },
                ),

                const SizedBox(height: 10),

                // 🔥 SHOW ONLY AFTER SELECTION
                if (members.isNotEmpty)
                  GestureDetector(
                    onTap: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AddMembersScreen(),
                        ),
                      );

                      if (result != null) {
                        setState(() {
                          groupName = result["groupName"];
                          members = result["members"];
                        });
                      }
                    },

                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),

                      child: Column(
                        children: [

                          const Text(
                            "Members",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 10),

                          // 🔥 SCROLLABLE MEMBERS LIST
                          SizedBox(
                            height: 120,
                            child: ListView.builder(
                              itemCount: members.length,
                              itemBuilder: (context, index) {
                                final contact = members[index];
                                final name = contact.displayName ?? "No Name";

                                return Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 6),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [

                                      CircleAvatar(
                                        radius: 14,
                                        backgroundImage: contact.photo != null
                                            ? MemoryImage(contact.photo!)
                                            : null,
                                        child: contact.photo == null
                                            ? Text(
                                          name[0],
                                          style: const TextStyle(fontSize: 10),
                                        )
                                            : null,
                                      ),

                                      const SizedBox(width: 10),

                                      Text(
                                        name,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),

                          const SizedBox(height: 8),

                          // ➕ Add more
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                radius: 14,
                                backgroundColor: Colors.white,
                                child: Icon(Icons.add, size: 16),
                              ),
                              SizedBox(width: 8),
                              Text(
                                "Add more",
                                style: TextStyle(fontSize: 13),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                const SizedBox(height: 15),

                // 💰 Budget
                TripInputTile(
                  text: budget == null
                      ? "Add Budget ?"
                      : "Budget   Rs. $budget",
                  onTap: showBudgetDialog,
                ),

                const SizedBox(height: 20),

                if (isFormComplete()) ...[
                  const SizedBox(height: 20),

                  Builder(
                    builder: (context) {
                      final GlobalKey<SlideActionState> _key = GlobalKey();

                      return SlideAction(
                        key: _key,
                        height: 55,
                        borderRadius: 30,
                        elevation: 0,

                        innerColor: Colors.white,

                        outerColor:
                        isConfirmed ? Colors.green : Colors.grey.shade300,

                        text: isConfirmed ? "Confirmed" : "Slide To confirm",

                        textStyle: TextStyle(
                          color: isConfirmed ? Colors.white : Colors.black54,
                          fontWeight: FontWeight.w600,
                        ),

                          onSubmit: () async {
                            setState(() {
                              isConfirmed = true;
                            });

                            final prefs = await SharedPreferences.getInstance();

                            // ✅ Save basic trip data
                            await prefs.setString("destination", selectedDestination);
                            await prefs.setString("budget", budget ?? "0");
                            await prefs.setString("groupName", groupName);

                            // 🔥 Save members
                            List<String> memberNames =
                            members.map((e) => e.displayName ?? "No Name").toList();
                            await prefs.setStringList("members", memberNames);

                            // 🔥 Save dates (IMPORTANT)
                            if (startDate != null) {
                              await prefs.setString("startDate", startDate!.toIso8601String());
                            }
                            if (endDate != null) {
                              await prefs.setString("endDate", endDate!.toIso8601String());
                            }

                            // 👉 Navigate
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const MyHomePage(),
                              ),
                            );
                          }
                      );
                    },
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
  void showBudgetDialog() {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text("Enter Budget"),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              hintText: "Enter amount",
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  budget = controller.text;
                });
                Navigator.pop(context);
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  bool isFormComplete() {
    return selectedDestination != "Select your Destination ?" &&
        startDate != null &&
        endDate != null &&
        members.isNotEmpty &&
        budget != null &&
        budget!.isNotEmpty;
  }

}