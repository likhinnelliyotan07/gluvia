/// Public API for the messaging shared feature package.
///
/// Applications consume the domain layer, repository implementations and
/// the view model; screens and navigation stay app-owned.
library;

export 'src/domain/entities/chat_message.dart';
export 'src/domain/repositories/messaging_repository.dart';
export 'src/domain/usecases/get_messages.dart';
export 'src/domain/usecases/send_message.dart';
export 'src/data/datasources/messaging_remote_datasource.dart';
export 'src/data/datasources/messaging_local_datasource.dart';
export 'src/data/models/chat_message_model.dart';
export 'src/data/repositories/messaging_repository_impl.dart';
export 'src/presentation/view_model/messaging_cubit.dart';
export 'src/presentation/view_model/messaging_state.dart';
export 'src/presentation/widgets/chat_message_card.dart';

// NOTE: presentation/view/messaging_page.dart is intentionally NOT exported;
// applications own their screens and navigation.
