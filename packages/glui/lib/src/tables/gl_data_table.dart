import 'package:flutter/material.dart';

/// Themed wrapper around [DataTable] with horizontal scrolling.
class GlDataTable extends StatelessWidget {
  /// Creates a data table.
  const GlDataTable({super.key, required this.columns, required this.rows});

  /// Column definitions.
  final List<DataColumn> columns;

  /// Row data.
  final List<DataRow> rows;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(columns: columns, rows: rows),
    );
  }
}
