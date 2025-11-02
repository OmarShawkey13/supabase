import 'package:medical/core/utils/constants/translations.dart';
import 'package:medical/core/utils/cubit/home_cubit.dart';

TranslationModel appTranslation() =>
    homeCubit.translationModel ?? TranslationModel.fromJson({});