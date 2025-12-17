import 'package:flutter/material.dart';

class HomeMyWorkListItem {
  final String title;
  final Color color;
  final Widget icon;

  HomeMyWorkListItem({required this.title, required this.color,required this.icon});
  
  static List<HomeMyWorkListItem> list = [
    HomeMyWorkListItem(title: 'Issues', color: Color(0xFF29DA23), icon: Icon(Icons.add_circle_outline_rounded)),
    HomeMyWorkListItem(title: 'Pull Requests', color: Color(0xFF2196F3), icon: Icon(Icons.add_circle_outline_rounded)),
    HomeMyWorkListItem(title: 'Discussions', color: Color(0xFF9F21F3), icon: Icon(Icons.add_circle_outline_rounded)),
    HomeMyWorkListItem(title: 'Projects', color: Color(0xFFCCCACA), icon: Icon(Icons.add_circle_outline_rounded)),
    HomeMyWorkListItem(title: 'Top Repositories', color: Color(0xFF515050), icon: Icon(Icons.add_circle_outline_rounded)),
    HomeMyWorkListItem(title: 'Organizations', color: Color(0xFFEACF36), icon: Icon(Icons.add_circle_outline_rounded)),
    HomeMyWorkListItem(title: 'Starred', color: Color(0xFFFFA500), icon: Icon(Icons.add_circle_outline_rounded)),
  ];
}