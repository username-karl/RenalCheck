import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class HealthLibraryScreen extends StatelessWidget {
  const HealthLibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceContainerLowest,
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
        title: Text('Health Library', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text('RESEARCH PAPER', style: GoogleFonts.nunito(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: 1)),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Kidney Disease Risk Assessment Tool for Young Filipino Adults',
                    style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white, height: 1.3),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'A comprehensive, research-backed assessment designed specifically for the Filipino 18-35 demographic.',
                    style: GoogleFonts.nunito(fontSize: 14, color: Colors.white.withValues(alpha: 0.9), height: 1.5),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(Icons.school_rounded, size: 16, color: Colors.white.withValues(alpha: 0.8)),
                      const SizedBox(width: 6),
                      Text('CIT-U Research Team • 2024', style: GoogleFonts.nunito(fontSize: 12, color: Colors.white.withValues(alpha: 0.7))),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            Text('Key Sections', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),

            _buildSectionCard(
              'I',
              'Demographic Profile',
              'Age, gender, civil status — foundational data for risk calibration.',
              Icons.person_rounded,
              '3 questions',
            ),
            _buildSectionCard(
              'II',
              'Lifestyle Factors',
              'Diet, exercise, hydration, alcohol, stress, and sleep patterns.',
              Icons.restaurant_rounded,
              '6 questions',
            ),
            _buildSectionCard(
              'III',
              'Family Health History',
              'Genetic predisposition to kidney disease, diabetes, and cardiovascular conditions.',
              Icons.family_restroom_rounded,
              '3 questions',
            ),
            _buildSectionCard(
              'IV',
              'Medical History',
              'Personal history of conditions, medication usage, and health maintenance.',
              Icons.local_hospital_rounded,
              '3 questions',
            ),
            _buildSectionCard(
              'V',
              'Awareness & Attitude',
              'Knowledge of risk factors and readiness for lifestyle changes.',
              Icons.psychology_rounded,
              '4 questions',
            ),
            _buildSectionCard(
              'VI',
              'Environmental Factors',
              'Occupational hazards, substance use, and environmental exposure.',
              Icons.eco_rounded,
              '3 questions',
            ),

            const SizedBox(height: 24),

            // Research team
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
                  Row(
                    children: [
                      Icon(Icons.groups_rounded, color: AppColors.primary, size: 24),
                      const SizedBox(width: 10),
                      Text('Research Team', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.primary)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text('This questionnaire was developed by the CIT-U College of Computer Studies as part of an undergraduate research project focused on kidney health awareness among young Filipino adults.',
                    style: GoogleFonts.nunito(fontSize: 14, color: AppColors.onSurfaceVariant, height: 1.5)),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.verified_rounded, size: 16, color: AppColors.primary),
                        const SizedBox(width: 6),
                        Text('IRB Approved • Ethical Research', style: GoogleFonts.nunito(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.primary)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard(String number, String title, String description, IconData icon, String questionCount) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: AppColors.onSurface.withValues(alpha: 0.03), blurRadius: 8)],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(number, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.primary)),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(description, style: GoogleFonts.nunito(fontSize: 13, color: AppColors.onSurfaceVariant, height: 1.4)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(questionCount, style: GoogleFonts.nunito(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.onSurfaceVariant)),
                ),
              ],
            ),
          ),
          Icon(icon, color: AppColors.primary.withValues(alpha: 0.3), size: 28),
        ],
      ),
    );
  }
}
