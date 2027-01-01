import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/data/indian_cities.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/city_picker_sheet.dart';
import '../domain/user_profile.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _ageCtrl;
  late final TextEditingController _professionCtrl;
  late final TextEditingController _bioCtrl;
  late final TextEditingController _budgetCtrl;

  late String _gender;
  late String _city;
  late HabitProfile _habits;
  late Set<String> _preferences;
  late Set<String> _dealBreakers;
  late Set<String> _preferredAreas;

  @override
  void initState() {
    super.initState();
    final user = ref.read(appStateProvider).currentUser;
    _nameCtrl = TextEditingController(text: user.name);
    _ageCtrl = TextEditingController(text: user.age.toString());
    _professionCtrl = TextEditingController(text: user.profession);
    _bioCtrl = TextEditingController(text: user.bio);
    _budgetCtrl = TextEditingController(text: user.budgetMax.toString());
    _gender = user.gender;
    _city = user.city;
    _habits = user.habits;
    _preferences = Set<String>.from(user.preferences);
    _dealBreakers = Set<String>.from(user.dealBreakers);
    _preferredAreas = Set<String>.from(user.preferredAreas);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _ageCtrl.dispose();
    _professionCtrl.dispose();
    _bioCtrl.dispose();
    _budgetCtrl.dispose();
    super.dispose();
  }

  void _save() {
    final user = ref.read(appStateProvider).currentUser;
    final updated = user.copyWith(
      name: _nameCtrl.text.trim().isEmpty ? user.name : _nameCtrl.text.trim(),
      age: int.tryParse(_ageCtrl.text.trim()) ?? user.age,
      gender: _gender,
      profession: _professionCtrl.text.trim(),
      bio: _bioCtrl.text.trim(),
      city: _city,
      budgetMax: int.tryParse(_budgetCtrl.text.trim()) ?? user.budgetMax,
      habits: _habits,
      preferences: _preferences.toList(),
      dealBreakers: _dealBreakers.toList(),
      preferredAreas: _preferredAreas.toList(),
    );
    ref.read(appStateProvider.notifier).updateProfile(updated);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profile saved! Match scores updated automatically.'),
      ),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final areas = IndianCities.areasFor(_city);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Edit Profile & Habits'),
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text(
              'Save',
              style: TextStyle(
                color: AppColors.accentLight,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 48),
        children: [
          Text('Basic info', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          TextField(
            controller: _nameCtrl,
            decoration: const InputDecoration(labelText: 'Full name'),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _ageCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Age'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _gender,
                  decoration: const InputDecoration(labelText: 'Gender'),
                  items: const ['Male', 'Female', 'Non-binary']
                      .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _gender = v);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _professionCtrl,
            decoration: const InputDecoration(labelText: 'Profession'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _bioCtrl,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'Short bio'),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () async {
                    final picked = await showCityPickerSheet(
                      context,
                      selectedCity: _city,
                      title: 'Select your city',
                    );
                    if (picked != null) {
                      setState(() => _city = picked);
                    }
                  },
                  child: InputDecorator(
                    decoration: const InputDecoration(labelText: 'City'),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            _city,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.arrow_drop_down_rounded,
                          color: AppColors.textSecondary,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _budgetCtrl,
                  keyboardType: TextInputType.number,
                  decoration:
                      const InputDecoration(labelText: 'Max budget (₹)'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const _GroupTitle('Preferred areas'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: areas.map((a) {
              return FilterChip(
                label: Text(a),
                selected: _preferredAreas.contains(a),
                onSelected: (sel) {
                  setState(() {
                    if (sel) {
                      _preferredAreas.add(a);
                    } else {
                      _preferredAreas.remove(a);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 22),
          Text('Your 8 habits', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          _HabitSelector(
            title: 'Sleep time',
            options: HabitOptions.sleepTimes,
            value: _habits.sleepTime,
            onChanged: (v) =>
                setState(() => _habits = _habits.copyWith(sleepTime: v)),
          ),
          _HabitSelector(
            title: 'Cleanliness',
            options: HabitOptions.cleanliness,
            value: _habits.cleanliness,
            onChanged: (v) =>
                setState(() => _habits = _habits.copyWith(cleanliness: v)),
          ),
          _HabitSelector(
            title: 'Food',
            options: HabitOptions.foods,
            value: _habits.food,
            onChanged: (v) =>
                setState(() => _habits = _habits.copyWith(food: v)),
          ),
          _HabitSelector(
            title: 'Smoking',
            options: HabitOptions.smoking,
            value: _habits.smoking,
            onChanged: (v) =>
                setState(() => _habits = _habits.copyWith(smoking: v)),
          ),
          _HabitSelector(
            title: 'Drinking',
            options: HabitOptions.drinking,
            value: _habits.drinking,
            onChanged: (v) =>
                setState(() => _habits = _habits.copyWith(drinking: v)),
          ),
          _HabitSelector(
            title: 'Pets',
            options: HabitOptions.pets,
            value: _habits.pets,
            onChanged: (v) =>
                setState(() => _habits = _habits.copyWith(pets: v)),
          ),
          _HabitSelector(
            title: 'Guests',
            options: HabitOptions.guests,
            value: _habits.guests,
            onChanged: (v) =>
                setState(() => _habits = _habits.copyWith(guests: v)),
          ),
          _HabitSelector(
            title: 'Work timing',
            options: HabitOptions.workTimings,
            value: _habits.workTiming,
            onChanged: (v) =>
                setState(() => _habits = _habits.copyWith(workTiming: v)),
          ),
          const SizedBox(height: 14),
          const _GroupTitle('Flatmate preferences'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: HabitOptions.preferenceChoices.map((p) {
              return FilterChip(
                label: Text(p),
                selected: _preferences.contains(p),
                onSelected: (sel) {
                  setState(() {
                    if (sel) {
                      _preferences.add(p);
                    } else {
                      _preferences.remove(p);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          const _GroupTitle('Deal-breakers (auto-hides mismatches)'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: HabitOptions.dealBreakerChoices.map((d) {
              final active = _dealBreakers.contains(d);
              return FilterChip(
                label: Text(d),
                selected: active,
                selectedColor: AppColors.dangerSoft,
                onSelected: (sel) {
                  setState(() {
                    if (sel) {
                      _dealBreakers.add(d);
                    } else {
                      _dealBreakers.remove(d);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 28),
          ElevatedButton(
            onPressed: _save,
            child: const Text('Save Profile'),
          ),
        ],
      ),
    );
  }
}

class _GroupTitle extends StatelessWidget {
  const _GroupTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }
}

class _HabitSelector extends StatelessWidget {
  const _HabitSelector({
    required this.title,
    required this.options,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final List<String> options;
  final String value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _GroupTitle(title),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: options.map((opt) {
              return ChoiceChip(
                label: Text(opt),
                selected: value == opt,
                onSelected: (_) => onChanged(opt),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
