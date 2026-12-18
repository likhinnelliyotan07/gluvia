import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../view_model/appointments_cubit.dart';
import '../view_model/appointments_state.dart';
import '../widgets/appointment_card.dart';

/// Reference page for the appointments feature.
///
/// Applications own their screens; this page exists so the package can be
/// previewed in isolation. All user-facing strings are injected by the
/// caller (apps localize them).
class AppointmentsPage extends StatelessWidget {
  /// Creates the page.
  const AppointmentsPage({
    super.key,
    required this.cubit,
    required this.title,
    required this.emptyTitle,
    required this.emptyMessage,
    required this.retryLabel,
  });

  /// The feature view model.
  final AppointmentsCubit cubit;

  /// Localized page title.
  final String title;

  /// Localized empty state title.
  final String emptyTitle;

  /// Localized empty state message.
  final String emptyMessage;

  /// Localized retry label.
  final String retryLabel;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: Scaffold(
        appBar: GlAppBar(title: Text(title)),
        body: BlocBuilder<AppointmentsCubit, AppointmentsState>(
          builder: (context, state) {
            return switch (state.status) {
              AppointmentsStatus.initial ||
              AppointmentsStatus.loading =>
                const GlLoader(),
              AppointmentsStatus.failure => GlErrorState(
                  message: state.errorMessage ?? emptyMessage,
                  retryLabel: retryLabel,
                  onRetry: () => context.read<AppointmentsCubit>().load(),
                ),
              AppointmentsStatus.success when state.items.isEmpty =>
                GlEmptyState(
                  title: emptyTitle,
                  message: emptyMessage,
                ),
              AppointmentsStatus.success => ListView.separated(
                  padding: const EdgeInsets.all(GlSpacing.lg),
                  itemCount: state.items.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: GlSpacing.md),
                  itemBuilder: (context, index) =>
                      AppointmentCard(item: state.items[index]),
                ),
            };
          },
        ),
      ),
    );
  }
}
