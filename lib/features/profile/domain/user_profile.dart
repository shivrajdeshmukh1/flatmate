enum UserRole {
  needFlat('I need a flat', 'Find rooms & compatible flatmates'),
  haveFlat('I have a flat', 'List your flat & pick who moves in'),
  both('Both', 'Browse flats and list your own place');

  const UserRole(this.label, this.subtitle);
  final String label;
  final String subtitle;
}

class HabitProfile {
  const HabitProfile({
    required this.sleepTime,
    required this.cleanliness,
    required this.food,
    required this.smoking,
    required this.drinking,
    required this.pets,
    required this.guests,
    required this.workTiming,
  });

  final String sleepTime; // Early bird | Flexible | Night owl
  final String cleanliness; // Very tidy | Balanced | Relaxed
  final String food; // Veg | Eggetarian | Non-veg | Vegan
  final String smoking; // Never | Outside only | Regularly
  final String drinking; // Never | Occasionally | Socially
  final String pets; // Loves pets | Okay with pets | No pets
  final String guests; // Rarely | Weekends okay | Frequently
  final String workTiming; // 9-6 Office | Hybrid | Remote / WFH | Night shift

  HabitProfile copyWith({
    String? sleepTime,
    String? cleanliness,
    String? food,
    String? smoking,
    String? drinking,
    String? pets,
    String? guests,
    String? workTiming,
  }) {
    return HabitProfile(
      sleepTime: sleepTime ?? this.sleepTime,
      cleanliness: cleanliness ?? this.cleanliness,
      food: food ?? this.food,
      smoking: smoking ?? this.smoking,
      drinking: drinking ?? this.drinking,
      pets: pets ?? this.pets,
      guests: guests ?? this.guests,
      workTiming: workTiming ?? this.workTiming,
    );
  }

  Map<String, String> toDisplayMap() => {
        'Sleep': sleepTime,
        'Cleanliness': cleanliness,
        'Food': food,
        'Smoking': smoking,
        'Drinking': drinking,
        'Pets': pets,
        'Guests': guests,
        'Work': workTiming,
      };
}

class FlatmateProfile {
  const FlatmateProfile({
    required this.id,
    required this.name,
    required this.age,
    required this.gender,
    required this.profession,
    required this.bio,
    required this.city,
    required this.preferredAreas,
    required this.budgetMax,
    required this.moveInDate,
    required this.photos,
    required this.habits,
    required this.preferences,
    required this.dealBreakers,
    required this.role,
    this.isVerified = false,
  });

  final String id;
  final String name;
  final int age;
  final String gender;
  final String profession;
  final String bio;
  final String city;
  final List<String> preferredAreas;
  final int budgetMax;
  final DateTime moveInDate;
  final List<String> photos;
  final HabitProfile habits;
  final List<String> preferences;
  final List<String> dealBreakers;
  final UserRole role;
  final bool isVerified;

  FlatmateProfile copyWith({
    String? name,
    int? age,
    String? gender,
    String? profession,
    String? bio,
    String? city,
    List<String>? preferredAreas,
    int? budgetMax,
    DateTime? moveInDate,
    List<String>? photos,
    HabitProfile? habits,
    List<String>? preferences,
    List<String>? dealBreakers,
    UserRole? role,
    bool? isVerified,
  }) {
    return FlatmateProfile(
      id: id,
      name: name ?? this.name,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      profession: profession ?? this.profession,
      bio: bio ?? this.bio,
      city: city ?? this.city,
      preferredAreas: preferredAreas ?? this.preferredAreas,
      budgetMax: budgetMax ?? this.budgetMax,
      moveInDate: moveInDate ?? this.moveInDate,
      photos: photos ?? this.photos,
      habits: habits ?? this.habits,
      preferences: preferences ?? this.preferences,
      dealBreakers: dealBreakers ?? this.dealBreakers,
      role: role ?? this.role,
      isVerified: isVerified ?? this.isVerified,
    );
  }
}

abstract final class HabitOptions {
  static const sleepTimes = ['Early bird', 'Flexible', 'Night owl'];
  static const cleanliness = ['Very tidy', 'Balanced', 'Relaxed'];
  static const foods = ['Veg', 'Vegan', 'Eggetarian', 'Non-veg'];
  static const smoking = ['Never', 'Outside only', 'Regularly'];
  static const drinking = ['Never', 'Occasionally', 'Socially'];
  static const pets = ['Loves pets', 'Okay with pets', 'No pets'];
  static const guests = ['Rarely', 'Weekends okay', 'Frequently'];
  static const workTimings = ['9-6 Office', 'Hybrid', 'Remote / WFH', 'Night shift'];

  static const dealBreakerChoices = [
    'No smoking',
    'No drinking',
    'Strictly vegetarian',
    'No pets',
    'No overnight guests',
    'Tidy common areas',
  ];

  static const preferenceChoices = [
    'Respectful & quiet nights',
    'Shared groceries okay',
    'Split maid & cook',
    'Pet friendly home',
    'Open to weekend hangouts',
    'Private space first',
    'Non-smoker preferred',
    'Working professionals',
  ];
}
