import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../../core/di/injection_container.dart';
import '../../../../../core/extensions/context_extensions.dart';
import '../view_model/device_integrations_cubit.dart';
import '../view_model/device_integrations_state.dart';
import '../widgets/integrated_device_card.dart';

/// DeviceIntegrations page for Gluvia Care.
class DeviceIntegrationsPage extends StatelessWidget {
  /// Creates the page.
  const DeviceIntegrationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<DeviceIntegrationsCubit>()..load(),
      child: const _DeviceIntegrationsView(),
    );
  }
}

class _DeviceIntegrationsView extends StatelessWidget {
  const _DeviceIntegrationsView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureAdminDeviceIntegrationsTitle)),
      body: BlocBuilder<DeviceIntegrationsCubit, DeviceIntegrationsState>(
        builder: (context, state) {
          return switch (state.status) {
            DeviceIntegrationsStatus.initial ||
            DeviceIntegrationsStatus.loading =>
              const GlLoader(),
            DeviceIntegrationsStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<DeviceIntegrationsCubit>().load(),
              ),
            DeviceIntegrationsStatus.success when state.items.isEmpty =>
              GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            DeviceIntegrationsStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => IntegratedDeviceCard(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
