import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../models/assessment_data.dart';
import '../../widgets/language_selector.dart';
import '../../widgets/likert_scale.dart';
import '../../widgets/question_card.dart';

class AwarenessScreen extends StatefulWidget {
  final AssessmentData assessmentData;

  const AwarenessScreen({super.key, required this.assessmentData});

  @override
  State<AwarenessScreen> createState() => _AwarenessScreenState();
}

class _AwarenessScreenState extends State<AwarenessScreen> {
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
        actions: [Padding(padding: const EdgeInsets.only(right: 12), child: LanguageSelector(selected: _language, onChanged: (l) => setState(() => _language = l)))],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('SECTION 5 OF 6', style: GoogleFonts.nunito(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.primary, letterSpacing: 1.5)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text('Attitude & Awareness', style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700)),
                      const Spacer(),
                      Text('83%', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.primary)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(value: 5 / 6, backgroundColor: AppColors.surfaceContainerHigh, valueColor: const AlwaysStoppedAnimation(AppColors.primary), minHeight: 6),
                  ),
                  const SizedBox(height: 24),

                  QuestionCard(
                    questionNumber: 13,
                    title: 'I am knowledgeable about kidney disease risk factors.',
                    subtitle: 'Aduna koy igo nga kahibalo sa mga hinungdan nga makapameligro sa sakit sa kidney.',
                    child: LikertScale(
                      value: widget.assessmentData.riskKnowledge,
                      onChanged: (v) => setState(() => widget.assessmentData.riskKnowledge = v),
                      labels: const ['1', '2', '3', '4', '5'],
                    ),
                  ),
                  _agrLegend(),
                  const SizedBox(height: 12),

                  QuestionCard(
                    questionNumber: 14,
                    title: 'Maintaining kidney health is important to me.',
                    subtitle: 'Nagtuo ko nga ang pagmintinar sa kahimsog sa kidney importante alang kanako.',
                    child: LikertScale(
                      value: widget.assessmentData.kidneyHealthImportance,
                      onChanged: (v) => setState(() => widget.assessmentData.kidneyHealthImportance = v),
                    ),
                  ),

                  QuestionCard(
                    questionNumber: 15,
                    title: 'I am aware of lifestyle practices to prevent disease.',
                    subtitle: 'Aduna koy kaamgohan sa mga pamaagi sa pagkinabuhi aron malikayan ang sakit.',
                    child: LikertScale(
                      value: widget.assessmentData.lifestylePractices,
                      onChanged: (v) => setState(() => widget.assessmentData.lifestylePractices = v),
                    ),
                  ),

                  QuestionCard(
                    questionNumber: 16,
                    title: 'I am confident in my ability to make lifestyle changes.',
                    subtitle: 'Aduna koy pagsalig sa akong abilidad sa paghimo og mga kausaban sa akong pagkinabuhi.',
                    child: LikertScale(
                      value: widget.assessmentData.lifestyleConfidence,
                      onChanged: (v) => setState(() => widget.assessmentData.lifestyleConfidence = v),
                    ),
                  ),

                  const SizedBox(height: 16),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(16)),
                    child: Row(
                      children: [
                        Icon(Icons.lightbulb_rounded, size: 24, color: AppColors.primary),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Did you know?', style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.primary)),
                              const SizedBox(height: 2),
                              Text('Understanding risk factors is the first step in kidney disease prevention. Filipino diets often include high sodium which is a key factor.',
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

  Widget _agrLegend() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: ['Strongly\nDisagree', 'Disagree', 'Neutral', 'Agree', 'Strongly\nAgree'].map((l) => SizedBox(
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
                onPressed: () => Navigator.pushNamed(context, '/assessment/environmental'),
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
