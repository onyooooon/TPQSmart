import 'package:flutter/material.dart';
import '../../../common/app_colors.dart';

class TableHeader extends StatelessWidget {
  const TableHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      child: const Row(
        children: [
          SizedBox(width: 40, child: Center(child: Text('ID', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)))),
          Expanded(flex: 3, child: Text('Nama', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
          SizedBox(width: 50, child: Center(child: Text('Hadir', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)))),
          SizedBox(width: 50, child: Center(child: Text('Izin', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)))),
          SizedBox(width: 50, child: Center(child: Text('Sakit', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)))),
          SizedBox(width: 50, child: Center(child: Text('Alfa', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)))),
        ],
      ),
    );
  }
}
