import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Header gradient
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
              decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text('Profile', style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
                      const Spacer(),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.settings_rounded, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.white.withValues(alpha: 0.2),
                        child: const Icon(Icons.person_rounded, size: 56, color: Colors.white),
                      ),
                      Container(
                        width: 32, height: 32,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8)],
                        ),
                        child: const Icon(Icons.camera_alt_rounded, size: 16, color: AppColors.primary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text('Guest User', style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
                  const SizedBox(height: 4),
                  Text('guest@renalcheck.ph', style: GoogleFonts.nunito(fontSize: 14, color: Colors.white.withValues(alpha: 0.8))),
                ],
              ),
            ),

            // Stats
            Transform.translate(
              offset: const Offset(0, -20),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: AppColors.onSurface.withValues(alpha: 0.06), blurRadius: 20)],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStatItem('Assessments', '0', Icons.assignment_rounded),
                    Container(width: 1, height: 40, color: AppColors.outlineVariant.withValues(alpha: 0.3)),
                    _buildStatItem('Risk Level', 'N/A', Icons.speed_rounded),
                    Container(width: 1, height: 40, color: AppColors.outlineVariant.withValues(alpha: 0.3)),
                    _buildStatItem('Streak', '0 days', Icons.local_fire_department_rounded),
                  ],
                ),
              ),
            ),

            // Menu items
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Account', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
                  const SizedBox(height: 12),
                  _buildMenuItem(Icons.person_outline_rounded, 'Personal Information', 'Name, age, contact'),
                  _buildMenuItem(Icons.translate_rounded, 'Language Preferences', 'English, Bisaya, Tagalog'),
                  _buildMenuItem(Icons.notifications_outlined, 'Notifications', 'Manage reminders'),

                  const SizedBox(height: 24),
                  Text('Health', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
                  const SizedBox(height: 12),
                  _buildMenuItem(Icons.history_rounded, 'Assessment History', 'View past assessments'),
                  _buildMenuItem(Icons.file_download_outlined, 'Export Report', 'Download PDF report'),
                  _buildMenuItem(Icons.science_rounded, 'Research Participation', 'Join kidney health studies'),

                  const SizedBox(height: 24),
                  Text('Support', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
                  const SizedBox(height: 12),
                  _buildMenuItem(Icons.help_outline_rounded, 'Help & FAQ', 'Common questions'),
                  _buildMenuItem(Icons.privacy_tip_outlined, 'Privacy Policy', 'How we use your data'),
                  _buildMenuItem(Icons.info_outline_rounded, 'About RenalCheck PH', 'Version 2.1'),

                  const SizedBox(height: 24),

                  // Log Out
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.pushReplacementNamed(context, '/'),
                      icon: const Icon(Icons.logout_rounded, color: AppColors.tertiary),
                      label: Text('Log Out', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: AppColors.tertiary)),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: AppColors.tertiary.withValues(alpha: 0.3)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary, size: 22),
        const SizedBox(height: 6),
        Text(value, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
        Text(label, style: GoogleFonts.nunito(fontSize: 11, color: AppColors.onSurfaceVariant)),
      ],
    );
  }

  Widget _buildMenuItem(IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Container(
          width: 42, height: 42,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.primary, size: 20),
        ),
        title: Text(title, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle, style: GoogleFonts.nunito(fontSize: 12, color: AppColors.onSurfaceVariant)),
        trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.onSurfaceVariant),
        onTap: () {},
      ),
    );
  }
}
