import 'package:flutter/material.dart';

class FamilyTasksScreen extends StatefulWidget {
  const FamilyTasksScreen({Key? key}) : super(key: key);

  @override
  State<FamilyTasksScreen> createState() => _FamilyTasksScreenState();
}

class Message {
  final String username;
  final String message;
  final String avatarUrl;
  final bool isUser;
  final DateTime time;

  Message({
    required this.username,
    required this.message,
    required this.avatarUrl,
    required this.isUser,
    required this.time,
  });
}

class _FamilyTasksScreenState extends State<FamilyTasksScreen> {
  int selectedNavIndex = 2;
  late ScrollController _scrollController;
  TextEditingController messageController = TextEditingController();

  final List<Message> messages = [
    Message(
      username: 'Wash Dishes',
      message: 'Nov 14, 04:30 PM',
      avatarUrl: '👩',
      isUser: false,
      time: DateTime.now().subtract(const Duration(hours: 4)),
    ),
    Message(
      username: 'Cook Dinner',
      message: 'Nov 14, 04:30 PM',
      avatarUrl: '👩',
      isUser: false,
      time: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    Message(
      username: 'Hi Julie! What\'s going on? did you complete your today task?',
      message: '',
      avatarUrl: '👨',
      isUser: false,
      time: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    Message(
      username: 'It\'s so funny...',
      message: '',
      avatarUrl: '👩',
      isUser: false,
      time: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    Message(
      username: 'I am on it. Will complete it soon. But I need some help.',
      message: '',
      avatarUrl: '👤',
      isUser: true,
      time: DateTime.now().subtract(const Duration(minutes: 30)),
    ),
    Message(
      username: 'Sure. Ask please...',
      message: '',
      avatarUrl: '👨',
      isUser: false,
      time: DateTime.now().subtract(const Duration(minutes: 15)),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF1A1A3E),
              const Color(0xFF2D2660),
              const Color(0xFF3D2B6E),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF6B9D),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: Text(
                              '👪',
                              style: TextStyle(fontSize: 24),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Scott Family',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Tasks',
                              style: TextStyle(
                                color: Color(0xFFFF6B9D),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.notifications,
                            color: Colors.white54,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.calendar_today,
                            color: Colors.white54,
                            size: 18,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Messages List
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final message = messages[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: message.isUser
                          ? _buildUserMessage(message)
                          : _buildOtherMessage(message),
                    );
                  },
                ),
              ),

              // Input area
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A2550).withOpacity(0.6),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFF3D3A5C),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: Text(
                          '😊',
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                      Expanded(
                        child: TextField(
                          controller: messageController,
                          decoration: const InputDecoration(
                            hintText: 'Type here...',
                            hintStyle: TextStyle(
                              color: Colors.white30,
                            ),
                            border: InputBorder.none,
                            contentPadding:
                                EdgeInsets.symmetric(vertical: 12),
                          ),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: Row(
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.attach_file,
                                color: Colors.white30,
                                size: 20,
                              ),
                              onPressed: () {},
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.edit,
                                color: Colors.white30,
                                size: 20,
                              ),
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(right: 16.0, bottom: 16.0),
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF6B9D),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.mic,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      // Bottom Navigation Bar
      // bottomNavigationBar: Container(
      //   decoration: BoxDecoration(
      //     color: const Color(0xFF1A1A3E),
      //     boxShadow: [
      //       BoxShadow(
      //         color: Colors.black.withOpacity(0.3),
      //         blurRadius: 15,
      //         offset: const Offset(0, -5),
      //       ),
      //     ],
      //   ),
      //   child: BottomNavigationBar(
      //     currentIndex: selectedNavIndex,
      //     onTap: (index) {
      //       setState(() {
      //         selectedNavIndex = index;
      //       });
      //     },
      //     type: BottomNavigationBarType.fixed,
      //     backgroundColor: Colors.transparent,
      //     elevation: 0,
      //     selectedItemColor: const Color(0xFFFF6B9D),
      //     unselectedItemColor: Colors.white30,
      //     items: const [
      //       BottomNavigationBarItem(
      //         icon: Icon(Icons.home),
      //         label: '',
      //       ),
      //       BottomNavigationBarItem(
      //         icon: Icon(Icons.calendar_today),
      //         label: '',
      //       ),
      //       BottomNavigationBarItem(
      //         icon: Icon(Icons.people),
      //         label: '',
      //       ),
      //       BottomNavigationBarItem(
      //         icon: Icon(Icons.analytics),
      //         label: '',
      //       ),
      //       BottomNavigationBarItem(
      //         icon: Icon(Icons.person),
      //         label: '',
      //       ),
      //     ],
      //   ),
      // ),
    );
  }

  Widget _buildUserMessage(Message message) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF6C63FF),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        child: Text(
          message.username,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildOtherMessage(Message message) {
    if (message.message.contains(':')) {
      // Task message
      return Container(
        decoration: BoxDecoration(
          color: const Color(0xFF2A2550).withOpacity(0.6),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFF3D3A5C),
            width: 1,
          ),
        ),
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Text(
              message.avatarUrl,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.username,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    message.message,
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.check_circle_outline,
              color: Colors.white30,
              size: 20,
            ),
          ],
        ),
      );
    } else {
      // Chat message
      return Align(
        alignment: Alignment.centerLeft,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: const Color(0xFF3D3A5C),
              child: Text(
                message.avatarUrl,
                style: const TextStyle(fontSize: 18),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Container(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width * 0.65,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF2A2550).withOpacity(0.6),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xFF3D3A5C),
                    width: 1,
                  ),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                child: Text(
                  message.username,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }
  }
}
