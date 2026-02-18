import 'package:flutter/material.dart';
import '../../common/app_colors.dart';
import '../../models/student_progress_model.dart';

class ProgressFormSheet extends StatefulWidget {
  final StudentProgress student;
  final Function(ProgressData) onSave; // WAJIB ADA - callback untuk save

  const ProgressFormSheet({
    super.key,
    required this.student,
    required this.onSave, // REQUIRED
  });

  @override
  State<ProgressFormSheet> createState() => _ProgressFormSheetState();
}

class _ProgressFormSheetState extends State<ProgressFormSheet> {
  String? tilawati;
  String? kemampuan;
  final halamanController = TextEditingController();
  final hafalanController = TextEditingController();
  final ayatController = TextEditingController();
  final tataKramaController = TextEditingController();
  final catatanController = TextEditingController();

  @override
  void initState() {
    super.initState();
    
    // Load existing data jika ada
    if (widget.student.hasProgress && widget.student.data != null) {
      final data = widget.student.data!;
      
      // Parse tilawati
      if (data.tilawati.contains(' - ')) {
        final parts = data.tilawati.split(' - ');
        tilawati = parts[0];
        halamanController.text = parts.length > 1 ? parts[1] : '';
      } else {
        tilawati = data.tilawati;
      }
      
      kemampuan = data.kemampuan;
      
      // Parse hafalan
      if (data.hafalan.contains('(') && data.hafalan.contains(')')) {
        final regex = RegExp(r'(.*?)\s*\((.*?)\)');
        final match = regex.firstMatch(data.hafalan);
        if (match != null) {
          hafalanController.text = match.group(1)?.trim() ?? '';
          ayatController.text = match.group(2)?.trim() ?? '';
        } else {
          hafalanController.text = data.hafalan;
        }
      } else {
        hafalanController.text = data.hafalan;
      }
      
      tataKramaController.text = data.tataKrama;
      catatanController.text = data.catatan;
    }
  }

  @override
  void dispose() {
    halamanController.dispose();
    hafalanController.dispose();
    ayatController.dispose();
    tataKramaController.dispose();
    catatanController.dispose();
    super.dispose();
  }

  bool get isValid {
    return tilawati != null && 
           tilawati!.isNotEmpty && 
           kemampuan != null && 
           kemampuan!.isNotEmpty &&
           hafalanController.text.isNotEmpty;
  }

  void _handleSave() {
    if (!isValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Harap isi semua field yang wajib (*)'),
        ),
      );
      return;
    }

    // Build tilawati display
    String tilawatiDisplay = tilawati!;
    if (halamanController.text.isNotEmpty) {
      tilawatiDisplay = '$tilawati - ${halamanController.text}';
    }

    // Build hafalan display
    String hafalanDisplay = hafalanController.text;
    if (ayatController.text.isNotEmpty) {
      hafalanDisplay = '${hafalanController.text} (${ayatController.text})';
    }

    final data = ProgressData(
      tilawati: tilawatiDisplay,
      kemampuan: kemampuan!,
      hafalan: hafalanDisplay,
      tataKrama: tataKramaController.text.isEmpty ? '-' : tataKramaController.text,
      catatan: catatanController.text.isEmpty ? '-' : catatanController.text,
    );

    // Panggil callback onSave
    widget.onSave(data);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          top: 16,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ===== HANDLE =====
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              // Title
              Center(
                child: Text(
                  'Perkembangan: ${widget.student.name}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // ===== FORM =====
              _label('Tilawati *'),
              _dropdown(
                value: tilawati,
                hint: 'Pilih jilid...',
                items: const [
                  'Jilid 1',
                  'Jilid 2',
                  'Jilid 3',
                  'Jilid 4',
                  'Jilid 5',
                  'Jilid 6',
                  'Al-Quran',
                ],
                onChanged: (v) => setState(() => tilawati = v),
              ),
              _label('Halaman'),
              _input(controller: halamanController, hint: 'Contoh: Halaman 5'),
              _label('Kemampuan *'),
              _dropdown(
                value: kemampuan,
                hint: 'Pilih kemampuan...',
                items: const [
                  'Sangat Baik',
                  'Baik',
                  'Cukup',
                  'Perlu bimbingan',
                ],
                onChanged: (v) => setState(() => kemampuan = v),
              ),
              _label('Hafalan *'),
              _input(
                controller: hafalanController,
                hint: 'Contoh: Surah Al-Fatihah',
              ),
              _label('Ayat'),
              _input(controller: ayatController, hint: 'Contoh: Ayat 1-7'),
              _label('Tata Krama'),
              _textarea(
                controller: tataKramaController,
                hint: 'Catatan perilaku dan tata krama siswa...',
              ),
              _label('Catatan'),
              _textarea(
                controller: catatanController,
                hint: 'Catatan tambahan perkembangan siswa...',
              ),
              const SizedBox(height: 24),
              // ===== BUTTON =====
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[400],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text(
                        'Batal',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: isValid ? _handleSave : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isValid ? AppColors.primary : Colors.grey,
                        disabledBackgroundColor: Colors.grey,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text(
                        'Simpan',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ===== WIDGET HELPERS =====
  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 6, top: 12),
        child: Text(
          text,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        ),
      );

  Widget _input({
    required TextEditingController controller,
    required String hint,
  }) =>
      TextField(
        controller: controller,
        decoration: _decoration(hint),
      );

  Widget _textarea({
    required TextEditingController controller,
    required String hint,
  }) =>
      TextField(
        controller: controller,
        maxLines: 3,
        decoration: _decoration(hint),
      );

  Widget _dropdown({
    required String hint,
    required List<String> items,
    String? value,
    required ValueChanged<String?> onChanged,
  }) =>
      DropdownButtonFormField<String>(
        value: value,
        hint: Text(hint),
        items: items
            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
            .toList(),
        onChanged: onChanged,
        decoration: _decoration(''),
      );

  InputDecoration _decoration(String hint) => InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
      );
}