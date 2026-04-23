import 'package:flutter/material.dart';

class ChatDetailScreen extends StatefulWidget {
  final String name;

  const ChatDetailScreen({super.key, required this.name});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {

  List<Map<String, dynamic>> messages = [];

  @override
  void initState() {
    super.initState();
    loadChats();
  }

  void loadChats() {
    messages = [
      {"msg": "Are you still in Hotel?", "isMe": false},
      {"msg": "Yes, i'm at Hotel..", "isMe": true},
      {"msg": "OoOo, Thats so Cool!", "isMe": false},
      {"msg": "Raining??", "isMe": false},
      {"msg": "Hi, Did you heared?", "isMe": false},
      {"msg": "Ok!", "isMe": true},
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),

      // AppBar like design
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.grey.shade300,
              child: Text(widget.name[0]),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.name,
                    style: const TextStyle(
                        color: Colors.black,
                        fontSize: 16)),
                const Text("Active Now",
                    style: TextStyle(
                        fontSize: 12,
                        color: Colors.green)),
              ],
            )
          ],
        ),
        actions: const [
          Icon(Icons.call, color: Colors.black),
          SizedBox(width: 10),
          Icon(Icons.videocam, color: Colors.black),
          SizedBox(width: 10),
        ],
      ),

      body: Column(
        children: [

          // Messages
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];
                bool isMe = msg["isMe"];

                return Align(
                  alignment: isMe
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                        vertical: 5),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    constraints: BoxConstraints(
                      maxWidth:
                      MediaQuery.of(context).size.width * 0.7,
                    ),
                    decoration: BoxDecoration(
                      color: isMe
                          ? const Color(0xffb2dfdb) // green bubble
                          : Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(15),
                        topRight: const Radius.circular(15),
                        bottomLeft: Radius.circular(
                            isMe ? 15 : 0),
                        bottomRight: Radius.circular(
                            isMe ? 0 : 15),
                      ),
                    ),
                    child: Text(
                      msg["msg"],
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                );
              },
            ),
          ),

          // Input Field
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 10, vertical: 8),
            color: Colors.white,
            child: Row(
              children: [

                // TextField
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Send Message",
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      contentPadding:
                      const EdgeInsets.symmetric(
                          horizontal: 15),
                      border: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                // Mic button
                CircleAvatar(
                  backgroundColor: Colors.teal,
                  child: const Icon(Icons.mic,
                      color: Colors.white),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}