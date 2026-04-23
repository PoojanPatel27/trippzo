import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trippzo/Common/Widgets/Custom_button.dart';

class Balance extends StatefulWidget {
  const Balance({super.key});

  @override
  State<Balance> createState() => _BalanceState();
}

class _BalanceState extends State<Balance> {
  List<Map<String, dynamic>> balances = [];
  double totalYouPaid = 0;

  List<Map<String, dynamic>> youOwe = [];
  double totalYouOwe = 0;

  @override
  void initState() {
    super.initState();
    calculateBalance();
  }

  //  MAIN LOGIC
  void calculateBalance() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> settled = prefs.getStringList("settled") ?? [];
    List<String> expenses = prefs.getStringList("expenses") ?? [];
    List<String> members = prefs.getStringList("members") ?? [];

    members = ["You", ...members];

    Map<String, double> owes = {};

    for (var m in members) {
      owes[m] = 0;
    }

    double totalPaidByYou = 0;

    for (String exp in expenses) {
      // CLEAN PARSE (SAFE)
      exp = exp.replaceAll("{", "").replaceAll("}", "");

      Map<String, String> map = {};
      List<String> pairs = exp.split(", ");

      for (var pair in pairs) {
        int index = pair.indexOf(":");
        if (index != -1) {
          String key = pair.substring(0, index);
          String value = pair.substring(index + 1).trim();
          map[key] = value;
        }
      }

      double amount = double.tryParse(map["amount"] ?? "0") ?? 0;

      String paidBy = map["paidBy"] ?? "You";

      //  SAFE SPLIT PARSE
      Map<String, double> splitData = {};
      String splitDataString = map["splitData"] ?? "";

      if (splitDataString.isNotEmpty) {
        List<String> parts = splitDataString.split(",");

        for (var part in parts) {
          int i = part.indexOf(":");
          if (i != -1) {
            String name = part.substring(0, i);
            double val = double.tryParse(part.substring(i + 1)) ?? 0;

            splitData[name] = val;
          }
        }
      }

      //  CALCULATE lenderGets (CORRECT)
      double lenderGets = 0;
      splitData.forEach((member, value) {
        if (member != paidBy) {
          lenderGets += value;
        }
      });

      //  YOU PAID
      if (paidBy == "You") {
        double validLent = 0;

        splitData.forEach((member, value) {
          if (member == "You") return;

          if (settled.contains(member)) return;

          owes[member] = (owes[member] ?? 0) + value;
          validLent += value;
        });

        totalPaidByYou += validLent;
      }
      //  SOMEONE ELSE PAID
      else {
        double yourShare = splitData["You"] ?? 0;

        if (!settled.contains(paidBy)) {
          owes[paidBy] = (owes[paidBy] ?? 0) - yourShare;
        }
      }
    }

    List<Map<String, dynamic>> temp = [];
    List<Map<String, dynamic>> tempOwe = [];

    double oweTotal = 0;

    owes.forEach((member, value) {
      if (member == "You") return;

      if (settled.contains(member)) return;

      if (value > 0) {
        //  they owe you
        temp.add({"name": member, "amount": value});
      } else if (value < 0) {
        //  you owe them
        tempOwe.add({"name": member, "amount": value.abs()});

        oweTotal += value.abs();
      }
    });

    setState(() {
      balances = temp;
      youOwe = tempOwe; //  NEW
      totalYouPaid = totalPaidByYou;
      totalYouOwe = oweTotal; //  NEW
    });
  }

  //  SETTLE POPUP
  void showSettleUpDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text(
                "Settle Up Debts",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              content: SizedBox(
                width: double.maxFinite,
                child: balances.isEmpty
                    ? const Text("No debts")
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: balances.map((item) {
                          return GestureDetector(
                            onTap: () async {
                              final prefs =
                                  await SharedPreferences.getInstance();

                              List<String> settled =
                                  prefs.getStringList("settled") ?? [];

                              //  SAVE ONLY NAME
                              String key = item["name"];

                              if (!settled.contains(key)) {
                                settled.add(key);
                              }

                              await prefs.setStringList("settled", settled);
                              calculateBalance();

                              //  update instantly
                              // setState(() {
                              //   totalYouPaid -= item["amount"];
                              //   balances.remove(item);
                              // });

                              setModalState(() {});
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Row(
                                children: [
                                  const CircleAvatar(),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      "${item["name"]} has paid you",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    "Rs.${item["amount"].toStringAsFixed(0)}",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
              ),
              actions: [
                SizedBox(
                  width: double.infinity,
                  child: CustomButton(
                    text: "OK",
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    height: 40,
                  ),
                ),
              ],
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
            //  HEADER
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Balance",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  CircleAvatar(
                    backgroundColor: Colors.black,
                    child: Icon(Icons.notifications, color: Colors.white),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            //  YOU CARD
            Column(
              children: [
                Row(
                  children: [
                    const SizedBox(width: 20),
                    const CircleAvatar(radius: 30),
                    const SizedBox(width: 10),
                    Text(
                      "You lent Rs.${totalYouPaid.toStringAsFixed(0)}",
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    const SizedBox(width: 20),
                    const CircleAvatar(radius: 30),
                    const SizedBox(width: 10),
                    Text(
                      "You owe Rs.${totalYouOwe.toStringAsFixed(0)}", //  NEW
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            //  LIST
            Expanded(
              child: ListView(
                children: [
                  // PEOPLE WHO OWE YOU
                  ...balances.map((item) {
                    return ListTile(
                      leading: const CircleAvatar(),
                      title: Text(item["name"]),
                      subtitle: Text(
                        "${item["name"]} owes you Rs.${item["amount"].toStringAsFixed(0)}",
                      ),
                    );
                  }).toList(),

                  //  PEOPLE YOU OWE
                  ...youOwe.map((item) {
                    return ListTile(
                      leading: const CircleAvatar(),
                      title: Text(item["name"]),
                      subtitle: Text(
                        "You owe ${item["name"]} Rs.${item["amount"].toStringAsFixed(0)}",
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),

            //  BUTTON
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: CustomButton(
                  text: "Settle Up Debts",
                  onPressed: showSettleUpDialog,
                  height: 40,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
