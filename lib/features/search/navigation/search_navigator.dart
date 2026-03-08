import 'package:flutter/material.dart';

import 'package:reeepo/features/repo_detail/model/repo_detail.dart';
import 'package:reeepo/features/repo_detail/view/repo_detail_screen.dart';
import 'package:reeepo/features/search/view/search_screen.dart';

class SearchNavigator extends StatelessWidget {
  const SearchNavigator({required this.scrollController, super.key});

  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return Navigator(
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case RepoDetailScreen.routeName:
            final repoDetail = settings.arguments as RepoDetail?;
            return MaterialPageRoute(
              builder: (context) =>
                  RepoDetailScreen(repoDetail: repoDetail ?? _mockRepoDetail()),
            );
          default:
            return MaterialPageRoute(
              builder: (context) =>
                  SearchScreen(scrollController: scrollController),
            );
        }
      },
    );
  }

  static RepoDetail _mockRepoDetail() {
    return RepoDetail(
      id: RepoDetailId('1'),
      fullName: 'flutter/flutter',
      ownerAvatarUrl: 'https://avatars.githubusercontent.com/u/14101776?v=4',
      subscribersCount: 2500,
      repositoryUrl: 'https://github.com/flutter/flutter',
      ownerName: 'Flutter Team',
      licenseName: 'BSD 3-Clause',
      licenseUrl: 'https://github.com/flutter/flutter/blob/master/LICENSE',
      description:
          'Flutter is an open-source framework by Google for building '
          'beautiful, natively compiled, multi-platform applications from '
          'a single codebase.',
      starsCount: 165000,
      forksCount: 27000,
      language: 'Dart',
    );
  }
}
