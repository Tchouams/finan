import 'package:flutter/material.dart';

class ChatBotPage extends StatefulWidget {
  const ChatBotPage({super.key});

  @override
  _ChatBotPageState createState() => _ChatBotPageState();
}

class _ChatBotPageState extends State<ChatBotPage> {
  final List<Map<String, dynamic>> messages = [
    {"text": "Salut 👋 Je suis ton assistant Financier !", "isMe": false},
  ];

  final TextEditingController _controller = TextEditingController();
  bool isTyping = false;

  void _sendMessage() async {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      messages.add({"text": _controller.text.trim(), "isMe": true});
      _controller.clear();
      isTyping = true;
    });

    // Simuler une réponse (plus tard tu mets ici l'appel à Gemini API)
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      isTyping = false;
      messages.add({
        "text": "Je suis une réponse générée par Gemini ✨",
        "isMe": false
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 60, 119, 215),
        elevation: 0,
        title: Row(
          children: [
            const CircleAvatar(
              backgroundImage: AssetImage("images/logap.png"), // ton logo
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("kapp Mind Bot", style: TextStyle(fontSize: 18)),
                Text("En ligne",
                    style: TextStyle(fontSize: 12, color: Colors.white70)),
              ],
            )
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: messages.length + (isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (isTyping && index == messages.length) {
                  // Bulle typing
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Text("..."),
                    ),
                  );
                }

                final msg = messages[index];
                return Align(
                  alignment: msg["isMe"]
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Row(
                    mainAxisAlignment: msg["isMe"]
                        ? MainAxisAlignment.end
                        : MainAxisAlignment.start,
                    children: [
                      if (!msg["isMe"])
                        const CircleAvatar(
                          radius: 16,
                          backgroundImage: AssetImage("images/logap.png"),
                        ),
                      const SizedBox(width: 6),
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        padding: const EdgeInsets.all(12),
                        constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width * 0.7),
                        decoration: BoxDecoration(
                          color: msg["isMe"]
                              ? Color.fromARGB(255, 60, 119, 215).withOpacity(0.9)
                              : Colors.grey.shade300,
                          borderRadius: BorderRadius.only(
                            topLeft: const Radius.circular(16),
                            topRight: const Radius.circular(16),
                            bottomLeft: msg["isMe"]
                                ? const Radius.circular(16)
                                : const Radius.circular(0),
                            bottomRight: msg["isMe"]
                                ? const Radius.circular(0)
                                : const Radius.circular(16),
                          ),
                        ),
                        child: Text(
                          msg["text"],
                          style: TextStyle(
                            color:
                                msg["isMe"] ? Colors.white : Colors.grey[900],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          SafeArea(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              color: Colors.white,
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.add, color: Color.fromARGB(255, 60, 119, 215)),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: "Écrire un message...",
                        filled: true,
                        fillColor: Colors.grey.shade200,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 0),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    backgroundColor: Color.fromARGB(255, 60, 119, 215),
                    child: IconButton(
                      icon: const Icon(Icons.send, color: Colors.white),
                      onPressed: _sendMessage,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
