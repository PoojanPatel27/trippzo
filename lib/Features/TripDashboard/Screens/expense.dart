import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trippzo/Features/TripDashboard/Screens/add_expense.dart';

class Expense extends StatefulWidget {
  const Expense({super.key});

  @override
  State<Expense> createState() => _ExpenseState();
}

class _ExpenseState extends State<Expense> {
  String destination = "Trip";
  double totalBudget = 0;
  double spent = 0;

  Map<String, List<Map<String, dynamic>>> groupedData = {};

  @override
  void initState() {
    super.initState();
    loadData();
  }

  // Load everything
  void loadData() async {
    final prefs = await SharedPreferences.getInstance();

    destination = prefs.getString("destination") ?? "Trip";
    totalBudget =
        double.tryParse(prefs.getString("budget") ?? "0") ?? 0;

    List<String> expenses = prefs.getStringList("expenses") ?? [];

    Map<String, List<Map<String, dynamic>>> tempMap = {};
    double total = 0;

    for (String exp in expenses) {
      exp = exp.replaceAll("{", "").replaceAll("}", "");
      Map<String, dynamic> map = {};

      for (var pair in exp.split(", ")) {
        var kv = pair.split(": ");
        if (kv.length == 2) {
          map[kv[0]] = kv[1];
        }
      }

      String dateStr = map["date"] ?? "";

      // DATE PARSING
      DateTime? itemDate;

      if (dateStr.isNotEmpty && dateStr.contains("/")) {
        try {
          List parts = dateStr.split("/");
          itemDate = DateTime(
            int.parse(parts[2]),
            int.parse(parts[1]),
            int.parse(parts[0]),
          );
        } catch (e) {
          itemDate = null;
        }
      }

      if (itemDate == null) continue;

      String label = getDateLabel(itemDate);

      if (!tempMap.containsKey(label)) {
        tempMap[label] = [];
      }

      double amount =
          double.tryParse(map["amount"] ?? "0") ?? 0;

      String paidBy = map["paidBy"] ?? "You";

      // IMPORTANT: ALWAYS ADD (TOTAL TRIP SPENT)
      total += amount;

      String category = map["category"] ?? "Expense";

      tempMap[label]!.add({
        "title": category.toUpperCase(), // optional styling
        "person": paidBy,
        "amount": amount,
      });
    }

    setState(() {
      groupedData = tempMap;
      spent = total;
    });
  }

  // Date label logic
  String getDateLabel(DateTime date) {
    DateTime now = DateTime.now();

    DateTime today = DateTime(now.year, now.month, now.day);
    DateTime input = DateTime(date.year, date.month, date.day);

    if (input == today) return "Today";

    DateTime yesterday = today.subtract(const Duration(days: 1));

    if (input == yesterday) return "Yesterday";

    return "${date.day}/${date.month}/${date.year}";
  }

  @override
  Widget build(BuildContext context) {
    double remaining = totalBudget - spent;

    //  SORT KEYS
    List<String> sortedKeys = groupedData.keys.toList();

    sortedKeys.sort((a, b) {
      if (a == "Today") return -1;
      if (b == "Today") return 1;

      if (a == "Yesterday") return -1;
      if (b == "Yesterday") return 1;

      DateTime parseDate(String label) {
        List parts = label.split("/");
        return DateTime(
          int.parse(parts[2]),
          int.parse(parts[1]),
          int.parse(parts[0]),
        );
      }

      try {
        DateTime dateA = parseDate(a);
        DateTime dateB = parseDate(b);

        return dateB.compareTo(dateA);
      } catch (e) {
        return 0;
      }
    });

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddExpense()),
          );

          loadData();
        },
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add),
      ),

      body: SafeArea(
        child: Column(
          children: [

            // TOP BAR
            Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.location_on, size: 16),
                        const SizedBox(width: 5),
                        Text(destination),
                      ],
                    ),
                  ),
                  const CircleAvatar(
                    backgroundColor: Colors.black,
                    child:
                    Icon(Icons.notifications, color: Colors.white),
                  )
                ],
              ),
            ),

            // BUDGET CARD
            Container(
              width: double.infinity,
              margin:
              const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  const Text("Total Trip Spend"),
                  const SizedBox(height: 5),
                  Text(
                    "Rs.${spent.toStringAsFixed(0)}",
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Text("0"),
                      Expanded(
                        child: Padding(
                          padding:
                          const EdgeInsets.symmetric(horizontal: 8),
                          child: LinearProgressIndicator(
                            value: totalBudget == 0
                                ? 0
                                : (spent / totalBudget).clamp(0, 1),
                            minHeight: 6,
                          ),
                        ),
                      ),
                      Text("${totalBudget ~/ 1000}k"),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "remaining Rs.${(totalBudget - spent).toStringAsFixed(0)}",
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // LIST
            Expanded(
              child: ListView(
                children: sortedKeys.map((date) {
                  List items = groupedData[date]!;

                  double total = items.fold(
                      0, (sum, item) => sum + item["amount"]);

                  return Column(
                    children: [

                      // DATE HEADER
                      Container(
                        color: Colors.grey.shade300,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 6),
                        child: Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            Text(date),
                            Text(
                              "-Rs.${total.toStringAsFixed(0)}",
                              style: const TextStyle(color: Colors.red,fontWeight: FontWeight.bold),
                            )
                          ],
                        ),
                      ),

                      // ITEMS
                      ...items.map((item) {
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundColor:
                            Colors.grey.shade200,
                            child: const Icon(Icons.fastfood),
                          ),
                          title: Text(item["title"]),
                          subtitle: Text(
                            "${item["person"]} paid",
                          ),
                          trailing: Text(
                            "-Rs.${item["amount"].toStringAsFixed(0)}",
                            style: const TextStyle(color: Colors.red,fontWeight: FontWeight.bold),
                          ),
                        );
                      }).toList()
                    ],
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}