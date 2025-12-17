import 'package:flutter/material.dart';
import 'package:github_mobile/core/core.dart';

class FavoritesSection extends StatelessWidget {
  const FavoritesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Favorites',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 15),
        Text(
          'Add favorite repositories for quick access at any time,without having to search',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18),
        ),
        SizedBox(height: 10,),
        SizedBox(
          width: double.infinity,
          child: ElevatedGeneralBtn(
            onPressed: () {  },
            child: Text('ADD FAVOTITES'),
          ),
        )
      ],
    );
  }
}
