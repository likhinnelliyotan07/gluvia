import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:appointments/appointments.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../widgets/appointment_tile.dart';

/// Page composing the shared appointments feature for Gluvia Clinical.
class AppointmentsPage extends StatelessWidget {
  /// Creates the page.
  const AppointmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AppointmentsCubit>()..load(),
      child: const _AppointmentsPageView(),
    );
  }
}

class _AppointmentsPageView extends StatelessWidget {
  const _AppointmentsPageView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureAppointmentsTitle)),
      body: BlocBuilder<AppointmentsCubit, AppointmentsState>(
        builder: (context, state) {
          return switch (state.status) {
            AppointmentsStatus.initial ||
            AppointmentsStatus.loading =>
              const GlLoader(),
            AppointmentsStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<AppointmentsCubit>().load(),
              ),
            AppointmentsStatus.success when state.items.isEmpty => GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            AppointmentsStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => AppointmentTile(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
