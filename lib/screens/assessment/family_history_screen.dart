import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../models/assessment_data.dart';
import '../../widgets/language_selector.dart';
import '../../widgets/likert_scale.dart';
import '../../widgets/question_card.dart';

class FamilyHistoryScreen extends StatefulWidget {
  final AssessmentData assessmentData;

  const FamilyHistoryScreen({super.key, required this.assessmentData});

  @override
  State<FamilyHistoryScreen> createState() => _FamilyHistoryScreenState();
}

class _FamilyHistoryScreenState extends State<FamilyHistoryScreen> {
  String _language = 'EN';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceContainerLowest,
        leading: IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.popUntil(context, (r) => r.settings.name == '/home' || r.isFirst)),
        title: Text('Health Assessment', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700)),
        centerTitle: true,
        actions: [
          Padding(padding: const EdgeInsets.only(right: 12), child: LanguageSelector(selected: _language, onChanged: (l) => setState(() => _language = l))),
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
                  Text('STEP 3 OF 6', style: GoogleFonts.nunito(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.primary, letterSpacing: 1.5)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(child: Text('Family Health History', style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w700))),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('Progress', style: GoogleFonts.nunito(fontSize: 11, color: AppColors.onSurfaceVariant)),
                          Text('50%', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.primary)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(value: 3 / 6, backgroundColor: AppColors.surfaceContainerHigh, valueColor: const AlwaysStoppedAnimation(AppColors.primary), minHeight: 6),
                  ),
                  const SizedBox(height: 20),

                  // Info banner
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Understanding your family\'s health patterns helps us provide a more accurate risk profile. This section focuses on conditions that often have a genetic component.',
                      style: GoogleFonts.nunito(fontSize: 14, color: Colors.white, height: 1.6),
                    ),
                  ),
                  const SizedBox(height: 24),

                  QuestionCard(
                    questionNumber: 7,
                    title: 'History of kidney disease in family.',
                    subtitle: 'Adunay kaagi sa sakit sa bato sa among pamilya.',
                    child: LikertScale(
                      value: widget.assessmentData.kidneyDiseaseHistory,
                      onChanged: (v) => setState(() => widget.assessmentData.kidneyDiseaseHistory = v),
                      labels: const ['SD', 'D', 'N', 'A', 'SA'],
                    ),
                  ),
                  _scaleLegend(['STRONGLY\nDISAGREE', 'DISAGREE', 'NEUTRAL', 'AGREE', 'STRONGLY\nAGREE']),
                  const SizedBox(height: 16),

                  QuestionCard(
                    questionNumber: 8,
                    title: 'Family diagnosed with diabetes, hypertension, or heart disease.',
                    subtitle: 'Adunay mga miyembro sa among pamilya nga nadayagnos...',
                    child: LikertScale(
                      value: widget.assessmentData.familyDiabetes,
                      onChanged: (v) => setState(() => widget.assessmentData.familyDiabetes = v),
                    ),
                  ),

                  QuestionCard(
                    questionNumber: 9,
                    title: 'Believe I may be at risk based on family history.',
                    subtitle: 'Base sa historya sa among pamilya, nagtuo ko...',
                    child: LikertScale(
                      value: widget.assessmentData.familyRiskPerception,
                      onChanged: (v) => setState(() => widget.assessmentData.familyRiskPerception = v),
                      labels: const ['NL', 'LR', 'N', 'M', 'HR'],
                    ),
                  ),
                  _scaleLegend(['NOT\nLIKELY', 'LOW\nRISK', 'NEUTRAL', 'MODERATE', 'HIGH\nRISK']),

                  const SizedBox(height: 24),

                  Center(
                    child: Column(
                      children: [
                        Icon(Icons.wb_sunny_rounded, size: 28, color: Colors.amber.shade700),
                        const SizedBox(height: 8),
                        Text('KALINGA PROGRAM', style: GoogleFonts.nunito(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.primary, letterSpacing: 1.5)),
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

  Widget _scaleLegend(List<String> labels) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: labels.map((l) => SizedBox(
          width: 52,
          child: Text(l, textAlign: TextAlign.center, style: GoogleFonts.nunito(fontSize: 8, fontWeight: FontWeight.w600, color: AppColors.onSurfaceVariant, height: 1.3)),
        )).toList(),
      ),
    );
  }

  Widget _buildBottomButtons(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, boxShadow: [BoxShadow(color: AppColors.onSurface.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, -4))]),
      child: Row(
        children: [
          Expanded(child: OutlinedButton.icon(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back, size: 18), label: const Text('BACK'), style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16), side: BorderSide(color: AppColors.outlineVariant.withValues(alpha: 0.5)), foregroundColor: AppColors.onSurfaceVariant))),
          const SizedBox(width: 16),
          Expanded(
            flex: 2,
            child: DecoratedBox(
              decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(9999)),
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/assessment/medical'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent, padding: const EdgeInsets.symmetric(vertical: 16)),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('NEXT', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.white)), const SizedBox(width: 8), const Icon(Icons.arrow_forward, size: 18, color: Colors.white)]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
