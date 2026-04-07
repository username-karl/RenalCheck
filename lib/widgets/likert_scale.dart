import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class LikertScale extends StatelessWidget {
  final int value;
  final ValueChanged<int> onChanged;
  final List<String> labels;
  final int count;

  const LikertScale({
    super.key,
    required this.value,
    required this.onChanged,
    this.labels = const ['1', '2', '3', '4', '5'],
    this.count = 5,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(count, (index) {
        final i = index + 1;
        final isSelected = value == i;
        return GestureDetector(
          onTap: () => onChanged(i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : AppColors.surfaceContainerHigh,
              shape: BoxShape.circle,
              border: isSelected
                  ? null
                  : Border.all(
                      color: AppColors.outlineVariant.withValues(alpha: 0.3),
                      width: 1,
                    ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : null,
            ),
            child: Center(
              child: Text(
                labels.length > index ? labels[index] : '$i',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: isSelected ? Colors.white : AppColors.onSurfaceVariant,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}

class FrequencyScale extends StatelessWidget {
  final int value;
  final ValueChanged<int> onChanged;
  final List<String> labels;

  const FrequencyScale({
    super.key,
    required this.value,
    required this.onChanged,
    this.labels = const ['NEVER', 'RARELY', 'SOMETIMES', 'OFTEN', 'ALWAYS'],
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(5, (index) {
        final i = index + 1;
        final isSelected = value == i;
        return GestureDetector(
          onTap: () => onChanged(i),
          child: Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.surfaceContainerHigh,
                  shape: BoxShape.circle,
                  border: !isSelected
                      ? Border.all(
                          color: AppColors.outlineVariant.withValues(alpha: 0.2),
                          width: 1,
                        )
                      : null,
                ),
                child: Center(
                  child: isSelected
                      ? const Icon(Icons.circle, size: 14, color: Colors.white)
                      : Icon(Icons.circle_outlined, size: 14,
                          color: AppColors.onSurfaceVariant.withValues(alpha: 0.4)),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                labels[index],
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? AppColors.primary : AppColors.onSurfaceVariant,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
