import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movielog/theme/app_colors.dart';
import 'package:movielog/theme/app_text_styles.dart';
import 'package:movielog/view_models/about_view_model.dart';
import 'package:provider/provider.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const routePath = '/my/about';

  @override
  Widget build(BuildContext context) {
    final versionLabel = context.watch<AboutViewModel>().versionLabel;

    return Scaffold(
      backgroundColor: AppColors.base,
      appBar: AppBar(
        title: const Text('앱 정보'),
        centerTitle: true,
        backgroundColor: AppColors.base,
        foregroundColor: AppColors.textPrimary,
        titleTextStyle: AppTextStyles.titleMediumBold.copyWith(
          color: AppColors.primary500,
          fontFamily: Theme.of(context).textTheme.titleLarge?.fontFamily,
          fontSize: 20,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 36),
          Center(
            child: Image.asset('assets/logos/movielog_logo.png', width: 84),
          ),
          const SizedBox(height: 32),
          Text(
            'MovieLog',
            textAlign: TextAlign.center,
            style: AppTextStyles.titleLargeBold.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '버전 $versionLabel',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMediumRegular.copyWith(
              color: AppColors.secondary500,
            ),
          ),
          const SizedBox(height: 36),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.secondary300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '영화 정보 · TMDB',
                  style: AppTextStyles.bodyLargeBold.copyWith(
                    color: AppColors.primary500,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 10),
                SvgPicture.asset(
                  'assets/logos/tmdb_logo.svg',
                  width: 120,
                  semanticsLabel: 'TMDB',
                ),
                const SizedBox(height: 16),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 200),
                  child: Text(
                    'This product uses the TMDB API but is not endorsed or certified by TMDB.',
                    style: AppTextStyles.bodyMediumRegular.copyWith(
                      color: AppColors.secondary500,
                      fontSize: 12,
                      height: 1.75,
                      letterSpacing: 0,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 34),
          Text(
            '오픈소스 라이선스',
            style: AppTextStyles.bodyLargeBold.copyWith(
              color: AppColors.textPrimary,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Manrope · Material Symbols',
            style: AppTextStyles.bodyMediumRegular.copyWith(
              color: AppColors.secondary500,
            ),
          ),
          const SizedBox(height: 34),
          Text(
            '영화 데이터·이미지 출처를 확인합니다.',
            style: AppTextStyles.bodyMediumRegular.copyWith(
              color: AppColors.secondary500,
            ),
          ),
        ],
      ),
    );
  }
}
