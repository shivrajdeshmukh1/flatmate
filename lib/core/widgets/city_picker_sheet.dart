import 'package:flutter/material.dart';

import '../data/indian_cities.dart';
import '../theme/app_colors.dart';

/// Opens a smooth searchable modal bottom sheet listing cities across all Indian States & UTs.
Future<String?> showCityPickerSheet(
  BuildContext context, {
  required String selectedCity,
  bool includeAllOption = false,
  String title = 'Select city',
}) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _CityPickerSheet(
      selectedCity: selectedCity,
      includeAllOption: includeAllOption,
      title: title,
    ),
  );
}

class _CityPickerSheet extends StatefulWidget {
  const _CityPickerSheet({
    required this.selectedCity,
    required this.includeAllOption,
    required this.title,
  });

  final String selectedCity;
  final bool includeAllOption;
  final String title;

  @override
  State<_CityPickerSheet> createState() => _CityPickerSheetState();
}

class _CityPickerSheetState extends State<_CityPickerSheet> {
  final TextEditingController _searchCtrl = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = IndianCities.search(_query);
    final showQuick = _query.trim().isEmpty;

    return DraggableScrollableSheet(
      initialChildSize: 0.82,
      minChildSize: 0.5,
      maxChildSize: 0.94,
      expand: false,
      builder: (context, scrollController) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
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
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.title,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${IndianCities.all.length} cities across all Indian States & UTs',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  controller: _searchCtrl,
                  autofocus: false,
                  onChanged: (v) => setState(() => _query = v),
                  decoration: InputDecoration(
                    hintText: 'Search city or state (e.g. Jaipur, Kerala)...',
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: AppColors.textMuted,
                    ),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.close_rounded, size: 18),
                            onPressed: () {
                              _searchCtrl.clear();
                              setState(() => _query = '');
                            },
                          ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              if (showQuick) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: const Text(
                    'Popular cities',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 38,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      if (widget.includeAllOption)
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: const Text('All cities'),
                            selected: widget.selectedCity == 'All',
                            onSelected: (_) => Navigator.pop(context, 'All'),
                          ),
                        ),
                      ...IndianCities.popular.map(
                        (city) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(city.name),
                            selected: widget.selectedCity == city.name,
                            onSelected: (_) =>
                                Navigator.pop(context, city.name),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const Divider(),
              ],
              Expanded(
                child: results.isEmpty
                    ? Center(
                        child: Text(
                          'No city matching "$_query"',
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      )
                    : ListView.builder(
                        controller: scrollController,
                        itemCount: results.length +
                            (widget.includeAllOption && showQuick ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (widget.includeAllOption && showQuick) {
                            if (index == 0) {
                              final selected = widget.selectedCity == 'All';
                              return ListTile(
                                leading: const Icon(
                                  Icons.public_rounded,
                                  color: AppColors.accentLight,
                                ),
                                title: const Text(
                                  'All cities in India',
                                  style: TextStyle(fontWeight: FontWeight.w700),
                                ),
                                trailing: selected
                                    ? const Icon(
                                        Icons.check_circle_rounded,
                                        color: AppColors.accentLight,
                                      )
                                    : null,
                                onTap: () => Navigator.pop(context, 'All'),
                              );
                            }
                            index--;
                          }

                          final city = results[index];
                          final selected = widget.selectedCity == city.name;
                          return ListTile(
                            leading: Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: selected
                                    ? AppColors.accentSoft
                                    : AppColors.surfaceElevated,
                                borderRadius: BorderRadius.circular(11),
                              ),
                              child: Icon(
                                Icons.location_city_rounded,
                                size: 18,
                                color: selected
                                    ? AppColors.accentLight
                                    : AppColors.textSecondary,
                              ),
                            ),
                            title: Text(
                              city.name,
                              style: TextStyle(
                                fontWeight: selected
                                    ? FontWeight.w700
                                    : FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            subtitle: Text(
                              city.state,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textMuted,
                              ),
                            ),
                            trailing: selected
                                ? const Icon(
                                    Icons.check_circle_rounded,
                                    color: AppColors.accentLight,
                                  )
                                : null,
                            onTap: () => Navigator.pop(context, city.name),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
