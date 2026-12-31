import 'dart:typed_data';

import 'package:glnetwork/glnetwork.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../clients/supabase_client_provider.dart';

/// Generic table access for feature data sources.
///
/// Feature data sources call this gateway instead of importing
/// `supabase_flutter` directly; Supabase calls stay inside
/// `supabase_integration`.
class SupabaseTableGateway {
  /// Creates the gateway.
  SupabaseTableGateway({required SupabaseClientProvider clientProvider})
      : _clientProvider = clientProvider;

  final SupabaseClientProvider _clientProvider;

  /// Id of the currently signed-in user, or `null` when signed out.
  String? get currentUserId {
    if (!_clientProvider.isInitialized) {
      return null;
    }
    return Supabase.instance.client.auth.currentUser?.id;
  }

  /// Inserts [rows] into [table].
  Future<void> insert(
    String table,
    List<Map<String, dynamic>> rows,
  ) =>
      _guard(() async {
        await Supabase.instance.client.from(table).insert(rows);
      });

  /// Upserts [rows] into [table] with [onConflict] as the conflict key.
  Future<void> upsert(
    String table,
    List<Map<String, dynamic>> rows, {
    String? onConflict,
  }) =>
      _guard(() async {
        await Supabase.instance.client
            .from(table)
            .upsert(rows, onConflict: onConflict);
      });

  /// Updates the row in [table] where [matchColumn] = [matchValue].
  Future<void> update(
    String table,
    Map<String, dynamic> values, {
    required String matchColumn,
    required Object matchValue,
  }) =>
      _guard(() async {
        await Supabase.instance.client
            .from(table)
            .update(values)
            .eq(matchColumn, matchValue);
      });

  /// Deletes rows in [table] where [matchColumn] = [matchValue].
  Future<void> deleteWhere(
    String table, {
    required String matchColumn,
    required Object matchValue,
  }) =>
      _guard(() async {
        await Supabase.instance.client
            .from(table)
            .delete()
            .eq(matchColumn, matchValue);
      });

  /// Selects rows in [table] where [matchColumn] = [matchValue].
  Future<List<Map<String, dynamic>>> selectWhere(
    String table, {
    required String matchColumn,
    required Object matchValue,
    String? orderBy,
    bool ascending = true,
  }) =>
      _guard(() async {
        final query = Supabase.instance.client
            .from(table)
            .select()
            .eq(matchColumn, matchValue);
        final data = orderBy == null
            ? await query
            : await query.order(orderBy, ascending: ascending);
        return List<Map<String, dynamic>>.from(data);
      });

  /// Selects all rows in [table], optionally ordered by [orderBy].
  Future<List<Map<String, dynamic>>> selectAll(
    String table, {
    String? orderBy,
    bool ascending = true,
  }) =>
      _guard(() async {
        final query = Supabase.instance.client.from(table).select();
        final data = orderBy == null
            ? await query
            : await query.order(orderBy, ascending: ascending);
        return List<Map<String, dynamic>>.from(data);
      });

  /// Uploads binary [bytes] to [bucket] at [path] and returns its public URL.
  Future<String> uploadPublicBytes({
    required String bucket,
    required String path,
    required Uint8List bytes,
    String contentType = 'image/jpeg',
  }) =>
      _guard(() async {
        final storage = Supabase.instance.client.storage.from(bucket);
        await storage.uploadBinary(
          path,
          bytes,
          fileOptions: FileOptions(contentType: contentType, upsert: true),
        );
        return storage.getPublicUrl(path);
      });

  Future<T> _guard<T>(Future<T> Function() action) async {
    if (!_clientProvider.isInitialized) {
      throw const NetworkException('Supabase is not configured.');
    }
    try {
      return await action();
    } on PostgrestException catch (error) {
      throw NetworkException(error.message, code: error.code);
    }
  }
}
