import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trippzo/Common/Widgets/Custom_button.dart';

class AddExpense extends StatefulWidget {
  const AddExpense({super.key});

  @override
  State<AddExpense> createState() => _AddExpenseState();
}

class _AddExpenseState extends State<AddExpense> {
  String amount = "0.00";
  int selectedCategory = 0;

  String selectedDate = "Today";
  String paidBy = "You";
  String note = "";

  String splitOption = "Evenly among the group";
  String splitType = "Evenly";
  List<String> selectedMembers = [];

  List<String> members = [];

  DateTime? tripStart;
  DateTime? tripEnd;

  String location = "";

  File? selectedImage;

  @override
  void initState() {
    super.initState();
    loadMembers();
    loadTripDates();
  }

  void loadMembers() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? storedMembers = prefs.getStringList("members");

    setState(() {
      if (storedMembers != null && storedMembers.isNotEmpty) {
        members = ["You", ...storedMembers];
      } else {
        members = ["You"];
      }
    });
  }

  void loadTripDates() async {
    final prefs = await SharedPreferences.getInstance();

    String? start = prefs.getString("startDate");
    String? end = prefs.getString("endDate");

    if (start != null && end != null) {
      setState(() {
        tripStart = DateTime.parse(start);
        tripEnd = DateTime.parse(end);
      });
    }
  }

  // Amount input
  void enterAmount() {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: AlertDialog(
            title: const Text("Enter Amount"),
            content: SingleChildScrollView(
              child: TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                autofocus: true,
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
                    amount = controller.text.isEmpty ? "0.00" : controller.text;
                  });
                  Navigator.pop(context);
                },
                child: const Text("Save"),
              )
            ],
          ),
        );
      },
    );
  }

  //  Date picker (WITH RANGE)
  void pickDate() async {
    final prefs = await SharedPreferences.getInstance();

    String? start = prefs.getString("startDate");
    String? end = prefs.getString("endDate");

    if (start == null || end == null) {
      DateTime now = DateTime.now();

      DateTime? picked = await showDatePicker(
        context: context,
        initialDate: now,
        firstDate: DateTime(2000),
        lastDate: DateTime(2100),
      );

      if (picked != null) {
        setState(() {
          selectedDate =
          "${picked.day}/${picked.month}/${picked.year}";
        });
      }
      return;
    }

    DateTime tripStart = DateTime.parse(start);
    DateTime tripEnd = DateTime.parse(end);

    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: tripStart,
      firstDate: tripStart,
      lastDate: tripEnd,
    );

    if (picked != null) {
      setState(() {
        selectedDate =
        "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  //  Paid By
  void selectPaidBy() {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: members.map((member) {
            return ListTile(
              title: Text(member),
              onTap: () {
                setState(() {
                  paidBy = member;
                });
                Navigator.pop(context);
              },
            );
          }).toList(),
        );
      },
    );
  }

  void enterLocation() {
    TextEditingController controller =
    TextEditingController(text: location);

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Add Location"),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: "Enter location",
            ),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel")),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  location = controller.text;
                });
                Navigator.pop(context);
              },
              child: const Text("Save"),
            )
          ],
        );
      },
    );
  }

  //  Note
  void enterNote() {
    TextEditingController controller =
    TextEditingController(text: note);

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Add Note"),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: "Enter note",
            ),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel")),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  note = controller.text;
                });
                Navigator.pop(context);
              },
              child: const Text("Save"),
            )
          ],
        );
      },
    );
  }

  void pickImageFromGallery() async {
    final picker = ImagePicker();

    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80, // optional
    );

    if (picked == null) {
      print("No image selected");
      return;
    }

    setState(() {
      selectedImage = File(picked.path);
    });
  }

  void pickImageFromCamera() async {
    final picker = ImagePicker();

    final picked = await picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );

    if (picked == null) return;

    setState(() {
      selectedImage = File(picked.path);
    });
  }

  void showImagePickerOptions() {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              ListTile(
                leading: Icon(Icons.camera_alt),
                title: Text("Camera"),
                onTap: () {
                  Navigator.pop(context);
                  pickImageFromCamera();
                },
              ),

              ListTile(
                leading: Icon(Icons.photo),
                title: Text("Gallery"),
                onTap: () {
                  Navigator.pop(context);
                  pickImageFromGallery();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  String getCategoryName() {
    switch (selectedCategory) {
      case 0:
        return "travel";
      case 1:
        return "hotel";
      case 2:
        return "food";
      case 3:
        return "shopping";
      case 4:
        return "other";
      default:
        return "other";
    }
  }

  void saveExpense() async {
    final prefs = await SharedPreferences.getInstance();

    // VALIDATION
    if (amount.isEmpty || amount == "0.00" || amount == "0") {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter amount")),
      );
      return;
    }

    if (selectedDate.isEmpty || selectedDate == "Today") {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select date")),
      );
      return;
    }

    // RESET OLD SETTLEMENTS
    await prefs.remove("settled");

    List<String> expenses = prefs.getStringList("expenses") ?? [];

    double totalAmount =
        double.tryParse(amount.isEmpty ? "0" : amount) ?? 0;

    Map<String, double> splitData = {};

    // EVEN SPLIT
    if (splitType == "Evenly") {
      double perHead =
      members.isEmpty ? 0 : totalAmount / members.length;

      for (var m in members) {
        splitData[m] = perHead;
      }
    }

    // UNEVEN SPLIT
    else {
      double perHead = selectedMembers.isEmpty
          ? 0
          : totalAmount / selectedMembers.length;

      for (var m in selectedMembers) {
        splitData[m] = perHead;
      }

      //  IMPORTANT: ensure You exists
      if (!splitData.containsKey("You")) {
        splitData["You"] = 0;
      }
    }

    // CALCULATE lenderGets BEFORE saving
    double lenderGets = 0;

    splitData.forEach((member, value) {
      if (member != paidBy) {
        lenderGets += value;
      }
    });

    //  Convert to string
    String splitDataString = splitData.entries
        .map((e) => "${e.key}:${e.value}")
        .join(",");

    Map<String, dynamic> expenseData = {
      "amount": amount,
      "date": selectedDate,
      "paidBy": paidBy,
      "splitType": splitType,
      "splitData": splitDataString,
      "lenderGets": lenderGets.toString(), //  NOW CORRECT
      "note": note,
      "location": location,
      "image": selectedImage?.path ?? "",
      "category": getCategoryName(),
    };

    expenses.add(expenseData.toString());

    await prefs.setStringList("expenses", expenses);

    Navigator.pop(context);
  }


  //  Split Bottom Sheet (UNCHANGED)
  void openSplitBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        List<String> tempSelected = List.from(selectedMembers);
        String tempType = splitType;

        return StatefulBuilder(
          builder: (context, setModalState) {

            double totalAmount =
                double.tryParse(amount.isEmpty ? "0" : amount) ?? 0;

            int memberCount =
            tempType == "Evenly" ? members.length : tempSelected.length;

            double perPerson =
            memberCount == 0 ? 0 : totalAmount / memberCount;

            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  const Text(
                    "Split Bill Option",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 15),

                  // Toggle
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Row(
                      children: [

                        // EVENLY
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setModalState(() {
                                tempType = "Evenly";
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: tempType == "Evenly"
                                    ? Colors.blue
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: Center(
                                child: Text(
                                  "Evenly",
                                  style: TextStyle(
                                    color: tempType == "Evenly"
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        // UNEVENLY
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setModalState(() {
                                tempType = "Unevenly";
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: tempType == "Unevenly"
                                    ? Colors.blue
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: Center(
                                child: Text(
                                  "Unevenly",
                                  style: TextStyle(
                                    color: tempType == "Unevenly"
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  // EVENLY → SHOW ALL MEMBERS WITH AMOUNT
                  if (tempType == "Evenly")
                    SizedBox(
                      height: 250,
                      child: ListView.builder(
                        itemCount: members.length,
                        itemBuilder: (context, index) {
                          String member = members[index];

                          return ListTile(
                            leading: const CircleAvatar(
                              child: Icon(Icons.person),
                            ),
                            title: Text(member),
                            trailing: Text(
                              "Rs.${perPerson.toStringAsFixed(0)}",
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          );
                        },
                      ),
                    ),

                  // UNEVENLY → SELECT MEMBERS
                  if (tempType == "Unevenly")
                    SizedBox(
                      height: 250,
                      child: ListView.builder(
                        itemCount: members.length,
                        itemBuilder: (context, index) {
                          String member = members[index];
                          bool isSelected = tempSelected.contains(member);

                          return ListTile(
                            leading: const CircleAvatar(
                              child: Icon(Icons.person),
                            ),
                            title: Text(member),
                            trailing: Checkbox(
                              value: isSelected,
                              onChanged: (val) {
                                setModalState(() {
                                  if (isSelected) {
                                    tempSelected.remove(member);
                                  } else {
                                    tempSelected.add(member);
                                  }
                                });
                              },
                            ),
                          );
                        },
                      ),
                    ),

                  const SizedBox(height: 10),

                  // BUTTON
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        splitType = tempType;
                        selectedMembers = tempSelected;

                        splitOption = tempType == "Evenly"
                            ? "Evenly among the group"
                            : "Split with ${selectedMembers.length} members";
                      });

                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25)),
                    ),
                    child: const Text("Add"),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [

            // HEADER
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.close),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "Add an Expense",
                    style:
                    TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),

            // AMOUNT (UNCHANGED)
            GestureDetector(
              onTap: enterAmount,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Rs $amount",
                    style: const TextStyle(
                        fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // CATEGORY (UNCHANGED)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text("Category"),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              height: 70,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: List.generate(5, (index) {
                  IconData iconList = [
                    Icons.flight,
                    Icons.hotel,
                    Icons.restaurant,
                    Icons.shopping_bag,
                    Icons.add
                  ][index];

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = index;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 10),
                      width: 60,
                      decoration: BoxDecoration(
                        color: selectedCategory == index
                            ? Colors.orange.shade100
                            : Colors.grey.shade200,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(iconList),
                    ),
                  );
                }),
              ),
            ),

            const Divider(),

            //  ONLY THESE ROWS UPDATED (UI SAME)
            Expanded(
              child: SingleChildScrollView( //  FIX
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    _row("Date", selectedDate, pickDate),
                    _row("Paid", paidBy, selectPaidBy),
                    _row("Split", splitOption, openSplitBottomSheet),
                    _row(
                      "Note",
                      note.isEmpty ? "tap to enter note" : note,
                      enterNote,
                    ),
                    _row(
                      "Location",
                      location.isEmpty ? "tap to select location" : location,
                      enterLocation,
                    ),
                    _row(
                      "Photo",
                      selectedImage == null ? "tap to add photo" : "Photo added",
                      showImagePickerOptions,
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      child: CustomButton(text: "Save Expense", onPressed: saveExpense,height: 40),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _row(String title, String value, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title),
            Row(
              children: [
                Text(
                  value,
                  style: const TextStyle(color: Colors.grey),
                ),
                const Icon(Icons.keyboard_arrow_down, size: 18),
              ],
            )
          ],
        ),
      ),
    );
  }
}