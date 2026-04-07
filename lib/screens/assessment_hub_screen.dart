import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../models/assessment_data.dart';

class AssessmentHubScreen extends StatelessWidget {
  final AssessmentData assessmentData;

  const AssessmentHubScreen({super.key, required this.assessmentData});

  @override
  Widget build(BuildContext context) {
    final isAssessed = assessmentData.totalScore > 0;

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Row(
                children: [
                  const Icon(Icons.menu, color: AppColors.onSurface),
                  const SizedBox(width: 12),
                  Text('Assessment Hub', style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w700)),
                  const Spacer(),
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                    child: const Icon(Icons.person, color: AppColors.primary, size: 22),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // History Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [BoxShadow(color: AppColors.onSurface.withValues(alpha: 0.05), blurRadius: 20)],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('HISTORY', style: GoogleFonts.nunito(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.primary, letterSpacing: 1.5)),
                    const SizedBox(height: 8),
                    Text(
                      isAssessed ? 'Last Assessment Date:\nOctober 24, 2023' : 'No assessments yet',
                      style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700, height: 1.3),
                    ),
                    const SizedBox(height: 12),
                    if (isAssessed) ...[
                      Row(
                        children: [
                          Container(width: 10, height: 10, decoration: BoxDecoration(color: _riskColor(assessmentData.riskLevel), shape: BoxShape.circle)),
                          const SizedBox(width: 8),
                          Text(assessmentData.riskLevel, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: _riskColor(assessmentData.riskLevel))),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.info_outlined, size: 16, color: AppColors.primary),
                            const SizedBox(width: 6),
                            Text('Updated 3 months ago', style: GoogleFonts.nunito(fontSize: 13, color: AppColors.onSurfaceVariant)),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            // CTA
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: SizedBox(
                width: double.infinity, height: 60,
                child: DecoratedBox(
                  decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(9999),
                    boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 16, offset: const Offset(0, 6))]),
                  child: ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/assessment/demographic'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent),
                    child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text(isAssessed ? 'Retake Assessment' : 'Start Assessment', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward_rounded, color: Colors.white),
                    ]),
                  ),
                ),
              ),
            ),

            // Responses section
            if (isAssessed) ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 32, 20, 16),
                child: Text('Your Responses &\nResearch Citations', style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700, height: 1.3)),
              ),
              _buildResponseCard('DIETARY HABITS', 'Do you drink 8-10 glasses of water?', 'Rarely', Icons.warning_amber_rounded, AppColors.warning, 'SECTION III, Q3'),
              _buildResponseCard('LIFESTYLE', 'How often do you engage in physical activity?', '1-2 times a week', Icons.check_circle, AppColors.success, 'SECTION II, Q5'),
              _buildResponseCard('MEDICAL HISTORY', 'History of hypertension in the family?', 'Yes (Direct)', Icons.warning_rounded, AppColors.error, 'SECTION I, Q1'),
              _buildResponseCard('WORK ENVIRONMENT', 'Do you work in a high-stress, sedentary environment?', 'Daily Exposure', Icons.warning_rounded, AppColors.error, 'SECTION IV, Q2'),
            ],

            // Did you know card
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(20)),
                child: Row(
                  children: [
                    Icon(Icons.lightbulb_rounded, color: Colors.white.withValues(alpha: 0.9), size: 28),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Did you know?', style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
                          const SizedBox(height: 4),
                          Text('Early detection through this research-backed tool can reduce chronic kidney disease risk by up to 60%.',
                            style: GoogleFonts.nunito(fontSize: 13, color: Colors.white.withValues(alpha: 0.9), height: 1.4)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _riskColor(String level) {
    switch (level) {
      case 'LOW RISK': return AppColors.success;
      case 'MODERATE RISK': return AppColors.warning;
      case 'HIGH RISK': return AppColors.error;
      default: return AppColors.onSurfaceVariant;
    }
  }

  Widget _buildResponseCard(String category, String question, String answer, IconData statusIcon, Color statusColor, String citation) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: AppColors.onSurface.withValues(alpha: 0.03), blurRadius: 8)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(category, style: GoogleFonts.nunito(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.primary, letterSpacing: 1)),
            const SizedBox(height: 6),
            Text(question, style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600, height: 1.4)),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(statusIcon, size: 18, color: statusColor),
                const SizedBox(width: 6),
                Text(answer, style: GoogleFonts.nunito(fontSize: 14, fontWeight: FontWeight.w600, color: statusColor)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.article_outlined, size: 12, color: AppColors.primary),
                      const SizedBox(width: 4),
                      Text('[CITE: $citation]', style: GoogleFonts.nunito(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.primary)),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
