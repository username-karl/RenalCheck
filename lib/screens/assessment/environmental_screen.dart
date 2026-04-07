import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../models/assessment_data.dart';
import '../../widgets/language_selector.dart';
import '../../widgets/likert_scale.dart';
import '../../widgets/question_card.dart';

class EnvironmentalScreen extends StatefulWidget {
  final AssessmentData assessmentData;

  const EnvironmentalScreen({super.key, required this.assessmentData});

  @override
  State<EnvironmentalScreen> createState() => _EnvironmentalScreenState();
}

class _EnvironmentalScreenState extends State<EnvironmentalScreen> {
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
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                    child: Text('FINAL SECTION', style: GoogleFonts.nunito(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.primary, letterSpacing: 1)),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(child: Text('Lifestyle & Environment', style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700))),
                      Text('06', style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.primary)),
                      Text('/06', style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w400, color: AppColors.onSurfaceVariant)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(value: 1.0, backgroundColor: AppColors.surfaceContainerHigh, valueColor: const AlwaysStoppedAnimation(AppColors.primary), minHeight: 6),
                  ),
                  const SizedBox(height: 24),

                  QuestionCard(
                    icon: Icons.wb_sunny_outlined,
                    title: 'Exposed to extreme heat, chemicals, or dehydration risks.',
                    subtitle: 'Kanunay kong na-expose sa mga kahimtang sama sa grabeng kainit, kemikal, o risgo sa dehydration.',
                    child: LikertScale(
                      value: widget.assessmentData.environmentalExposure,
                      onChanged: (v) => setState(() => widget.assessmentData.environmentalExposure = v),
                    ),
                  ),
                  _frequencyLegend(),
                  const SizedBox(height: 12),

                  QuestionCard(
                    icon: Icons.local_drink_rounded,
                    title: 'Consume energy drinks, soft drinks, or high caffeine.',
                    subtitle: 'Kanunay kong mokonsumo og mga energy drinks, soft drinks, o mga ilimnong naay caffeine.',
                    child: LikertScale(
                      value: widget.assessmentData.energyDrinks,
                      onChanged: (v) => setState(() => widget.assessmentData.energyDrinks = v),
                    ),
                  ),

                  QuestionCard(
                    icon: Icons.medication_rounded,
                    title: 'Self-medicate or take drugs without professional advice.',
                    subtitle: 'Usahay magtambal ko sa akong kaugalingon o moinom og tambal nga walay reseta o tambag sa doktor.',
                    child: LikertScale(
                      value: widget.assessmentData.selfMedication,
                      onChanged: (v) => setState(() => widget.assessmentData.selfMedication = v),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Footer
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.auto_awesome, size: 16, color: AppColors.tertiary),
                      const SizedBox(width: 8),
                      Text(
                        'DESIGNED FOR FILIPINOS • MAAYONG PANGLAWAS',
                        style: GoogleFonts.nunito(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.onSurfaceVariant, letterSpacing: 0.8),
                      ),
                    ],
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
        children: ['NEVER', 'RARE', 'SOMETIMES', 'OFTEN', 'ALWAYS'].map((l) => SizedBox(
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
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(context, '/results', (r) => r.settings.name == '/home' || r.isFirst);
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent, padding: const EdgeInsets.symmetric(vertical: 16)),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text('SEE RESULTS', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.white)),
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
