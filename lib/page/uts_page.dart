import 'package:flutter/material.dart';
import 'package:uts_ferdi/page/list.dart';

class UtsPage extends StatelessWidget {
  final Pertemuan pertemuan;

  const UtsPage({super.key, required this.pertemuan});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(pertemuan.title)),
      body: Column(
        children: [
          Text(
            pertemuan.subtitle,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
