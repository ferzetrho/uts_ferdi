import 'package:flutter/material.dart';
import 'package:uts_ferdi/main.dart';
//import 'package:uts_ferdi/page/pertemuan_page.dart';
import 'package:uts_ferdi/page/profile.dart';
import 'package:uts_ferdi/page/uts_page.dart';

class ListPage extends StatefulWidget {
  ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  List<Widget> _page = [ProfilePage(), ListPage()];

  List<Pertemuan> pertemuan = [
    Pertemuan(title: 'Pertemuan 1', subtitle: 'pengenalan mobile legends'),
    Pertemuan(title: 'Pertemuan 2', subtitle: 'pelajari hero mobile legends'),
    Pertemuan(title: 'Pertemuan 3', subtitle: 'pelajari item dan emblem'),
    Pertemuan(title: 'Pertemuan 4', subtitle: 'mengetahui role dan tugasnya'),
    Pertemuan(
      title: 'Pertemuan 5',
      subtitle: 'tutorial laning phase dan team fight',
    ),
    Pertemuan(
      title: 'Pertemuan 6',
      subtitle: 'memahami draft pick dan strategi',
    ),
    Pertemuan(
      title: 'Pertemuan 7',
      subtitle: 'wajib tahu tentang meta game dan wajib immortal',
    ),
  ];
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("UTS Mobile Programming"),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        itemCount: pertemuan.length,
        itemBuilder: (context, index) {
          final pertemuanItem = pertemuan[index];

          return Card(
            child: ListTile(
              leading: Icon(Icons.list),
              title: Text(pertemuanItem.title),
              subtitle: Text(pertemuanItem.subtitle),
              trailing: Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => UtsPage(pertemuan: pertemuanItem),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class Pertemuan {
  final String title;
  final String subtitle;

  Pertemuan({required this.title, required this.subtitle});
}
