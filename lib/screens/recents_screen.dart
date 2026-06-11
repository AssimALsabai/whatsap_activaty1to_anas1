import 'package:flutter/material.dart';

class RecentsScreen extends StatefulWidget {
  const RecentsScreen({super.key});

  @override
  State<RecentsScreen> createState() => _RecentsScreenState();
}

class _RecentsScreenState extends State<RecentsScreen> {
  final List<Map<String, dynamic>> statusList = [
    {
      "name": "محمد علي",
      "imagePath": "assets/images/image_1.jpg",
      "time": "منذ ساعة",
    },
    {
      "name": " أحمد",
      "imagePath": "assets/images/image_2.jpg",
      "time": "منذ ساعتين",
    },
    {
      "name": "عمر حسن",
      "imagePath": "assets/images/image_3.jpg",
      "time": "منذ 3 ساعات",
    },
    {
      "name": "ليلى محمود",
      "imagePath": "assets/images/image_4.jpg",
      "time": "منذ 4 ساعات",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: statusList.length,
      itemBuilder: (context, index) {
        final status = statusList[index];
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFF1F2937),
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: Stack(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundImage: AssetImage(status["imagePath"]),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      color: const Color(0xFF00A884),
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFF1F2937), width: 2),
                    ),
                  ),
                ),
              ],
            ),
            title: Text(
              status["name"],
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            subtitle: Text(
              status["time"],
              style: const TextStyle(color: Colors.white60, fontSize: 12),
            ),
            trailing: Icon(Icons.chevron_right, color: Colors.white60),
          ),
        );
      },
    );
  }
}
