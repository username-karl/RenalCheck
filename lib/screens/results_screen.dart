import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../models/assessment_data.dart';
import '../widgets/risk_gauge.dart';

class ResultsScreen extends StatelessWidget {
  final AssessmentData assessmentData;

  const ResultsScreen({super.key, required this.assessmentData});

  @override
  Widget build(BuildContext context) {
    final score = assessmentData.totalScore;
    final riskLevel = assessmentData.riskLevel;
    final isAssessed = score > 0;

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
              ),
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
              child: Column(
                children: [
                  Text('Your Results', style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w700, color: Colors.white)),
                  const SizedBox(height: 4),
                  Text(
                    isAssessed ? 'Based on your assessment responses' : 'Complete an assessment to see your results',
                    style: GoogleFonts.nunito(fontSize: 14, color: Colors.white.withValues(alpha: 0.85)),
                  ),
                ],
              ),
            ),

            // Gauge Card
            Transform.translate(
              offset: const Offset(0, -16),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [BoxShadow(color: AppColors.onSurface.withValues(alpha: 0.06), blurRadius: 20, offset: const Offset(0, 4))],
                ),
                child: Column(
                  children: [
                    RiskGauge(score: score, riskLevel: riskLevel, size: 240),
                    const SizedBox(height: 16),
                    if (isAssessed) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: _riskColor(riskLevel).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(riskLevel, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700, color: _riskColor(riskLevel), letterSpacing: 1)),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _riskDescription(riskLevel),
                        textAlign: TextAlign.center,
                        style: GoogleFonts.nunito(fontSize: 14, color: AppColors.onSurfaceVariant, height: 1.5),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            if (isAssessed) ...[
              // Domain Scores
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Risk by Domain', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 16),
                    _buildDomainCard('Lifestyle', Icons.restaurant_rounded, _lifestyleScore(), AppColors.primary),
                    _buildDomainCard('Family History', Icons.family_restroom_rounded, _familyScore(), AppColors.warning),
                    _buildDomainCard('Medical History', Icons.local_hospital_rounded, _medicalScore(), AppColors.tertiary),
                    _buildDomainCard('Environment', Icons.eco_rounded, _environmentScore(), AppColors.success),
                    _buildDomainCard('Awareness', Icons.psychology_rounded, _awarenessScore(), AppColors.secondary),
                  ],
                ),
              ),

              // Recommendations
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.lightbulb_rounded, color: Colors.amber.shade700, size: 24),
                          const SizedBox(width: 10),
                          Text('What you can do', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.primary)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildRecommendation('Drink at least 8 glasses of water daily'),
                      _buildRecommendation('Reduce salt and processed food intake'),
                      _buildRecommendation('Exercise for 30 minutes, 3-5 times a week'),
                      _buildRecommendation('Schedule regular medical check-ups'),
                      _buildRecommendation('Avoid self-medication and energy drinks'),
                    ],
                  ),
                ),
              ),

              // Action Buttons
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: DecoratedBox(
                    decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(9999)),
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.pushNamed(context, '/assessment/demographic'),
                      icon: const Icon(Icons.refresh_rounded, color: Colors.white),
                      label: Text('Retake Assessment', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.white)),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.share_rounded),
                    label: Text('Share Results', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                  ),
                ),
              ),
            ] else ...[
              Padding(
                padding: const EdgeInsets.all(40),
                child: Column(
                  children: [
                    Icon(Icons.assignment_late_rounded, size: 80, color: AppColors.onSurfaceVariant.withValues(alpha: 0.3)),
                    const SizedBox(height: 16),
                    Text('No Results Yet', style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.onSurfaceVariant)),
                    const SizedBox(height: 8),
                    Text('Complete the health assessment to see your kidney risk profile.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.nunito(fontSize: 15, color: AppColors.onSurfaceVariant)),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: DecoratedBox(
                        decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(9999)),
                        child: ElevatedButton(
                          onPressed: () => Navigator.pushNamed(context, '/assessment/demographic'),
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent),
                          child: Text('Start Assessment', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.white)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  double _lifestyleScore() => _avgOf([assessmentData.saltIntake, assessmentData.exercise, assessmentData.waterIntake, assessmentData.alcoholConsumption, assessmentData.stressLevel, assessmentData.sleepQuality]);
  double _familyScore() => _avgOf([assessmentData.kidneyDiseaseHistory, assessmentData.familyDiabetes, assessmentData.familyRiskPerception]);
  double _medicalScore() => _avgOf([assessmentData.medicalConditions, assessmentData.medicationFrequency, assessmentData.healthMaintenance]);
  double _environmentScore() => _avgOf([assessmentData.environmentalExposure, assessmentData.energyDrinks, assessmentData.selfMedication]);
  double _awarenessScore() => _avgOf([assessmentData.riskKnowledge, assessmentData.kidneyHealthImportance, assessmentData.lifestylePractices, assessmentData.lifestyleConfidence]);

  double _avgOf(List<int> values) {
    final nonZero = values.where((v) => v > 0).toList();
    if (nonZero.isEmpty) return 0;
    return nonZero.fold(0, (a, b) => a + b) / nonZero.length;
  }

  Color _riskColor(String level) {
    switch (level) {
      case 'LOW RISK': return AppColors.success;
      case 'MODERATE RISK': return AppColors.warning;
      case 'HIGH RISK': return AppColors.error;
      default: return AppColors.onSurfaceVariant;
    }
  }

  String _riskDescription(String level) {
    switch (level) {
      case 'LOW RISK': return 'Great news! Your kidney health risk is currently low. Continue maintaining healthy habits.';
      case 'MODERATE RISK': return 'You show some risk factors for kidney disease. Consider lifestyle modifications and consult a healthcare professional.';
      case 'HIGH RISK': return 'Your responses indicate elevated risk factors. We recommend consulting a healthcare professional soon.';
      default: return '';
    }
  }

  Widget _buildDomainCard(String title, IconData icon, double score, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: AppColors.onSurface.withValues(alpha: 0.03), blurRadius: 8)],
      ),
      child: Row(
        children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(14)),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: score / 5,
                    backgroundColor: AppColors.surfaceContainerHigh,
                    valueColor: AlwaysStoppedAnimation(color),
                    minHeight: 6,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text('${score.toStringAsFixed(1)}/5', style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700, color: color)),
        ],
      ),
    );
  }

  Widget _buildRecommendation(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            width: 8, height: 8,
            decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: GoogleFonts.nunito(fontSize: 14, color: AppColors.onSurface, height: 1.4))),
        ],
      ),
    );
  }
}
