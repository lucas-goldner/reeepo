// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get searchRepositories => 'Search repositories';

  @override
  String get searchHint => 'Search repositories...';

  @override
  String get favorites => 'Favorites';

  @override
  String get noFavoritesYet => 'No favorites yet';

  @override
  String get repository => 'Repository';

  @override
  String get unknownOwner => 'Unknown Owner';

  @override
  String get failedToLoadDetails => 'Failed to load repository details';

  @override
  String get noDescriptionAvailable => 'No description available';

  @override
  String get about => 'About';

  @override
  String get repositoryStats => 'Repository Stats';

  @override
  String get details => 'Details';

  @override
  String get stars => 'Stars';

  @override
  String get forks => 'Forks';

  @override
  String get subscribers => 'Subscribers';

  @override
  String get language => 'Language';

  @override
  String get license => 'License';

  @override
  String get notSpecified => 'Not specified';
}
