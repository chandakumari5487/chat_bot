import 'package:chat_bot/app/models/chat_message.dart';
import 'package:chat_bot/app/utils/app_constants.dart';
import 'package:flutter/material.dart';

class MessageBubble extends StatelessWidget {
  final ChatMessage message;

  const MessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final bool isUser = message.isUser;

    final bool isNoInfo = message.text.contains("I don't have any information");

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,

      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.78,
        ),

        margin: const EdgeInsets.symmetric(vertical: 4),

        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),

        decoration: BoxDecoration(
          color:
              isUser
                  ? AppConstants.primaryColor
                  : isNoInfo
                  ? AppConstants.orangeColor.withOpacity(0.1)
                  : AppConstants.crdColor,

          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isUser ? 16 : 4),
            bottomRight: Radius.circular(isUser ? 4 : 16),
          ),

          border: isNoInfo ? Border.all(color: AppConstants.orangeColor) : null,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // NOT FOUND LABEL
            if (!isUser && isNoInfo)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),

                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 14,
                      color: AppConstants.orangeColor,
                    ),

                    const SizedBox(width: 4),

                    Text(
                      'Not found in document',

                      style: TextStyle(
                        fontSize: 11,
                        color: AppConstants.orangeColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

            // MESSAGE TEXT
            Text(
              message.text,

              style: TextStyle(
                color:
                    isUser
                        ? AppConstants.secondaryColor
                        : AppConstants.primaryColor,

                fontSize: 14.5,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
