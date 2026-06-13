import 'package:chat_bot/app/chat/widgets/message_bubble.dart';
import 'package:chat_bot/app/utils/app_resposive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/app_constants.dart';
import '../controllers/pdf_controller.dart';

class ChatView extends StatefulWidget {
  const ChatView({super.key});

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  late final TextEditingController _textController;
  late final ScrollController _scrollController;
  late final PdfController _controller;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController();
    _scrollController = ScrollController();
    _controller = Get.find<PdfController>();
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _sendMessage() async {
    final text = _textController.text.trim();
    if (text.isEmpty) return;

    _textController.clear();
    await _controller.askQuestion(text);
    _scrollToBottom();
  }

  @override
  Widget build(BuildContext context) {
    final width =
        AppResponsive.isDesktop(context)
            ? 900.0
            : AppResponsive.isTablet(context)
            ? 700.0
            : double.infinity;

    return Scaffold(
      backgroundColor: AppConstants.bgdColor,
      body: Center(
        child: Container(
          width: width,
          color: Colors.white,
          child: Column(
            children: [
              Container(
                height: 65,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                color: AppConstants.primaryColor,
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Get.back(),
                      icon: const Icon(
                        Icons.arrow_back_outlined,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Obx(
                        () => Text(
                          _controller.fileName.value.isEmpty
                              ? 'PDF Chat'
                              : _controller.fileName.value,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: AppResponsive.isMobile(context) ? 14 : 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: _controller.clearChat,
                      icon: const Icon(Icons.delete, color: Colors.white),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Obx(() {
                  _scrollToBottom();

                  if (_controller.messages.isEmpty) {
                    return Center(
                      child: Text(
                        'Ask anything from document',
                        style: TextStyle(
                          color: AppConstants.textSecondaryColor,
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(12),
                    itemCount: _controller.messages.length,
                    itemBuilder: (context, index) {
                      return MessageBubble(
                        message: _controller.messages[index],
                      );
                    },
                  );
                }),
              ),

              Obx(
                () =>
                    _controller.isAnswering.value
                        ? const Padding(
                          padding: EdgeInsets.all(8),
                          child: CircularProgressIndicator(),
                        )
                        : const SizedBox(),
              ),

              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _textController,
                        decoration: InputDecoration(
                          hintText: 'Ask question...',
                          filled: true,
                          fillColor: AppConstants.bgdColor,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onSubmitted: (_) => _sendMessage(),
                      ),
                    ),
                    const SizedBox(width: 10),
                    CircleAvatar(
                      backgroundColor: AppConstants.primaryColor,
                      child: IconButton(
                        onPressed: _sendMessage,
                        icon: const Icon(Icons.send, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
