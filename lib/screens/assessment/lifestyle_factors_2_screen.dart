import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../models/assessment_data.dart';
import '../../widgets/language_selector.dart';
import '../../widgets/question_card.dart';

class LifestyleFactors2Screen extends StatefulWidget {
  final AssessmentData assessmentData;

  const LifestyleFactors2Screen({super.key, required this.assessmentData});

  @override
  State<LifestyleFactors2Screen> createState() => _LifestyleFactors2ScreenState();
}

class _LifestyleFactors2ScreenState extends State<LifestyleFactors2Screen> {
  String _language = 'EN';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceContainerLowest,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.popUntil(context, (r) => r.settings.name == '/home' || r.isFirst),
        ),
        title: Text('Health Assessment', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700)),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: LanguageSelector(selected: _language, onChanged: (l) => setState(() => _language = l)),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('SECTION III', style: GoogleFonts.nunito(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.primary, letterSpacing: 1.5)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text('Lifestyle Factors', style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w700)),
                      const Spacer(),
                      Text('2 of 6', style: GoogleFonts.nunito(fontSize: 14, color: AppColors.onSurfaceVariant)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(value: 2.5 / 6, backgroundColor: AppColors.surfaceContainerHigh, valueColor: const AlwaysStoppedAnimation(AppColors.primary), minHeight: 6),
                  ),
                  const SizedBox(height: 24),

                  QuestionCard(
                    icon: Icons.local_bar_rounded,
                    title: 'I frequently consume alcoholic beverages.',
                    subtitle: 'Kanunay kong mokonsumo og mga ilimnong adunay alkohol.',
                    child: FrequencyScale(
                      value: widget.assessmentData.alcoholConsumption,
                      onChanged: (v) => setState(() => widget.assessmentData.alcoholConsumption = v),
                    ),
                  ),

                  QuestionCard(
                    icon: Icons.settings_rounded,
                    title: 'I often experience high levels of stress...',
                    subtitle: 'Kanunay kong makasinati og taas nga lebel sa stress...',
                    child: FrequencyScale(
                      value: widget.assessmentData.stressLevel,
                      onChanged: (v) => setState(() => widget.assessmentData.stressLevel = v),
                    ),
                  ),

                  QuestionCard(
                    icon: Icons.nightlight_round,
                    title: 'I usually get sufficient sleep...',
                    subtitle: 'Kasagaran makabaton ko og igo nga tulog matag gabii.',
                    child: FrequencyScale(
                      value: widget.assessmentData.sleepQuality,
                      onChanged: (v) => setState(() => widget.assessmentData.sleepQuality = v),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Filipino proverb card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '"Ang kalusugan ay kayamanan."',
                          style: GoogleFonts.poppins(
                            fontSize: 20, fontWeight: FontWeight.w700,
                            color: AppColors.primary, fontStyle: FontStyle.italic, height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '— Filipino Proverb',
                          style: GoogleFonts.nunito(fontSize: 14, color: AppColors.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
          _buildBottomButtons(context),
        ],
      ),
    );
  }

  Widget _buildBottomButtons(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        boxShadow: [BoxShadow(color: AppColors.onSurface.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, -4))],
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back, size: 18), label: const Text('BACK'),
              style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16), side: BorderSide(color: AppColors.outlineVariant.withValues(alpha: 0.5)), foregroundColor: AppColors.onSurfaceVariant),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 2,
            child: DecoratedBox(
              decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(9999)),
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/assessment/family'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent, padding: const EdgeInsets.symmetric(vertical: 16)),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text('NEXT', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.white)),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward, size: 18, color: Colors.white),
                ]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FrequencyScale extends StatelessWidget {
  final int value;
  final ValueChanged<int> onChanged;

  const FrequencyScale({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final labels = ['NEVER', 'RARELY', 'SOMETIMES', 'OFTEN', 'ALWAYS'];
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
                width: 48, height: 48,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.surfaceContainerHigh,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Container(
                    width: 16, height: 16,
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.white : AppColors.onSurfaceVariant.withValues(alpha: 0.3),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(labels[index], style: TextStyle(fontSize: 9, fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500, color: isSelected ? AppColors.primary : AppColors.onSurfaceVariant)),
            ],
          ),
        );
      }),
    );
  }
}
