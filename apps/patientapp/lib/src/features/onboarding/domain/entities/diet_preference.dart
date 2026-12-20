import 'package:equatable/equatable.dart';

/// A selectable diet type loaded from the backend catalog.
class DietPreference extends Equatable {
  /// Creates the preference.
  const DietPreference({required this.dietType, this.notes});

  /// Preferred diet type (the option catalog key).
  final String dietType;

  /// Optional notes.
  final String? notes;

  @override
  List<Object?> get props => [dietType, notes];
}
