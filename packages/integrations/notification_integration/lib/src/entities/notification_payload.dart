import 'package:equatable/equatable.dart';

/// Notification categories used for routing and permissions.
enum NotificationCategory { appointment, glucoseAlert, message, medication }

/// A notification to dispatch.
class NotificationPayload extends Equatable {
  /// Creates the payload.
  const NotificationPayload({
    required this.category,
    required this.title,
    required this.body,
    this.recipientId,
  });

  /// Routing category.
  final NotificationCategory category;

  /// Localized title (built by the caller).
  final String title;

  /// Localized body (built by the caller).
  final String body;

  /// Target user, when addressed.
  final String? recipientId;

  @override
  List<Object?> get props => [category, title, body, recipientId];
}
