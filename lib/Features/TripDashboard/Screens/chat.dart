import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'chat_details_screen.dart';

class Chat extends StatefulWidget {
  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  List<Map<String, dynamic>> members = [];
  List<Map<String, dynamic>> chats = [];

  List<Map<String, String>> statusList = [
    {"name": "You", "image": "https://i.pravatar.cc/150?img=1"},
    {"name": "Alex", "image": "https://i.pravatar.cc/150?img=2"},
    {"name": "John", "image": "https://i.pravatar.cc/150?img=3"},
    {"name": "Emma", "image": "https://i.pravatar.cc/150?img=4"},
    {"name": "David", "image": "https://i.pravatar.cc/150?img=5"},
  ];

  @override
  void initState() {
    super.initState();
    loadMembers();
    loadChats();
  }

  // Load members from SharedPreferences
  Future<void> loadMembers() async {
    final prefs = await SharedPreferences.getInstance();


    final memberList = prefs.getStringList('members') ?? [];

    setState(() {
      members = memberList.map((name) {
        return {
          "name": name,
          "avatar": "", // no image, we will use initials
        };
      }).toList();
    });
  }

  // Static chat list
  void loadChats() {
    chats = [
      {
        "name": "Crazy Traveller",
        "msg": "Hi, David. Hope you're doing well...",
        "time": "29 min",
        "avatar": "https://i.pravatar.cc/150?img=5",
        "online": true
      },
      {
        "name": "Merry An.",
        "msg": "Are you ready for today's part..",
        "time": "12 min",
        "avatar": "https://i.pravatar.cc/150?img=6",
      },
      {
        "name": "John Walton",
        "msg": "I am sending you a parcel today",
        "time": "08 Feb",
        "avatar": "https://i.pravatar.cc/150?img=7",
      },
      {
        "name": "Monica Randawa",
        "msg": "Hope you're doing well today.",
        "time": "02 Feb",
        "avatar": "https://i.pravatar.cc/150?img=8",
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // AppBar
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: Icon(Icons.arrow_back, color: Colors.black),
        title: Text("Chat", style: TextStyle(color: Colors.black)),
        actions: [
          Icon(Icons.edit, color: Colors.black),
          SizedBox(width: 12)
        ],
      ),

      body: Column(
        children: [

          // Search Bar
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search here...",
                prefixIcon: Icon(Icons.search),
                suffixIcon: Icon(Icons.mic),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Horizontal Members
          SizedBox(
            height: 90,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: statusList.length,
              itemBuilder: (context, index) {
                final status = statusList[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [

                      // Circle with border (like WhatsApp status)
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.green,
                            width: 2,
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 25,
                          backgroundImage: NetworkImage(status["image"]!),
                        ),
                      ),

                      const SizedBox(height: 5),

                      // Name
                      Text(
                        status["name"]!,
                        style: const TextStyle(fontSize: 12),
                      )
                    ],
                  ),
                );
              },
            ),
          ),

          SizedBox(height: 10),

          //  Chat List
          Expanded(
            child: ListView.builder(
              itemCount: members.length,
              itemBuilder: (context, index) {
                final member = members[index];

                return ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ChatDetailScreen(
                          name: member['name'],
                        ),
                      ),
                    );
                  },

                  leading: CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.blue.shade100,
                    child: Text(
                      member['name'][0].toUpperCase(),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ),

                  title: Text(
                    member['name'],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  subtitle: const Text(
                    "Tap to chat",
                    style: TextStyle(color: Colors.grey),
                  ),

                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}