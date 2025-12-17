import 'package:flutter/material.dart';
import 'package:github_mobile/features/repositories/domain/repo_fake_list.dart';
import 'package:github_mobile/features/repositories/presentation/repository_list_item.dart';

import '../../../core/core.dart';

class RepositoriesScreen extends StatelessWidget {
  const RepositoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Repositories'),
        actions: [
          CustomIconButton(
            icon: Icon(Icons.search),
            onPressed: () {},
            btnStyle: ButtonStyle(
              iconColor: WidgetStatePropertyAll(Colors.blue),
            ),
          ),
        ],
      ),
      body: ListView.separated(
        itemCount: RepoFakeList.repositories.length,
        itemBuilder: (context, index) {
          return RepositoryListItem(repo: RepoFakeList.repositories[index]);
        },
        separatorBuilder: (BuildContext context, int index) {
          return SizedBox(height: 6,);
        },
      )
    );
  }
}
