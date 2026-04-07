import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../models/assessment_data.dart';
import '../../widgets/language_selector.dart';
import '../../widgets/likert_scale.dart';
import '../../widgets/question_card.dart';

class LifestyleFactorsScreen extends StatefulWidget {
  final AssessmentData assessmentData;

  const LifestyleFactorsScreen({super.key, required this.assessmentData});

  @override
  State<LifestyleFactorsScreen> createState() => _LifestyleFactorsScreenState();
}

class _LifestyleFactorsScreenState extends State<LifestyleFactorsScreen> {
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
        title: Text(
          'Health Assessment',
          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: LanguageSelector(
              selected: _language,
              onChanged: (l) => setState(() => _language = l),
            ),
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
                  Text(
                    'STEP 2 OF 6',
                    style: GoogleFonts.nunito(
                      fontSize: 12, fontWeight: FontWeight.w700,
                      color: AppColors.primary, letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text('Lifestyle Factors',
                        style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w700)),
                      const Spacer(),
                      Text('33%',
                        style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600,
                          color: AppColors.primary)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: 2 / 6,
                      backgroundColor: AppColors.surfaceContainerHigh,
                      valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                      minHeight: 6,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Info box
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Understanding your daily habits helps us tailor your health recommendations. Please be honest with your answers.',
                            style: GoogleFonts.nunito(fontSize: 14, color: AppColors.onSurfaceVariant, height: 1.5),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Icon(Icons.favorite_rounded, color: AppColors.primary, size: 32),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Questions
                  QuestionCard(
                    title: 'I frequently consume foods high in salt, sugar, or processed ingredients.',
                    subtitle: 'Kanunay ko nga mokaon og mga pagkaon nga taas og asin, asukal, o mga processed nga sagol.',
                    child: LikertScale(
                      value: widget.assessmentData.saltIntake,
                      onChanged: (v) => setState(() => widget.assessmentData.saltIntake = v),
                      labels: const ['1', '2', '3', '4', '5'],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('STRONGLY DISAGREE', style: GoogleFonts.nunito(fontSize: 9, fontWeight: FontWeight.w600, color: AppColors.onSurfaceVariant, letterSpacing: 0.5)),
                        Text('STRONGLY AGREE', style: GoogleFonts.nunito(fontSize: 9, fontWeight: FontWeight.w600, color: AppColors.onSurfaceVariant, letterSpacing: 0.5)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  QuestionCard(
                    title: 'I regularly engage in physical exercise.',
                    subtitle: 'Regular kong moapil sa pisikal nga ehersisyo.',
                    child: LikertScale(
                      value: widget.assessmentData.exercise,
                      onChanged: (v) => setState(() => widget.assessmentData.exercise = v),
                    ),
                  ),
                  const SizedBox(height: 12),

                  QuestionCard(
                    title: 'I drink 8-10 glasses of water everyday.',
                    subtitle: 'Moinom ko og 8-10 nga baso sa tubig taga adlaw.',
                    child: LikertScale(
                      value: widget.assessmentData.waterIntake,
                      onChanged: (v) => setState(() => widget.assessmentData.waterIntake = v),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Footer
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.wb_sunny_rounded, size: 18, color: Colors.amber.shade700),
                        const SizedBox(width: 8),
                        Text(
                          'PINOY HEALTH PROTOCOL V2.1',
                          style: GoogleFonts.nunito(
                            fontSize: 11, fontWeight: FontWeight.w600,
                            color: AppColors.onSurfaceVariant, letterSpacing: 1,
                          ),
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
              icon: const Icon(Icons.arrow_back, size: 18),
              label: const Text('BACK'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: AppColors.outlineVariant.withValues(alpha: 0.5)),
                foregroundColor: AppColors.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 2,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(9999),
              ),
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/assessment/lifestyle2'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent, shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('NEXT', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.white)),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, size: 18, color: Colors.white),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
