import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class QuizOptionTile extends StatelessWidget {
  const QuizOptionTile({
    required this.index,
    required this.label,
    required this.isSelected,
    required this.isCorrect,
    required this.showFeedback,
    required this.onTap,
    super.key,
  });

  final int index;
  final String label;
  final bool isSelected;
  final bool isCorrect;
  final bool showFeedback;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = _colorsForState();

    return Semantics(
      button: true,
      selected: isSelected,
      label: 'Answer ${String.fromCharCode(65 + index)}: $label',
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: colors.background,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: colors.border, width: 1.5),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0A202033),
              blurRadius: 14,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(17),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: colors.indicatorBackground,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: _buildIndicator(colors.foreground),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      label,
                      style: TextStyle(
                        color: colors.foreground,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIndicator(Color foreground) {
    if (showFeedback && isCorrect) {
      return Icon(Icons.check_rounded, size: 21, color: foreground);
    }
    if (showFeedback && isSelected) {
      return Icon(Icons.close_rounded, size: 21, color: foreground);
    }
    return Text(
      String.fromCharCode(65 + index),
      style: TextStyle(
        color: foreground,
        fontSize: 14,
        fontWeight: FontWeight.w800,
      ),
    );
  }

  _OptionColors _colorsForState() {
    if (showFeedback && isCorrect) {
      return const _OptionColors(
        background: AppColors.successSurface,
        border: AppColors.success,
        indicatorBackground: AppColors.success,
        foreground: Color(0xFF176246),
      );
    }
    if (showFeedback && isSelected) {
      return const _OptionColors(
        background: AppColors.errorSurface,
        border: AppColors.error,
        indicatorBackground: AppColors.error,
        foreground: Color(0xFF9C2836),
      );
    }
    if (isSelected) {
      return const _OptionColors(
        background: Color(0xFFF0EDFF),
        border: AppColors.primary,
        indicatorBackground: AppColors.primary,
        foreground: AppColors.primary,
      );
    }
    return const _OptionColors(
      background: Colors.white,
      border: AppColors.border,
      indicatorBackground: Color(0xFFF0EFF7),
      foreground: AppColors.ink,
    );
  }
}

class _OptionColors {
  const _OptionColors({
    required this.background,
    required this.border,
    required this.indicatorBackground,
    required this.foreground,
  });

  final Color background;
  final Color border;
  final Color indicatorBackground;
  final Color foreground;
}
