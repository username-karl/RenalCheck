class AssessmentData {
  // Section 1: Demographics
  int? age;
  String? gender;
  String? civilStatus;

  // Section 2: Lifestyle Factors (1-5 Likert)
  int saltIntake = 0;
  int exercise = 0;
  int waterIntake = 0;

  // Section 3: Lifestyle Factors 2 (frequency)
  int alcoholConsumption = 0;
  int stressLevel = 0;
  int sleepQuality = 0;

  // Section 4: Family Health History
  int kidneyDiseaseHistory = 0;
  int familyDiabetes = 0;
  int familyRiskPerception = 0;

  // Section 5: Medical History
  int medicalConditions = 0;
  int medicationFrequency = 0;
  int healthMaintenance = 0;

  // Section 6: Environmental & Awareness
  int environmentalExposure = 0;
  int energyDrinks = 0;
  int selfMedication = 0;
  int riskKnowledge = 0;
  int kidneyHealthImportance = 0;
  int lifestylePractices = 0;
  int lifestyleConfidence = 0;

  double get totalScore {
    final scores = [
      saltIntake, exercise, waterIntake,
      alcoholConsumption, stressLevel, sleepQuality,
      kidneyDiseaseHistory, familyDiabetes, familyRiskPerception,
      medicalConditions, medicationFrequency, healthMaintenance,
      environmentalExposure, energyDrinks, selfMedication,
      riskKnowledge, kidneyHealthImportance, lifestylePractices, lifestyleConfidence,
    ];
    if (scores.every((s) => s == 0)) return 0;
    final sum = scores.fold(0, (a, b) => a + b);
    return (sum / (scores.length * 5)) * 10;
  }

  String get riskLevel {
    final score = totalScore;
    if (score == 0) return 'NOT ASSESSED';
    if (score <= 3.3) return 'LOW RISK';
    if (score <= 6.6) return 'MODERATE RISK';
    return 'HIGH RISK';
  }

  int get completedSections {
    int count = 0;
    if (age != null && gender != null) count++;
    if (saltIntake > 0) count++;
    if (alcoholConsumption > 0) count++;
    if (kidneyDiseaseHistory > 0) count++;
    if (medicalConditions > 0) count++;
    if (environmentalExposure > 0 || riskKnowledge > 0) count++;
    return count;
  }
}
