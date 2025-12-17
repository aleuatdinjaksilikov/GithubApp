import 'package:flutter/material.dart';


import '../domain/models/home_myWork_list_item.dart';

class MyWorkSection extends StatelessWidget {
  const MyWorkSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              flex: 4,
              child: Text(
                'My Work',
                style: TextStyle(color: Colors.black,fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                alignment: Alignment.centerRight,
                child: Icon(Icons.more_horiz_rounded),
              ),
            ),
          ],
        ),
        SizedBox(height: 15,),
        ListView.separated(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: HomeMyWorkListItem.list.length,
          itemBuilder: (context, index) {
            return myWorkItem(HomeMyWorkListItem.list[index]);
          },
          separatorBuilder: (BuildContext context, int index) {
            return SizedBox(height: 10,);
          },
        )
      ],
    );
  }


  Widget myWorkItem(HomeMyWorkListItem item){
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: DecoratedBox(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
                color: item.color
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: item.icon,
            ),),
        ),
        SizedBox(width: 5,),
        Expanded(flex: 9,child: Text(item.title,style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),))
      ],
    );
  }
}
