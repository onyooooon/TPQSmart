import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/evaluation_report_provider.dart';
import 'evaluation_table_row.dart';

class EvaluationTable extends StatelessWidget {
  const EvaluationTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<EvaluationReportProvider>(
      builder: (_, provider, __) {
        return SingleChildScrollView(
          child: Table(
            border: TableBorder.all(color: Colors.grey.shade300),
            columnWidths: const {
              0: FixedColumnWidth(40),
              1: FlexColumnWidth(2),
              2: FlexColumnWidth(1.5),
              3: FixedColumnWidth(50),
            },
            children: [
              _header(),
              ...provider.students.map(
                (s) => EvaluationTableRow.build(context: context, student: s),
              ),
            ],
          ),
        );
      },
    );
  }

  TableRow _header() => const TableRow(
    children: [_Cell('ID'), _Cell('Nama'), _Cell('Tilawati'), _Cell('Aksi')],
  );
}

class _Cell extends StatelessWidget {
  final String text;
  const _Cell(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Text(text, textAlign: TextAlign.center),
    );
  }
}
