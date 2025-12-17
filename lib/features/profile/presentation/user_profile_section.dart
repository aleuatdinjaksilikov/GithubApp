import 'package:flutter/material.dart';

class UserProfileSection extends StatelessWidget {
  const UserProfileSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              flex: 2,
              child: CircleAvatar(
                backgroundColor: Colors.amber,
                radius: 35,
                child: Icon(Icons.person),
              ),
            ),
            SizedBox(width: 5,),
            Expanded(
              flex: 8,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Aleuatdin Jaksilikov',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'aleuatdinjaksilikov',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 15,),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(flex: 1,child: Text('😊',style: TextStyle(fontSize: 20),)),
                Expanded(flex: 7,child: Text('Ищу работу',style: TextStyle(fontSize: 20),)),
                Expanded(flex: 1,child: Icon(Icons.edit)),
              ],
            ),
          ),
        ),
        SizedBox(height: 10,),
        Text('Android Developer | Kotlin',style: TextStyle(fontSize: 18),textAlign: TextAlign.start,),
        SizedBox(height: 5,),
        Row(
          children: [
            Icon(Icons.location_on_outlined),
            SizedBox(width: 5,),
            Expanded(child: Text('Tashkent, Uzbekistan',style: TextStyle(fontSize: 18),)),
          ],
        ),
        SizedBox(height: 5,),
        Row(
          children: [
            Icon(Icons.link_rounded),
            SizedBox(width: 5,),
            Expanded(child: Text('http://www.google.com',style: TextStyle(fontSize: 18),)),
          ],
        ),
      ],
    );
  }
}
