import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../models/assessment_data.dart';
import '../../widgets/language_selector.dart';
import '../../widgets/likert_scale.dart';
import '../../widgets/question_card.dart';

class MedicalHistoryScreen extends StatefulWidget {
  final AssessmentData assessmentData;

  const MedicalHistoryScreen({super.key, required this.assessmentData});

  @override
  State<MedicalHistoryScreen> createState() => _MedicalHistoryScreenState();
}

class _MedicalHistoryScreenState extends State<MedicalHistoryScreen> {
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
        actions: [Padding(padding: const EdgeInsets.only(right: 12), child: LanguageSelector(selected: _language, onChanged: (l) => setState(() => _language = l), languages: const ['EN', 'TL']))],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('STEP 4 OF 6', style: GoogleFonts.nunito(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.primary, letterSpacing: 1.5)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text('Medical History', style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w700)),
                      const Spacer(),
                      Text('65%', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.primary)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(value: 4 / 6, backgroundColor: AppColors.surfaceContainerHigh, valueColor: const AlwaysStoppedAnimation(AppColors.primary), minHeight: 6),
                  ),
                  const SizedBox(height: 24),

                  QuestionCard(
                    questionNumber: 10,
                    title: 'Medical Conditions',
                    subtitle: 'Experienced conditions like hypertension, diabetes, UTI, or kidney stones.\nNakasulay na ko og mga medikal nga kondisyon...',
                    child: LikertScale(
                      value: widget.assessmentData.medicalConditions,
                      onChanged: (v) => setState(() => widget.assessmentData.medicalConditions = v),
                      labels: const ['1', '2', '3', '4', '5'],
                    ),
                  ),
                  _frequencyLegend(),
                  const SizedBox(height: 12),

                  QuestionCard(
                    questionNumber: 11,
                    title: 'Medication Frequency',
                    subtitle: 'Frequently take medications like pain relievers or antibiotics.\nKanunay kong moinom og mga tambal...',
                    child: LikertScale(
                      value: widget.assessmentData.medicationFrequency,
                      onChanged: (v) => setState(() => widget.assessmentData.medicationFrequency = v),
                      labels: const ['1', '2', '3', '4', '5'],
                    ),
                  ),
                  _frequencyLegend(),
                  const SizedBox(height: 12),

                  QuestionCard(
                    questionNumber: 12,
                    title: 'Health Maintenance',
                    subtitle: 'Regular routine medical check-ups.\nRegular kong moagi og mga routine medical check-ups.',
                    child: LikertScale(
                      value: widget.assessmentData.healthMaintenance,
                      onChanged: (v) => setState(() => widget.assessmentData.healthMaintenance = v),
                      labels: const ['1', '2', '3', '4', '5'],
                    ),
                  ),
                  _frequencyLegend(),

                  const SizedBox(height: 24),

                  // Info card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(16)),
                    child: Row(
                      children: [
                        Container(
                          width: 40, height: 40,
                          decoration: BoxDecoration(color: AppColors.tertiary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                          child: const Icon(Icons.medical_services_rounded, color: AppColors.tertiary, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Ating Alalahanin', style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.primary)),
                              const SizedBox(height: 2),
                              Text('Your medical history helps us understand patterns that could affect your current wellbeing. This information is confidential and treated with high priority.',
                                style: GoogleFonts.nunito(fontSize: 12, color: AppColors.onSurfaceVariant, height: 1.4)),
                            ],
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

  Widget _frequencyLegend() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: ['NEVER', 'RARELY', 'SOMETIMES', 'OFTEN', 'ALWAYS'].map((l) => SizedBox(
          width: 52,
          child: Text(l, textAlign: TextAlign.center, style: GoogleFonts.nunito(fontSize: 8, fontWeight: FontWeight.w600, color: AppColors.onSurfaceVariant)),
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
                onPressed: () => Navigator.pushNamed(context, '/assessment/awareness'),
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
