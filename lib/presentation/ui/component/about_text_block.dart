import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';
import 'package:health_data_hub/presentation/ui/component/gradient_underline.dart';

class AboutTextBlock extends StatelessWidget {
  const AboutTextBlock({
    required this.title,
    required this.body,
    this.titleSuffix,
    this.underline = false,
    super.key,
  });

  final String title;
  final String body;
  final String? titleSuffix;
  final bool underline;

  @override
  Widget build(BuildContext context) {
    final TextStyle titleStyle = AppTypography.openSansSemiBold.copyWith(
      fontSize: 16,
      height: 1.1,
      color: AppColors.white,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            text: title,
            style: titleStyle,
            children: [
              if (titleSuffix != null)
                TextSpan(
                  text: titleSuffix,
                  style: AppTypography.openSansRegular.copyWith(
                    fontSize: 11,
                    height: 1.1,
                    color: AppColors.white,
                  ),
                ),
            ],
          ),
        ),
        if (underline) ...[const Gap(7), const GradientUnderline()],
        const Gap(11),
        Text(
          body,
          style: AppTypography.openSansRegular.copyWith(
            fontSize: 13,
            height: 1.6,
            color: AppColors.aboutBodyText,
          ),
        ),
      ],
    );
  }
}
