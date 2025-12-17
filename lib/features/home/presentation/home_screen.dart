import 'package:flutter/material.dart';
import 'package:github_mobile/core/core.dart';
import 'package:github_mobile/features/home/presentation/favorites_section.dart';
import 'package:github_mobile/features/home/presentation/my_work_section.dart';
import 'package:github_mobile/features/home/presentation/shortcuts_section.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          CustomIconButton(
            icon: Icon(Icons.search),
            onPressed: () {},
            btnStyle: ButtonStyle(
              iconColor: WidgetStatePropertyAll(Colors.blue),
            ),
          ),
          CustomIconButton(
            icon: Icon(Icons.add_circle_outline_rounded),
            onPressed: () {},
            btnStyle: ButtonStyle(
              iconColor: WidgetStatePropertyAll(Colors.blue),
            ),
          ),
          CustomIconButton(
            icon: Icon(Icons.more_vert_rounded),
            onPressed: () {},
            btnStyle: ButtonStyle(
              iconColor: WidgetStatePropertyAll(Colors.blue),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(
            right: 16,
            left: 16,
            top: 5,
            bottom: 5,
          ),
          child: Column(
              children: [
                MyWorkSection(),
                SizedBox(height: 20,),
                FavoritesSection(),
                SizedBox(height: 20,),
                ShortcutsSection(),
              ]
          ),
        ),
      ),
    );
  }
}