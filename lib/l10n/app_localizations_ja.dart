// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get searchRepositories => 'リポジトリを検索';

  @override
  String get searchHint => 'リポジトリを検索...';

  @override
  String get favorites => 'お気に入り';

  @override
  String get noFavoritesYet => 'お気に入りがまだありません';

  @override
  String get repository => 'リポジトリ';

  @override
  String get unknownOwner => '不明な所有者';

  @override
  String get failedToLoadDetails => 'リポジトリの詳細の読み込みに失敗しました';

  @override
  String get noDescriptionAvailable => '説明はありません';

  @override
  String get about => 'について';

  @override
  String get repositoryStats => 'リポジトリの統計';

  @override
  String get details => '詳細';

  @override
  String get stars => 'スター';

  @override
  String get forks => 'フォーク';

  @override
  String get subscribers => '購読者';

  @override
  String get language => '言語';

  @override
  String get license => 'ライセンス';

  @override
  String get notSpecified => '指定なし';
}
