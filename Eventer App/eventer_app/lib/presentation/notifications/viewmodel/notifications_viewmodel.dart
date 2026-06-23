import 'package:flutter/material.dart';
import 'package:eventer_app/data/datasources/dummy_data_source.dart';
import 'package:eventer_app/data/models/notification_model.dart';

/// ViewModel for the Notifications screen.
class NotificationsViewModel extends ChangeNotifier {
  bool isLoading = false;

  final List<NotificationModel> notifications =
      List.from(DummyDataSource.notifications);
}