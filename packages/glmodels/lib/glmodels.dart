/// Cross-feature data models and DTOs.
///
/// Only user/patient/doctor/coach profiles shared by multiple features are
/// modeled here; feature-owned models live inside their feature packages.
library;

export 'src/user/user_model.dart';
export 'src/patient/patient_profile_model.dart';
export 'src/doctor/doctor_profile_model.dart';
export 'src/coach/coach_profile_model.dart';
export 'src/dto/api_response_dto.dart';
export 'src/dto/pagination_dto.dart';
