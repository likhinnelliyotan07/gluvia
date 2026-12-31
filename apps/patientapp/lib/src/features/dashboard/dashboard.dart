/// Public API for the app-local dashboard feature.
library;

export 'data/datasources/dashboard_remote_datasource.dart';
export 'data/repositories/dashboard_repository_impl.dart';
export 'domain/entities/dashboard_metric.dart';
export 'domain/entities/patient_home_summary.dart';
export 'domain/repositories/dashboard_repository.dart';
export 'domain/services/nutrition_target_calculator.dart';
export 'domain/usecases/get_dashboard_metrics.dart';
export 'domain/usecases/refresh_dashboard_metrics.dart';
export 'presentation/view/dashboard_page.dart';
export 'presentation/view_model/dashboard_cubit.dart';
export 'presentation/view_model/dashboard_state.dart';
export 'presentation/widgets/add_food_sheet.dart';
export 'presentation/widgets/dashboard_metric_card.dart';
export 'presentation/widgets/patient_calorie_card.dart';
export 'presentation/widgets/patient_diet_card.dart';
export 'presentation/widgets/patient_diet_section.dart';
export 'presentation/widgets/patient_glucose_card.dart';
export 'presentation/widgets/patient_home_dialogs.dart';
export 'presentation/widgets/patient_home_header.dart';
export 'presentation/widgets/patient_insights_upcoming.dart';
export 'presentation/widgets/patient_quick_actions_row.dart';
export 'presentation/widgets/patient_weight_glucose_row.dart';
