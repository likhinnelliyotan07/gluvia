import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection_container.dart';
import '../view_model/dashboard_cubit.dart';
import '../view_model/dashboard_state.dart';
import '../widgets/add_food_sheet.dart';
import '../widgets/patient_diet_card.dart';
import '../widgets/patient_diet_section.dart';
import '../widgets/patient_glucose_card.dart';
import '../widgets/patient_home_dialogs.dart';
import '../widgets/patient_home_header.dart';
import '../widgets/patient_insights_upcoming.dart';
import '../widgets/patient_quick_actions_row.dart';

/// Patient Home Screen for Gluvia Connect (`MyHealth`).
///
/// Matches the Gluvia Connect home design while using exact Supabase data
/// for glucose readings, weight/target calorie calculations, and diet logs.
class DashboardPage extends StatelessWidget {
  /// Creates the page.
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<DashboardCubit>()..load(),
      child: const _DashboardView(),
    );
  }
}

class _DashboardView extends StatelessWidget {
  const _DashboardView();

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final splashTheme = GlSplashThemeExtension.of(context);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              splashTheme.backgroundTop,
              splashTheme.backgroundBottom.withValues(alpha: 0.45),
              Theme.of(context).colorScheme.surface,
            ],
            stops: const [0.0, 0.32, 0.65],
          ),
        ),
        child: SafeArea(
          child: BlocBuilder<DashboardCubit, DashboardState>(
            builder: (context, state) {
              if (state.status == DashboardStatus.initial ||
                  state.status == DashboardStatus.loading) {
                return const GlLoader();
              }
              if (state.status == DashboardStatus.failure &&
                  state.summary == null) {
                return GlErrorState(
                  message: state.errorMessage ?? 'Unable to load home data.',
                  retryLabel: 'Retry',
                  onRetry: () => context.read<DashboardCubit>().load(),
                );
              }
              final summary = state.summary;
              if (summary == null) return const GlLoader();

              final cubit = context.read<DashboardCubit>();
              void openAddFood() => showAddFoodSheet(
                    context,
                    foods: summary.foodsCatalog,
                    onAddFood: (food, meal, servings) => cubit.addDietLog(
                      food: food,
                      mealType: meal,
                      servings: servings,
                    ),
                  );
              void openWeightTarget() => showWeightTargetDialog(
                    context,
                    initialWeight: summary.weightKg,
                    initialTargetWeight: summary.targetWeightKg,
                    initialActivity: summary.activityLevel,
                    onSave: (w, t, act) => cubit.updateWeightTarget(
                      weightKg: w,
                      targetWeightKg: t,
                      activityLevel: act,
                    ),
                  );

              return RefreshIndicator(
                onRefresh: cubit.load,
                child: ListView(
                  padding: EdgeInsets.fromLTRB(
                    dims.spacingMd,
                    dims.spacingSm + 4,
                    dims.spacingMd,
                    dims.spacingLg,
                  ),
                  children: [
                    PatientHomeHeader(
                      fullName: summary.fullName,
                      avatarUrl: summary.avatarUrl,
                      onNotificationsTap: () => context.push('/notifications'),
                      onProfileTap: () => context.go('/home/profile'),
                    ),
                    PatientGlucoseCard(
                      summary: summary,
                      onTapLog: () => showLogGlucoseDialog(
                        context,
                        onSave: (val, type) => cubit.logGlucoseReading(
                          valueMgDl: val,
                          readingType: type,
                        ),
                      ),
                    ),
                    SizedBox(height: dims.spacingMd - 2),
                    PatientDietCard(
                      summary: summary,
                      onAddMeal: openAddFood,
                      onSetWeightTarget: openWeightTarget,
                    ),
                    SizedBox(height: dims.spacingMd - 2),
                    PatientQuickActionsRow(
                      onBookConsultation: () =>
                          context.go('/home/appointments'),
                      onViewReports: () => context.push('/glucose-reports'),
                      onTrackMeds: () => context.push('/health-tracking'),
                      onLogActivity: () => context.push('/activity-tracking'),
                      onTrackWeight: openWeightTarget,
                      onWaterTracker: () => context.push('/health-tracking'),
                    ),
                    SizedBox(height: dims.spacingMd - 2),
                    PatientHealthInsightsCard(
                      summary: summary,
                      onViewDetails: () => context.push('/glucose-reports'),
                    ),
                    SizedBox(height: dims.spacingMd - 2),
                    PatientUpcomingCard(
                      onSeeAll: () => context.go('/home/appointments'),
                    ),
                    if (summary.todayLogs.isNotEmpty) ...[
                      SizedBox(height: dims.spacingMd - 2),
                      PatientDietSection(
                        logs: summary.todayLogs,
                        onAddFood: openAddFood,
                        onDeleteLog: cubit.deleteDietLog,
                      ),
                    ],
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
