/// Public API for the video_consultation shared feature package.
///
/// Applications consume the domain layer, repository implementations and
/// the view model; screens and navigation stay app-owned.
library;

export 'src/domain/entities/consultation_call.dart';
export 'src/domain/repositories/video_consultation_repository.dart';
export 'src/domain/usecases/get_consultation_calls.dart';
export 'src/domain/usecases/start_consultation_call.dart';
export 'src/data/datasources/video_consultation_remote_datasource.dart';
export 'src/data/datasources/video_consultation_local_datasource.dart';
export 'src/data/models/consultation_call_model.dart';
export 'src/data/repositories/video_consultation_repository_impl.dart';
export 'src/presentation/view_model/video_consultation_cubit.dart';
export 'src/presentation/view_model/video_consultation_state.dart';
export 'src/presentation/widgets/consultation_call_card.dart';

// NOTE: presentation/view/video_consultation_page.dart is intentionally NOT exported;
// applications own their screens and navigation.
