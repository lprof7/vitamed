import 'package:get/get.dart';
import 'ar_translations.dart';
import 'en_translations.dart';
import 'fr_translations.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'ar': ArTranslations.translations,
    'en': EnTranslations.translations,
    'fr': FrTranslations.translations,
  };
}
