class EvaluationStudent {
  final int id;
  final String name;
  final String tilawati;
  final String kemampuan;
  final String photo;
  final EvaluationDetail detail;

  EvaluationStudent({
    required this.id,
    required this.name,
    required this.tilawati,
    required this.kemampuan,
    required this.photo,
    required this.detail,
  });
}

class EvaluationDetail {
  final String tilawati;
  final String kemampuan;
  final String hafalan;
  final String tataKrama;
  final String catatan;

  EvaluationDetail({
    required this.tilawati,
    required this.kemampuan,
    required this.hafalan,
    required this.tataKrama,
    required this.catatan,
  });
}
