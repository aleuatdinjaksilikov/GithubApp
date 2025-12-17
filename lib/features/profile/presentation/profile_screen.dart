import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:github_mobile/core/core.dart';
import 'package:github_mobile/features/profile/presentation/pinned_list.dart';
import 'package:github_mobile/features/profile/presentation/user_profile_section.dart';
import 'package:go_router/go_router.dart';



class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          CustomIconButton(
            icon: Icon(Icons.share_outlined),
            onPressed: () {},
            btnStyle: ButtonStyle(
              iconColor: WidgetStatePropertyAll(Colors.blue),
            ),
          ),
          CustomIconButton(
            icon: Icon(Icons.settings),
            onPressed: () {},
            btnStyle: ButtonStyle(
              iconColor: WidgetStatePropertyAll(Colors.blue),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            UserProfileSection(),
            SizedBox(height: 10,),
            SizedBox(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 10,
                  itemBuilder: (BuildContext context,int index){
                    return PinnedList();
                  }
              ),
            ),
            SizedBox(height: 15,),
            InkWell(
              onTap: (){
                context.go('${Routes.profile.path}/${Routes.repository.path}');
              },
              child: Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.0),
                          color: Colors.black12
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(Icons.book_outlined,color: Colors.white,),
                      ),),
                  ),
                  SizedBox(width: 5,),
                  Expanded(flex: 8,child: Text('Repositories',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),)),
                  Expanded(flex: 1,child: Text('0',style: TextStyle(fontSize: 18,),textAlign: TextAlign.end,))
                ],
              ),
            ),
            SizedBox(height: 15,),
            InkWell(
              onTap: (){},
              child: Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.0),
                          color: Colors.orange
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(Icons.factory_outlined,color: Colors.white),
                      ),),
                  ),
                  SizedBox(width: 5,),
                  Expanded(flex: 8,child: Text('Organizations',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),)),
                  Expanded(flex: 1,child: Text('0',style: TextStyle(fontSize: 18,),textAlign: TextAlign.end,))
                ],
              ),
            ),
            SizedBox(height: 15,),
            InkWell(
              onTap: (){},
              child: Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.0),
                          color: Colors.yellow
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(Icons.star_border_outlined,color: Colors.white),
                      ),),
                  ),
                  SizedBox(width: 5,),
                  Expanded(flex: 8,child: Text('Starred',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),)),
                  Expanded(flex: 1,child: Text('0',style: TextStyle(fontSize: 18,),textAlign: TextAlign.end,))
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

@Preview(
    brightness: Brightness.light,
    name: 'Profile Screen',
    group: 'Profile'
)
Widget profileScreen() => ProfileScreen();
