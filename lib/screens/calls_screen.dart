import 'package:flutter/material.dart';

class CallsScreen extends StatefulWidget {
  const CallsScreen({super.key});

  @override
  State<CallsScreen> createState() => _CallsScreenState();
}

class _CallsScreenState extends State<CallsScreen> {
  final List<Map<String, dynamic>> callsList = [
    {
      "name": "محمد علي",
      "imagePath": "assets/images/image_1.jpg",
      "time": "2:30",
      "callType": "مكالمة صوتية",
      "isIncoming": true,
    },
    {
      "name": " أحمد",
      "imagePath": "assets/images/image_2.jpg",
      "time": "3:30",
      "callType": "مكالمة فيديو",
      "isIncoming": false,
    },
    {
      "name": "عمر حسن",
      "imagePath": "assets/images/image_3.jpg",
      "time": "1:30",
      "callType": "مكالمة صوتية",
      "isIncoming": true,
    },
    {
      "name": "ليلى محمود",
      "imagePath": "assets/images/image_4.jpg",
      "time": "3:50",
      "callType": "مكالمة فيديو",
      "isIncoming": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: callsList.length,
      itemBuilder: (context, index) {
        final call = callsList[index];
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFF1F2937),
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: CircleAvatar(
              radius: 28,
              backgroundImage: AssetImage(call["imagePath"]),
            ),
            title: Text(
              call["name"],
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            subtitle: Row(
              children: [
                Icon(
                  call["isIncoming"] ? Icons.call_received : Icons.call_made,
                  color: call["isIncoming"]
                      ? Colors.red
                      : const Color(0xFF00A884),
                  size: 14,
                ),
                const SizedBox(width: 4),
                Text(
                  call["callType"],
                  style: const TextStyle(color: Colors.white60, fontSize: 12),
                ),
              ],
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  call["time"],
                  style: const TextStyle(color: Colors.white60, fontSize: 12),
                ),
                const SizedBox(width: 12),
                Icon(
                  call["callType"].contains("فيديو")
                      ? Icons.videocam
                      : Icons.call,
                  color: const Color(0xFF00A884),
                  size: 20,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
