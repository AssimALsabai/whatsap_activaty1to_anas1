import 'dart:async';
import 'package:flutter/material.dart';
import 'package:whats_app_clone/models/message_model.dart';

class ChatProvider extends ChangeNotifier {
  final String chatPartnerName;
  final List<MessageModel> _messages = [];

  ChatProvider({required this.chatPartnerName}) {
    _loadInitialMessages();
  }

  List<MessageModel> get messages => List.unmodifiable(_messages);

  void _loadInitialMessages() {
    // Populate some realistic default messages based on the partner's name
    final now = DateTime.now();
    if (chatPartnerName == "محمد علي") {
      _messages.addAll([
        MessageModel(
          senderId: 'other',
          content: "السلام عليكم ورحمة الله وبركاته",
          timestamp: now.subtract(const Duration(minutes: 30)),
        ),
        MessageModel(
          senderId: 'me',
          content: "وعليكم السلام ورحمة الله وبركاته، كيف حالك؟",
          timestamp: now.subtract(const Duration(minutes: 25)),
        ),
        MessageModel(
          senderId: 'other',
          content: "الحمد لله بخير، هل ستحضر اجتماع اليوم؟",
          timestamp: now.subtract(const Duration(minutes: 20)),
        ),
        MessageModel(
          senderId: 'me',
          content: "نعم بالتأكيد، سأكون هناك في الوقت المحدد.",
          timestamp: now.subtract(const Duration(minutes: 15)),
        ),
        MessageModel(
          senderId: 'other',
          content: "ممتاز، نراك لاحقاً!",
          timestamp: now.subtract(const Duration(minutes: 10)),
        ),
      ]);
    } else if (chatPartnerName == "فاطمة أحمد") {
      _messages.addAll([
        MessageModel(
          senderId: 'other',
          content: "مرحباً، هل انتهيتِ من المشروع؟",
          timestamp: now.subtract(const Duration(hours: 1)),
        ),
        MessageModel(
          senderId: 'me',
          content: "أهلاً فاطمة، نعم أقوم بالعمل عليه الآن، سينتهي قريباً.",
          timestamp: now.subtract(const Duration(minutes: 45)),
        ),
        MessageModel(
          senderId: 'other',
          content: "رائع جداً، متحمسة لرؤية النتيجة النهائية!",
          timestamp: now.subtract(const Duration(minutes: 40)),
        ),
      ]);
    } else if (chatPartnerName == "عمر حسن") {
      _messages.addAll([
        MessageModel(
          senderId: 'other',
          content: "كيف حالك يا صديقي؟",
          timestamp: now.subtract(const Duration(hours: 2)),
        ),
        MessageModel(
          senderId: 'me',
          content: "الحمد لله بخير، ماذا عنك؟",
          timestamp: now.subtract(const Duration(hours: 2, minutes: 58)),
        ),
        MessageModel(
          senderId: 'other',
          content: "بخير والحمد لله. أردت فقط الاطمئنان عليك.",
          timestamp: now.subtract(const Duration(hours: 1, minutes: 50)),
        ),
      ]);
    } else if (chatPartnerName == "ليلى محمود") {
      _messages.addAll([
        MessageModel(
          senderId: 'other',
          content: "السلام عليكم، كيف أحوالك؟",
          timestamp: now.subtract(const Duration(hours: 5)),
        ),
        MessageModel(
          senderId: 'me',
          content: "وعليكم السلام، بخير والحمد لله، وأنتِ كيفك؟",
          timestamp: now.subtract(const Duration(hours: 4, minutes: 55)),
        ),
        MessageModel(
          senderId: 'other',
          content: "بخير، شكراً على السؤال.",
          timestamp: now.subtract(const Duration(hours: 4, minutes: 50)),
        ),
      ]);
    } else {
      // Default initial messages for generic chat
      _messages.addAll([
        MessageModel(
          senderId: 'other',
          content: "مرحباً بك!",
          timestamp: now.subtract(const Duration(minutes: 5)),
        ),
      ]);
    }
  }

  void sendMessage(String content) {
    if (content.trim().isEmpty) return;

    _messages.add(MessageModel(
      senderId: 'me',
      content: content.trim(),
      timestamp: DateTime.now(),
    ));
    notifyListeners();

    _simulateAutoReply(content.trim());
  }

  void _simulateAutoReply(String userMessage) {
    // Simulate real-time response after a short delay
    Timer(const Duration(milliseconds: 1500), () {
      String reply = "";
      final lowerMsg = userMessage.toLowerCase();

      if (lowerMsg.contains("السلام") || lowerMsg.contains("مرحبا") || lowerMsg.contains("أهلاً") || lowerMsg.contains("اهلاً")) {
        reply = "وعليكم السلام وأهلاً بك! كيف يمكنني مساعدتك اليوم؟";
      } else if (lowerMsg.contains("كيف حالك") || lowerMsg.contains("شلونك")) {
        reply = "أنا بخير والحمد لله! شكراً لسؤالك. أتمنى أن تكون بخير أيضاً.";
      } else if (lowerMsg.contains("hi") || lowerMsg.contains("hello")) {
        reply = "Hello there! Hope you are doing great. How can I assist you?";
      } else if (lowerMsg.contains("how are you")) {
        reply = "I'm doing fantastic, thank you! How about yourself?";
      } else if (lowerMsg.contains("شكرا") || lowerMsg.contains("شكرًا") || lowerMsg.contains("thank")) {
        reply = "على الرحب والسعة! لا تتردد في مراسلتي في أي وقت.";
      } else {
        reply = "وصلت رسالتك: \"$userMessage\". سأرد عليك بالتفاصيل قريباً!";
      }

      _messages.add(MessageModel(
        senderId: 'other',
        content: reply,
        timestamp: DateTime.now(),
      ));
      notifyListeners();
    });
  }
}
