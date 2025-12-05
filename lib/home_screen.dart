import 'package:flutter/material.dart';

import 'native_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Map<String, dynamic> _deviceInfo = {};
  final TextEditingController _controller = TextEditingController();
  String _replyMessage = "No reply yet";

  @override
  void initState() {
    super.initState();
    _loadInfo();
  }

  void _loadInfo() async {
    final info = await NativeService.getDeviceInfo();
    setState(() => _deviceInfo = info);
  }

  void _sendMessage() async {
    final reply = await NativeService.sendMessageToNative(_controller.text);
    setState(() => _replyMessage = reply);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: _loadInfo,
        child: const Icon(Icons.refresh),
      ),

      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 45, 16, 16),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.indigo, Colors.indigoAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Text(
              "Device Info Checker",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ..._deviceInfo.entries.map(
                  (e) => Card(
                    child: ListTile(
                      leading: const Icon(Icons.phone_android),
                      title: Text(e.key),
                      subtitle: Text(e.value.toString()),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
                const Text(
                  "Message to Native:",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),

                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          hintText: "Type here...",
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: _sendMessage,
                      child: const Text("Send"),
                    ),
                  ],
                ),

                const SizedBox(height: 8),
                Text("Reply: $_replyMessage"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
