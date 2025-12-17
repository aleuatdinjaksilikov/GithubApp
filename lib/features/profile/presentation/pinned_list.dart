import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';


class PinnedList extends StatelessWidget {
  const PinnedList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 130,
      width: 300,
      child: Card.outlined(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: CircleAvatar(
                      backgroundColor: Colors.amber,
                      radius: 15,
                      child: Icon(Icons.person,size: 15,),
                    ),
                  ),
                  SizedBox(width: 5,),
                  Expanded(
                    flex: 9,
                    child: Text('aleuatdinjaksilikov',style: TextStyle(fontSize: 14),),
                  ),
                ],
              ),
              SizedBox(height: 5),
              Text('Repository Name',textAlign: TextAlign.start,style: TextStyle(fontWeight: FontWeight.bold),),
              SizedBox(height: 5),
              Text('Repository Description',textAlign: TextAlign.start,),
              SizedBox(height: 5),
              Row(
                children: [
                  Icon(Icons.star,color: Colors.yellow,),
                  SizedBox(width: 3,),
                  Text('0'),
                  SizedBox(width: 3,),
                  Icon(Icons.circle,color: Colors.purple,),
                  SizedBox(width: 3,),
                  Text('Kotlin'),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

@Preview(name: 'PinnedList', group: 'PinnedList')
Widget buildPinnedList() => const PinnedList();
