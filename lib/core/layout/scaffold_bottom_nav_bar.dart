import 'package:flutter/material.dart';
import 'package:github_mobile/core/core.dart';
import 'package:go_router/go_router.dart';

class ScaffoldBottomNavBar extends StatefulWidget {
  const ScaffoldBottomNavBar({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  State<ScaffoldBottomNavBar> createState() => _ScaffoldBottomNavBarState();
}

class _ScaffoldBottomNavBarState extends State<ScaffoldBottomNavBar> {


  @override
  Widget build(BuildContext context) {
    final location = GoRouterState
        .of(context)
        .uri
        .toString();
    final hideFab = _shouldHideFab(location);


    return Scaffold(
      body: widget.navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: widget.navigationShell.currentIndex,
        indicatorColor: AppColors.blue,
        onDestinationSelected: (int index) {
          setState(() {
            widget.navigationShell.goBranch(index);
          });
        },
        destinations: const <Widget>[
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.inbox), label: 'Inbox'),
          NavigationDestination(icon: Icon(Icons.explore), label: 'Explore'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      floatingActionButton: hideFab ? null : FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.black,
        child: Icon(Icons.info_outline_rounded),
      ),
    );
  }

  bool _shouldHideFab(String location) {
    const noFabRoutes = [
      '/inbox'
    ];

    return noFabRoutes.any((route) => location.startsWith(route));
  }
}
