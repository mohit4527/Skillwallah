// ask_doubt_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skillwallah/const/app_color.dart';

// ============ DOUBT MESSAGE MODEL ============
class DoubtMessage {
  final String message;
  final bool isUser;
  final DateTime timestamp;

  DoubtMessage({
    required this.message,
    required this.isUser,
    required this.timestamp,
  });
}

// ============ ASK DOUBT CONTROLLER ============
class AskDoubtController extends GetxController {
  var messages = <DoubtMessage>[].obs;
  final TextEditingController messageController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    // Initial greeting message
    _addMessage('Hi! 👋 How can I help you today? Ask me anything about your course!', false);
  }

  void sendMessage() {
    if (messageController.text.trim().isEmpty) return;

    final userMessage = messageController.text.trim();
    _addMessage(userMessage, true);
    messageController.clear();

    // Simulate bot response
    Future.delayed(Duration(milliseconds: 500), () {
      _addMessage(_getBotResponse(userMessage), false);
      _scrollToBottom();
    });

    _scrollToBottom();
  }

  void _addMessage(String text, bool isUser) {
    messages.add(DoubtMessage(
      message: text,
      isUser: isUser,
      timestamp: DateTime.now(),
    ));
  }

  void _scrollToBottom() {
    Future.delayed(Duration(milliseconds: 100), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String _getBotResponse(String question) {
    // Simple bot responses - replace with API calls later
    final q = question.toLowerCase();

    if (q.contains('hello') || q.contains('hi')) {
      return 'Hello! I\'m here to help you with your doubts. What would you like to know?';
    } else if (q.contains('how') || q.contains('what')) {
      return 'Great question! I\'ll help you understand this better. Can you provide more details?';
    } else if (q.contains('thank')) {
      return 'You\'re welcome! Feel free to ask if you have more questions. 😊';
    } else {
      return 'That\'s a good doubt! Based on what you\'ve asked, here\'s what I think:\n\n• Point 1: This is important\n• Point 2: This helps understand better\n\nLet me know if you need more clarification!';
    }
  }

  @override
  void onClose() {
    messageController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}

// ============ ASK DOUBT SCREEN ============
class AskDoubtScreen extends StatelessWidget {
  final AskDoubtController controller = Get.put(AskDoubtController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.cardBackground,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: AppColors.textPrimary),
          onPressed: () => Get.back(),
        ),
        centerTitle: true,
        title: Column(
          children: [
            Text(
              'Ask Your Doubt',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Get instant help',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Obx(() => ListView.builder(
                controller: controller.scrollController,
                padding: EdgeInsets.all(16),
                itemCount: controller.messages.length,
                itemBuilder: (context, index) {
                  final message = controller.messages[index];
                  return _buildMessageBubble(message);
                },
              )),
            ),

            // Message Input Field
            _buildMessageInput(),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageBubble(DoubtMessage message) {
    return Align(
      alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.only(bottom: 12),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: message.isUser
              ? AppColors.primaryBlue
              : AppColors.cardBackground,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(18),
            topRight: Radius.circular(18),
            bottomLeft: Radius.circular(message.isUser ? 18 : 4),
            bottomRight: Radius.circular(message.isUser ? 4 : 18),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: message.isUser
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            Text(
              message.message,
              style: TextStyle(
                color: message.isUser
                    ? AppColors.textWhite
                    : AppColors.textPrimary,
                fontSize: 14,
                height: 1.4,
              ),
            ),
            SizedBox(height: 4),
            Text(
              _formatTime(message.timestamp),
              style: TextStyle(
                color: message.isUser
                    ? AppColors.textWhite.withOpacity(0.7)
                    : AppColors.textSecondary,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller.messageController,
              decoration: InputDecoration(
                hintText: 'Ask your doubt...',
                hintStyle: TextStyle(color: AppColors.textSecondary),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide(color: AppColors.grey300),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide(color: AppColors.grey300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide(color: AppColors.primaryBlue, width: 2),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                filled: true,
                fillColor: AppColors.background,
              ),
              maxLines: null,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => controller.sendMessage(),
            ),
          ),
          SizedBox(width: 12),
          GestureDetector(
            onTap: controller.sendMessage,
            child: Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryBlue.withOpacity(0.3),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                Icons.send_rounded,
                color: AppColors.textWhite,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}

// ============ ASK DOUBT BUTTON WIDGET - CLEAN BORDERS ============
class AskDoubtButton extends StatefulWidget {
  @override
  _AskDoubtButtonState createState() => _AskDoubtButtonState();
}

class _AskDoubtButtonState extends State<AskDoubtButton> {
  bool _isTapped = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'ask_doubt'.tr,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        SizedBox(height: 12),
        GestureDetector(
          onTapDown: (_) {
            setState(() {
              _isTapped = true;
            });
          },
          onTapUp: (_) {
            setState(() {
              _isTapped = false;
            });
            Get.to(() => AskDoubtScreen());
          },
          onTapCancel: () {
            setState(() {
              _isTapped = false;
            });
          },
          child: AnimatedContainer(
            duration: Duration(milliseconds: 150),
            margin: EdgeInsets.only(bottom: 14, left: 16, right: 16),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(16),
              // COMPLETELY CLEAN - Only show border on tap
              border: _isTapped
                  ? Border.all(color: AppColors.primaryBlue, width: 2)
                  : null, // NO BORDER initially
              boxShadow: [
                BoxShadow(
                  color: _isTapped
                      ? AppColors.primaryBlue.withOpacity(0.3)
                      : AppColors.grey300.withOpacity(0.5),
                  blurRadius: _isTapped ? 16 : 12,
                  offset: Offset(0, _isTapped ? 6 : 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: AppColors.categoryTech.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    Icons.help_outline_rounded,
                    color: AppColors.categoryTech,
                    size: 35,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'have_doubt'.tr,
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'ask_instantly'.tr,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.primaryOrange,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.categoryTech.withOpacity(0.3),
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Text(
                    'Ask',
                    style: TextStyle(
                      color: AppColors.textWhite,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
