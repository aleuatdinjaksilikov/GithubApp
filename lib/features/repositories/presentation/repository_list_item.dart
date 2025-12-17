import 'package:flutter/material.dart';
import 'package:github_mobile/features/repositories/domain/repository_entity.dart';

class RepositoryListItem extends StatelessWidget {

  final RepositoryEntity repo;

  const RepositoryListItem({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Card.outlined(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Row(
                children: [
                  if(repo.privateRepo) Icon(Icons.lock_outline_rounded),
                  SizedBox(width: 5,),
                  Text(repo.repositoryName,style: TextStyle(fontSize: 20,fontWeight: .bold),),
                ],
              ),
              SizedBox(height: 5,),
              Row(
                children: [
                  Icon(Icons.star_rounded,color: Colors.amber,),
                  SizedBox(width: 3,),
                  Text(repo.starsAmount.toString()),
                  SizedBox(width: 5,),
                  Icon(Icons.circle_rounded,color: Colors.purple,),
                  SizedBox(width: 4,),
                  Wrap(
                    spacing: 8.0,
                    runSpacing: 4.0,
                    children: repo.languages.map((e) => Text(e)).toList(),
                  )
                ],
              )
            ]
          ),
        ),
      ),
    ) ;
  }
}
