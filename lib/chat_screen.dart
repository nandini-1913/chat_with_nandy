import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFF),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                children: [
                  const SizedBox(height: 20),
                  _buildWelcomeSection(),
                  const SizedBox(height: 30),
                  _buildSuggestionGrid(),
                  const SizedBox(height: 40),
                  _buildUserMessage("What is the future of AI?"),
                  const SizedBox(height: 20),
                  _buildAIMessage(
                    "The future of AI is vast and exciting! It will continue to transform industries",
                  ),
                ],
              ),
            ),
            _buildInputBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        children: [
          _buildProfileDropdown(),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'nandy',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1D2E),
                ),
              ),
              Text(
                'Your AI companion',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF8B8FA8),
                ),
              ),
            ],
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_horiz, color: Color(0xFF1A1D2E)),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileDropdown() {
    return PopupMenuButton<String>(
      offset: const Offset(0, 50),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 8,
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.grey.shade200,
            backgroundImage: const NetworkImage('https://i.pravatar.cc/150?u=arjun'),
          ),
          const Icon(Icons.keyboard_arrow_down, size: 14, color: Color(0xFF1A1D2E)),
        ],
      ),
      itemBuilder: (context) => [
        PopupMenuItem(
          enabled: false,
          child: Column(
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 18,
                    backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=arjun'),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Arjun Sharma',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1D2E),
                        ),
                      ),
                      Text(
                        'View profile',
                        style: TextStyle(fontSize: 12, color: Color(0xFF8B8FA8)),
                      ),
                    ],
                  ),
                ],
              ),
              const Divider(height: 24),
            ],
          ),
        ),
        _buildPopupItem(Icons.settings_outlined, 'Settings'),
        _buildPopupItem(Icons.help_outline_rounded, 'Help & Support'),
        const PopupMenuDivider(),
        _buildPopupItem(Icons.logout_rounded, 'Log out', isDestructive: true),
      ],
    );
  }

  PopupMenuItem<String> _buildPopupItem(IconData icon, String title, {bool isDestructive = false}) {
    return PopupMenuItem(
      value: title,
      child: Row(
        children: [
          Icon(icon, size: 20, color: const Color(0xFF5A5D78)),
          const SizedBox(width: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF1A1D2E),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeSection() {
    return Column(
      children: [
        // AI Avatar placeholder in middle
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: const Color(0xFFF0F1FF),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 4),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Icon(Icons.face_retouching_natural, size: 40, color: Colors.blue.shade200),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              'Hi Arjun!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A1D2E),
              ),
            ),
            SizedBox(width: 8),
            Text('👋', style: TextStyle(fontSize: 24)),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'How can I help you today?',
          style: TextStyle(
            fontSize: 16,
            color: Color(0xFF8B8FA8),
          ),
        ),
      ],
    );
  }

  Widget _buildSuggestionGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.5,
      children: [
        _buildSuggestionCard(
          Icons.chat_bubble_outline_rounded,
          "Explain quantum computing in simple terms",
          const Color(0xFFEEEBFF),
          const Color(0xFF6B6BFF),
        ),
        _buildSuggestionCard(
          Icons.article_outlined,
          "Summarize this article for me",
          const Color(0xFFE6F7F0),
          const Color(0xFF42B883),
        ),
        _buildSuggestionCard(
          Icons.lightbulb_outline_rounded,
          "Give me ideas for a weekend project",
          const Color(0xFFFFF6E6),
          const Color(0xFFFFA900),
        ),
        _buildSuggestionCard(
          Icons.code_rounded,
          "Help me debug this code",
          const Color(0xFFEAF4FF),
          const Color(0xFF4A90E2),
        ),
      ],
    );
  }

  Widget _buildSuggestionCard(IconData icon, String text, Color bgColor, Color iconColor) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF0F0F5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: iconColor),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFF5A5D78),
                height: 1.3,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserMessage(String text) {
    return Align(
      alignment: Alignment.centerRight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFEEF0FF),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
            ),
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF1A1D2E),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text(
                '9:40 AM',
                style: TextStyle(fontSize: 11, color: Color(0xFFB0B3CC)),
              ),
              SizedBox(width: 4),
              Icon(Icons.done_all, size: 14, color: Color(0xFF6B6BFF)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAIMessage(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: const Color(0xFFF0F1FF),
          child: Icon(Icons.face_retouching_natural, size: 16, color: Colors.blue.shade200),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                  border: Border.all(color: const Color(0xFFF0F0F5)),
                ),
                child: Text(
                  text,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF1A1D2E),
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Text(
                    '9:41 AM',
                    style: TextStyle(fontSize: 11, color: Color(0xFFB0B3CC)),
                  ),
                  const Spacer(),
                  _buildMessageAction(Icons.copy_rounded),
                  const SizedBox(width: 8),
                  _buildMessageAction(Icons.thumb_up_outlined),
                  const SizedBox(width: 8),
                  _buildMessageAction(Icons.thumb_down_outlined),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMessageAction(IconData icon) {
    return Icon(icon, size: 16, color: const Color(0xFFB0B3CC));
  }

  Widget _buildInputBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
      decoration: const BoxDecoration(
        color: Colors.transparent,
      ),
      child: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.add, color: Color(0xFF1A1D2E)),
            ),
            Expanded(
              child: TextField(
                controller: _messageController,
                decoration: const InputDecoration(
                  hintText: 'Message nandy...',
                  hintStyle: TextStyle(color: Color(0xFFB0B3CC), fontSize: 14),
                  border: InputBorder.none,
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(right: 4),
              decoration: const BoxDecoration(
                color: Color(0xFF6B6BFF),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                onPressed: () {},
                icon: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
