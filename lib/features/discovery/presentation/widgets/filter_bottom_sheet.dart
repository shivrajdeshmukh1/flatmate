import 'package:flutter/material.dart';

import '../../../../core/data/indian_cities.dart';
import '../../../../core/state/app_state.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/city_picker_sheet.dart';
import '../../../listings/domain/flat_listing.dart';

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({
    super.key,
    required this.initialFilters,
    required this.onApply,
  });

  final SearchFilters initialFilters;
  final ValueChanged<SearchFilters> onApply;

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late SearchFilters _draft = widget.initialFilters;

  Future<void> _pickMoveInDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _draft.moveInBefore ?? now.add(const Duration(days: 30)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() => _draft = _draft.copyWith(moveInBefore: picked));
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceBorder,
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Text(
                    'Filters',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {
                      setState(() => _draft = const SearchFilters());
                    },
                    child: const Text(
                      'Reset',
                      style: TextStyle(color: AppColors.accentLight),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const _SectionLabel('City'),
              InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () async {
                  final picked = await showCityPickerSheet(
                    context,
                    selectedCity: _draft.city,
                    includeAllOption: true,
                    title: 'Filter by city',
                  );
                  if (picked != null) {
                    setState(
                      () => _draft = _draft.copyWith(
                        city: picked,
                        selectedAreas: const {},
                      ),
                    );
                  }
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceElevated,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.surfaceBorder),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.location_city_rounded,
                        color: AppColors.accentLight,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          _draft.city == 'All'
                              ? 'All cities in India'
                              : _draft.city,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const Text(
                        'Search all',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.accentLight,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: AppColors.textMuted,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: ['All', ...IndianCities.popular.take(5).map((c) => c.name)]
                    .map((city) {
                  final selected = _draft.city == city;
                  return ChoiceChip(
                    label: Text(city == 'All' ? 'All India' : city),
                    selected: selected,
                    onSelected: (_) => setState(
                      () => _draft = _draft.copyWith(
                        city: city,
                        selectedAreas: const {},
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const _SectionLabel('Max monthly budget', bottomPadding: 0),
                  Text(
                    _draft.maxBudget >= 50000
                        ? 'Any'
                        : AppFormatters.currency(_draft.maxBudget),
                    style: const TextStyle(
                      color: AppColors.accentLight,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              Slider(
                value: _draft.maxBudget.toDouble(),
                min: 10000,
                max: 50000,
                divisions: 16,
                activeColor: AppColors.accent,
                inactiveColor: AppColors.surfaceBorder,
                onChanged: (v) => setState(
                  () => _draft = _draft.copyWith(maxBudget: v.round()),
                ),
              ),
              const SizedBox(height: 12),
              const _SectionLabel('Room type'),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: ['Any', ...ListingOptions.roomTypes].map((rt) {
                  return ChoiceChip(
                    label: Text(rt),
                    selected: _draft.roomType == rt,
                    onSelected: (_) =>
                        setState(() => _draft = _draft.copyWith(roomType: rt)),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              const _SectionLabel('Gender preference'),
              Wrap(
                spacing: 8,
                children: ListingOptions.genders.map((g) {
                  return ChoiceChip(
                    label: Text(g),
                    selected: _draft.gender == g,
                    onSelected: (_) =>
                        setState(() => _draft = _draft.copyWith(gender: g)),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              const _SectionLabel('Move-in date (on or before)'),
              InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: _pickMoveInDate,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceElevated,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.surfaceBorder),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.calendar_month_rounded,
                        color: AppColors.accentLight,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          _draft.moveInBefore == null
                              ? 'Any date'
                              : AppFormatters.shortDate(_draft.moveInBefore!),
                          style: const TextStyle(color: AppColors.textPrimary),
                        ),
                      ),
                      if (_draft.moveInBefore != null)
                        GestureDetector(
                          onTap: () => setState(
                            () => _draft =
                                _draft.copyWith(clearMoveInDate: true),
                          ),
                          child: const Icon(
                            Icons.close_rounded,
                            size: 18,
                            color: AppColors.textMuted,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.surfaceElevated,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: SwitchListTile(
                  title: const Text(
                    'Hide deal-breaker mismatches',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: const Text(
                    'Automatically filter incompatible habits',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  activeThumbColor: AppColors.accentLight,
                  value: _draft.hideDealBreakerMismatches,
                  onChanged: (v) => setState(
                    () => _draft =
                        _draft.copyWith(hideDealBreakerMismatches: v),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              ElevatedButton(
                onPressed: () {
                  widget.onApply(_draft);
                  Navigator.pop(context);
                },
                child: const Text('Apply Filters'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text, {this.bottomPadding = 10});

  final String text;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: bottomPadding),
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
