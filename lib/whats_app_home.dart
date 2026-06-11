import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:whats_app_clone/chat_summary_widget.dart';
import 'package:whats_app_clone/custom_search_widget.dart';
import 'package:whats_app_clone/models/chat_data_model.dart';
import 'package:whats_app_clone/models/setting_model.dart';
import 'package:whats_app_clone/screens/calls_screen.dart';
import 'package:whats_app_clone/screens/chat_details_screen.dart';
import 'package:whats_app_clone/screens/chats_screen.dart';
import 'package:whats_app_clone/screens/groups_screen.dart';
import 'package:whats_app_clone/screens/recents_screen.dart';
import 'package:whats_app_clone/screens/setting_screen.dart';

class WhatsAppHome extends StatefulWidget {
  const WhatsAppHome({super.key});

  @override
  State<WhatsAppHome> createState() => _WhatsAppHomeState();
}

class _WhatsAppHomeState extends State<WhatsAppHome> {
  List<ChatDataModel> chatList = [
    ChatDataModel(
        name: "محمد علي",
        imagePath: "assets/images/image_1.jpg",
        time: "2:30",
        lastMessage: "السلام عليكم، كيف حالك؟",
        mssgCount: 3),
    ChatDataModel(
        name: "فاطمة أحمد",
        imagePath: "assets/images/image_2.jpg",
        time: "3:30",
        lastMessage: "شكراً على المساعدة",
        mssgCount: 2),
    ChatDataModel(
        name: "عمر حسن",
        imagePath: "assets/images/image_3.jpg",
        time: "1:30",
        lastMessage: "هل ستحضر الاجتماع غداً؟",
        mssgCount: 20),
    ChatDataModel(
        name: "ليلى محمود",
        imagePath: "assets/images/image_4.jpg",
        time: "3:50",
        lastMessage: "شكراً لك على كل شيء",
        mssgCount: 1),
  ];
  
  // قائمة الحالات
  List<ChatDataModel> statusList = [
    ChatDataModel(
        name: "محمد علي",
        imagePath: "assets/images/image_1.jpg",
        time: "منذ ساعة",
        lastMessage: "حالة جديدة",
        mssgCount: 0),
    ChatDataModel(
        name: "فاطمة أحمد",
        imagePath: "assets/images/image_2.jpg",
        time: "منذ ساعتين",
        lastMessage: "حالة جديدة",
        mssgCount: 0),
    ChatDataModel(
        name: "عمر حسن",
        imagePath: "assets/images/image_3.jpg",
        time: "منذ 3 ساعات",
        lastMessage: "حالة جديدة",
        mssgCount: 0),
  ];
  
  // قائمة المكالمات
  List<ChatDataModel> callsList = [
    ChatDataModel(
        name: "محمد علي",
        imagePath: "assets/images/image_1.jpg",
        time: "2:30",
        lastMessage: "مكالمة صوتية",
        mssgCount: 0),
    ChatDataModel(
        name: "فاطمة أحمد",
        imagePath: "assets/images/image_2.jpg",
        time: "3:30",
        lastMessage: "مكالمة فيديو",
        mssgCount: 0),
    ChatDataModel(
        name: "عمر حسن",
        imagePath: "assets/images/image_3.jpg",
        time: "1:30",
        lastMessage: "مكالمة صوتية",
        mssgCount: 0),
    ChatDataModel(
        name: "ليلى محمود",
        imagePath: "assets/images/image_4.jpg",
        time: "3:50",
        lastMessage: "مكالمة فيديو",
        mssgCount: 0),
  ];
  
  int _currentIndex = 3;
  final List<Widget> _pages = const [
    CallsScreen(),
    GroupsScreen(),
    RecentsScreen(),
    ChatsScreen()
  ];
  int _mssgCount = 0;
  
  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<SettingModel>(context);
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color(0xFF0A0E27),
        appBar: AppBar(
          bottom: const PreferredSize(
              preferredSize: Size.fromHeight(100), child: CustomSearchWidget()),
          leadingWidth: 100,
          leading: Padding(
            padding: EdgeInsets.only(left: 16),
            child: Row(
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SettingScreen(),
                        ));
                  },
                  child: Icon(
                    Icons.more_vert,
                    color: Colors.white,
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, '/test');
                  },
                  child: Icon(
                    Icons.camera_alt_outlined,
                    color: Colors.white,
                  ),
                )
              ],
            ),
          ),
          title: Container(
            padding: const EdgeInsets.only(right: 16.0),
            alignment: Alignment.centerRight,
            child:  Text(
              "واتساب ${settings.getName()}",
              style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          backgroundColor: const Color(0xFF1F2937),
        ),
        body: _buildCurrentPage(),
        floatingActionButton: FloatingActionButton(
          backgroundColor: const Color(0xFF00A884),
          onPressed: () {
            setState(() {
              _mssgCount++;
            });
          },
          child: const Icon(
            Icons.add_comment,
            color: Colors.white,
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
        bottomNavigationBar: BottomNavigationBar(
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            unselectedItemColor: Colors.white60,
            selectedItemColor: const Color(0xFF00A884),
            backgroundColor: const Color(0xFF1F2937),
            currentIndex: _currentIndex,
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(
                  icon: Icon(Icons.call), label: "المكالمات"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.groups_3_outlined), label: "المجتمعات"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.refresh), label: "الحالات"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.comment), label: "الدردشات"),
            ]),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
  
  Widget _buildCurrentPage() {
    switch (_currentIndex) {
      case 0:
        return _buildCallsList();
      case 1:
        return _buildGroupsList();
      case 2:
        return _buildStatusList();
      case 3:
      default:
        return _buildChatsList();
    }
  }
  
  Widget _buildChatsList() {
    return ListView.builder(
      itemCount: chatList.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ChatDetailsScreen(
                    chatData: chatList[index],
                  ),
                ));
          },
          child: ChatSummaryWidget(
            name: chatList[index].name,
            lastMessage: chatList[index].lastMessage,
            time: chatList[index].time,
            imagePath: chatList[index].imagePath,
            mssgCount: chatList[index].mssgCount,
          ),
        );
      },
    );
  }
  
  Widget _buildCallsList() {
    return ListView.builder(
      itemCount: callsList.length,
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFF1F2937),
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: CircleAvatar(
              radius: 28,
              backgroundImage: AssetImage(callsList[index].imagePath),
            ),
            title: Text(
              callsList[index].name,
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              callsList[index].lastMessage,
              style: TextStyle(color: Colors.white60, fontSize: 12),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  callsList[index].time,
                  style: TextStyle(color: Colors.white60, fontSize: 12),
                ),
                SizedBox(width: 12),
                Icon(Icons.call, color: const Color(0xFF00A884), size: 20),
              ],
            ),
          ),
        );
      },
    );
  }
  
  Widget _buildStatusList() {
    return ListView.builder(
      itemCount: statusList.length,
      itemBuilder: (context, index) {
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
                  backgroundImage: AssetImage(statusList[index].imagePath),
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
              statusList[index].name,
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              statusList[index].time,
              style: TextStyle(color: Colors.white60, fontSize: 12),
            ),
            trailing: Icon(Icons.chevron_right, color: Colors.white60),
          ),
        );
      },
    );
  }
  
  Widget _buildGroupsList() {
    return Center(
      child: Text(
        "المجتمعات",
        style: TextStyle(color: Colors.white, fontSize: 30),
      ),
    );
  }
}
