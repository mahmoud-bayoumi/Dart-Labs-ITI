import 'package:flutter/material.dart';

enum NotificationType { invite, follow, event, ticket, reminder, promo }

/// Notification data model — matches Figma notification screen design.
@immutable
class NotificationModel {
  const NotificationModel({
    required this.id,
    required this.senderName,
    required this.avatarUrl,
    required this.message,
    required this.timeAgo,
    this.type = NotificationType.event,
  });

  final String id;
  final String senderName;
  final String avatarUrl;
  final String message;
  final String timeAgo;
  final NotificationType type;
}
