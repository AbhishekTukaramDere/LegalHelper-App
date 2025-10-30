// ignore_for_file: use_super_parameters

import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/chat_message_model.dart';
import 'package:intl/intl.dart';

class MessageBubble extends StatelessWidget {
  final ChatMessage message;

  const MessageBubble({Key? key, required this.message}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment:
            message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!message.isUser) _buildAvatar(false),
          if (!message.isUser) const SizedBox(width: 8),
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: message.isUser
                    ? AppColors.primaryBlue
                    : Theme.of(context).colorScheme.surface, // [cite: 2334]
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16), // [cite: 2334]
                  topRight: const Radius.circular(16), // [cite: 2334]
                  bottomLeft:
                      Radius.circular(message.isUser ? 16 : 4), // [cite: 2334]
                  bottomRight:
                      Radius.circular(message.isUser ? 4 : 16), // [cite: 2335]
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05), // [cite: 2335]
                    blurRadius: 5, // [cite: 2336]
                    offset: const Offset(0, 2), // [cite: 2336]
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // [cite: 2337]
                children: [
                  // ✨ ---- REPLACED Text WITH MarkdownBody ---- ✨
                  MarkdownBody(
                    data: message.text, // The raw message text with Markdown
                    selectable: true, // Allow users to select/copy text
                    styleSheet: MarkdownStyleSheet(
                      p: TextStyle(
                        // Style for paragraphs (normal text)
                        fontSize: 14, // [cite: 2338]
                        color: message.isUser
                            ? AppColors.textWhite // [cite: 2338]
                            : Theme.of(context)
                                .colorScheme
                                .onBackground, // [cite: 2338]
                        height: 1.4, // [cite: 2339]
                      ),
                      strong: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: message.isUser
                            ? AppColors.textWhite
                            : Theme.of(context).colorScheme.onBackground,
                        height: 1.4,
                      ),
                    ),
                  ),

                  const SizedBox(height: 4),
                  Text(
                    DateFormat('hh:mm a')
                        .format(message.timestamp), // [cite: 2340]
                    style: TextStyle(
                      fontSize: 10, // [cite: 2340]
                      color: message.isUser
                          ? AppColors.textWhite.withOpacity(0.7) // [cite: 2341]
                          : AppColors.textTertiary, // [cite: 2341]
                    ),
                  ),
                ],
              ),
            ), // [cite: 2342]
          ),
          if (message.isUser) const SizedBox(width: 8), // [cite: 2342]
          if (message.isUser) _buildAvatar(true), // [cite: 2342]
        ],
      ),
    );
  }

  // _buildAvatar remains the same [cite: 2343-2345]
  Widget _buildAvatar(bool isUser) {
    return Container(
      width: 32, // [cite: 2343]
      height: 32, // [cite: 2343]
      decoration: BoxDecoration(
        gradient: isUser
            ? AppColors.primaryGradient // [cite: 2343]
            : LinearGradient(
                // [cite: 2343]
                colors: [
                  AppColors.success,
                  AppColors.success.withOpacity(0.7)
                ], // [cite: 2343]
              ),
        shape: BoxShape.circle, // [cite: 2344]
      ),
      child: Icon(
        isUser ? Icons.person : Icons.psychology, // [cite: 2344]
        color: AppColors.textWhite, // [cite: 2344]
        size: 18, // [cite: 2344]
      ),
    );
  }
}
