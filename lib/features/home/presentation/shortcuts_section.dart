import 'package:flutter/material.dart';
import 'package:github_mobile/core/core.dart';

class ShortcutsSection extends StatelessWidget {
  const ShortcutsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Shortcuts',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        Center(
          child: Text(
            'The things you need, one tap away',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Fast access your list of Issues, Pull Requests or Discussions',
          style: TextStyle(fontSize: 18),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 10,),
        SizedBox(
          width: double.infinity,
          child: ElevatedGeneralBtn(
              onPressed: (){},
              child: Text('GET STARTED')),
        )
      ],
    );
  }
}
