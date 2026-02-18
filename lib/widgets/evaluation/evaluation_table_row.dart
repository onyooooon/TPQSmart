import 'package:flutter/material.dart';
import '../../models/evaluation_model.dart';
import 'evaluation_detail_dialog.dart';

class EvaluationTableRow {
  static TableRow build({
    required BuildContext context,
    required EvaluationStudent student,
  }) {
    return TableRow(
      children: [
        _cell(student.id.toString(), center: true),
        _cell(student.name),
        _cell(student.tilawati),
        IconButton(
          icon: const Icon(Icons.remove_red_eye, size: 18),
          onPressed: () {
            showEvaluationDetail(context, student);
          },
        ),
      ],
    );
  }

  static Widget _cell(String text, {bool center = false}) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Text(
        text,
        textAlign: center ? TextAlign.center : TextAlign.left,
        style: const TextStyle(fontSize: 12),
      ),
    );
  }
}
