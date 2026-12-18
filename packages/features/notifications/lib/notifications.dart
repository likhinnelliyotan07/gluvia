/// Public API for the notifications shared feature package.
///
/// Applications consume the domain layer, repository implementations and
/// the view model; screens and navigation stay app-owned.
library;

export 'src/domain/entities/app_notification.dart';
export 'src/domain/repositories/notifications_repository.dart';
export 'src/domain/usecases/get_notifications.dart';
export 'src/domain/usecases/mark_notification_read.dart';
export 'src/data/datasources/notifications_remote_datasource.dart';
export 'src/data/datasources/notifications_local_datasource.dart';
export 'src/data/models/app_notification_model.dart';
export 'src/data/repositories/notifications_repository_impl.dart';
export 'src/presentation/view_model/notifications_cubit.dart';
export 'src/presentation/view_model/notifications_state.dart';
export 'src/presentation/widgets/app_notification_card.dart';

// NOTE: presentation/view/notifications_page.dart is intentionally NOT exported;
// applications own their screens and navigation.
