import 'package:glcore/glcore.dart';

/// Supabase integration exception.
class SupabaseIntegrationException extends GlError {
  /// Creates the exception.
  const SupabaseIntegrationException(super.message, {super.code});
}
