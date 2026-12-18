import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../view_model/clinical_records_cubit.dart';
import '../view_model/clinical_records_state.dart';
import '../widgets/clinical_record_card.dart';

/// Reference page for the clinical_records feature.
///
/// Applications own their screens; this page exists so the package can be
/// previewed in isolation. All user-facing strings are injected by the
/// caller (apps localize them).
class ClinicalRecordsPage extends StatelessWidget {
  /// Creates the page.
  const ClinicalRecordsPage({
    super.key,
    required this.cubit,
    required this.title,
    required this.emptyTitle,
    required this.emptyMessage,
    required this.retryLabel,
  });

  /// The feature view model.
  final ClinicalRecordsCubit cubit;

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
        body: BlocBuilder<ClinicalRecordsCubit, ClinicalRecordsState>(
          builder: (context, state) {
            return switch (state.status) {
              ClinicalRecordsStatus.initial ||
              ClinicalRecordsStatus.loading =>
                const GlLoader(),
              ClinicalRecordsStatus.failure => GlErrorState(
                  message: state.errorMessage ?? emptyMessage,
                  retryLabel: retryLabel,
                  onRetry: () => context.read<ClinicalRecordsCubit>().load(),
                ),
              ClinicalRecordsStatus.success when state.items.isEmpty =>
                GlEmptyState(
                  title: emptyTitle,
                  message: emptyMessage,
                ),
              ClinicalRecordsStatus.success => ListView.separated(
                  padding: const EdgeInsets.all(GlSpacing.lg),
                  itemCount: state.items.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: GlSpacing.md),
                  itemBuilder: (context, index) =>
                      ClinicalRecordCard(item: state.items[index]),
                ),
            };
          },
        ),
      ),
    );
  }
}
