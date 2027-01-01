import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/data/indian_cities.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/city_picker_sheet.dart';
import '../../../core/widgets/shimmer_cards.dart';
import '../../../core/widgets/staggered_item.dart';
import 'widgets/filter_bottom_sheet.dart';
import 'widgets/flat_card.dart';
import 'widgets/flatmate_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController =
      TabController(length: 2, vsync: this);
  final TextEditingController _searchController = TextEditingController();
  bool _isLoading = true;
  Timer? _shimmerTimer;

  @override
  void initState() {
    super.initState();
    _shimmerTimer = Timer(const Duration(milliseconds: 650), () {
      if (mounted) setState(() => _isLoading = false);
    });
  }

  @override
  void dispose() {
    _shimmerTimer?.cancel();
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _openFilterSheet() {
    final current = ref.read(appStateProvider).filters;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => FilterBottomSheet(
        initialFilters: current,
        onApply: (updated) {
          ref.read(appStateProvider.notifier).updateFilters(updated);
        },
      ),
    );
  }

  void _openSavedAreasSheet() {
    final customCtrl = TextEditingController();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => Consumer(
        builder: (context, ref, _) {
          final state = ref.watch(appStateProvider);
          final city = state.filters.city == 'All'
              ? state.currentUser.city
              : state.filters.city;
          final areas = IndianCities.areasFor(city);

          return SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                14,
                20,
                22 + MediaQuery.viewInsetsOf(context).bottom,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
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
                      Expanded(
                        child: Text(
                          'Saved preferred areas',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () async {
                          final picked = await showCityPickerSheet(
                            context,
                            selectedCity: city,
                            includeAllOption: true,
                            title: 'Choose city',
                          );
                          if (picked != null) {
                            ref.read(appStateProvider.notifier).updateFilters(
                                  state.filters.copyWith(
                                    city: picked,
                                    selectedAreas: const {},
                                  ),
                                );
                          }
                        },
                        icon: const Icon(Icons.location_city_rounded, size: 16),
                        label: Text(city),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Pick neighborhoods in $city or add your own area.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: customCtrl,
                          decoration: const InputDecoration(
                            hintText: 'Add custom area (e.g. Gachibowli)...',
                            isDense: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.filled(
                        style: IconButton.styleFrom(
                          backgroundColor: AppColors.accent,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          final txt = customCtrl.text.trim();
                          if (txt.isEmpty) return;
                          if (!state.savedAreas.contains(txt)) {
                            ref
                                .read(appStateProvider.notifier)
                                .toggleSavedArea(txt);
                          }
                          customCtrl.clear();
                        },
                        icon: const Icon(Icons.add_rounded),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: {...areas, ...state.savedAreas}.map((area) {
                      final saved = state.savedAreas.contains(area);
                      return FilterChip(
                        label: Text(area),
                        selected: saved,
                        onSelected: (_) => ref
                            .read(appStateProvider.notifier)
                            .toggleSavedArea(area),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Done'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(appStateProvider);
    final listings = state.visibleListings;
    final flatmates = state.visibleFlatmates;
    final hiddenCount = state.hiddenDealBreakerCount;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Discover',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(fontSize: 28),
                              ),
                              const SizedBox(height: 2),
                              GestureDetector(
                                onTap: () async {
                                  final picked = await showCityPickerSheet(
                                    context,
                                    selectedCity: state.filters.city,
                                    includeAllOption: true,
                                    title: 'Choose city',
                                  );
                                  if (picked != null) {
                                    ref
                                        .read(appStateProvider.notifier)
                                        .updateFilters(
                                          state.filters.copyWith(
                                            city: picked,
                                            selectedAreas: const {},
                                          ),
                                        );
                                  }
                                },
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.location_on_outlined,
                                      size: 14,
                                      color: AppColors.accentLight,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${state.currentUser.role.label} • ${state.filters.city == 'All' ? 'All India' : state.filters.city}',
                                      style: const TextStyle(
                                        color: AppColors.textSecondary,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    const SizedBox(width: 2),
                                    const Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      size: 16,
                                      color: AppColors.textSecondary,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'Refresh preview',
                          onPressed: () {
                            setState(() => _isLoading = true);
                            _shimmerTimer?.cancel();
                            _shimmerTimer =
                                Timer(const Duration(milliseconds: 550), () {
                              if (mounted) setState(() => _isLoading = false);
                            });
                          },
                          style: IconButton.styleFrom(
                            backgroundColor: AppColors.surface,
                            side: const BorderSide(
                              color: AppColors.surfaceBorder,
                            ),
                          ),
                          icon: const Icon(Icons.refresh_rounded, size: 20),
                        ),
                        const SizedBox(width: 8),
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            IconButton(
                              onPressed: () => context.push('/notifications'),
                              style: IconButton.styleFrom(
                                backgroundColor: AppColors.surface,
                                side: const BorderSide(
                                  color: AppColors.surfaceBorder,
                                ),
                              ),
                              icon: const Icon(
                                Icons.notifications_outlined,
                                size: 20,
                              ),
                            ),
                            if (state.unreadNotificationCount > 0)
                              Positioned(
                                right: 8,
                                top: 8,
                                child: Container(
                                  width: 9,
                                  height: 9,
                                  decoration: const BoxDecoration(
                                    color: AppColors.accent,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            onChanged: (v) {
                              ref
                                  .read(appStateProvider.notifier)
                                  .updateFilters(
                                    state.filters.copyWith(query: v),
                                  );
                            },
                            decoration: InputDecoration(
                              hintText: 'Search city, area, or room type...',
                              prefixIcon: const Icon(
                                Icons.search_rounded,
                                color: AppColors.textMuted,
                              ),
                              suffixIcon: _searchController.text.isEmpty
                                  ? null
                                  : IconButton(
                                      icon: const Icon(
                                        Icons.close_rounded,
                                        size: 18,
                                      ),
                                      onPressed: () {
                                        _searchController.clear();
                                        ref
                                            .read(appStateProvider.notifier)
                                            .updateFilters(
                                              state.filters.copyWith(query: ''),
                                            );
                                      },
                                    ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        GestureDetector(
                          onTap: _openFilterSheet,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                width: 52,
                                height: 52,
                                decoration: BoxDecoration(
                                  color: state.filters.activeFilterCount > 0
                                      ? AppColors.accent
                                      : AppColors.surface,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: state.filters.activeFilterCount > 0
                                        ? AppColors.accent
                                        : AppColors.surfaceBorder,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.tune_rounded,
                                  color: Colors.white,
                                ),
                              ),
                              if (state.filters.activeFilterCount > 0)
                                Positioned(
                                  right: -4,
                                  top: -4,
                                  child: Container(
                                    padding: const EdgeInsets.all(5),
                                    decoration: const BoxDecoration(
                                      color: AppColors.success,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Text(
                                      '${state.filters.activeFilterCount}',
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.background,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 36,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          ActionChip(
                            avatar: const Icon(
                              Icons.bookmark_add_outlined,
                              size: 16,
                              color: AppColors.accentLight,
                            ),
                            label: const Text('Saved areas'),
                            onPressed: _openSavedAreasSheet,
                          ),
                          const SizedBox(width: 8),
                          ...state.savedAreas.map((area) {
                            final active =
                                state.filters.selectedAreas.contains(area);
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: FilterChip(
                                label: Text(area),
                                selected: active,
                                onSelected: (_) => ref
                                    .read(appStateProvider.notifier)
                                    .toggleFilterArea(area),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                    if (state.filters.hideDealBreakerMismatches &&
                        hiddenCount > 0) ...[
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.surfaceBorder),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.filter_alt_outlined,
                              size: 16,
                              color: AppColors.accentLight,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                '$hiddenCount deal-breaker mismatch${hiddenCount > 1 ? 'es' : ''} hidden',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                ref
                                    .read(appStateProvider.notifier)
                                    .updateFilters(
                                      state.filters.copyWith(
                                        hideDealBreakerMismatches: false,
                                      ),
                                    );
                              },
                              child: const Text(
                                'Show',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.accentLight,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 14),
                    Container(
                      height: 46,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.surfaceBorder),
                      ),
                      child: TabBar(
                        controller: _tabController,
                        indicatorSize: TabBarIndicatorSize.tab,
                        dividerColor: Colors.transparent,
                        indicator: BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        labelColor: Colors.white,
                        unselectedLabelColor: AppColors.textSecondary,
                        labelStyle: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                        tabs: [
                          Tab(text: 'Flats (${listings.length})'),
                          Tab(text: 'Flatmates (${flatmates.length})'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          body: _isLoading
              ? const ShimmerCardList()
              : TabBarView(
                  controller: _tabController,
                  children: [
                    listings.isEmpty
                        ? _EmptyResults(
                            icon: Icons.home_outlined,
                            message: 'No flats match your current filters.',
                            onReset: () {
                              _searchController.clear();
                              ref
                                  .read(appStateProvider.notifier)
                                  .resetFilters();
                            },
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                            itemCount: listings.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 16),
                            itemBuilder: (context, index) {
                              final listing = listings[index];
                              final owner = state.profileById(listing.ownerId);
                              final score = owner == null
                                  ? null
                                  : state.matchWith(owner).score;
                              return StaggeredItem(
                                index: index,
                                child: FlatCard(
                                  listing: listing,
                                  matchScore: score,
                                  isSaved: state.savedListingIds
                                      .contains(listing.id),
                                  onTap: () =>
                                      context.push('/listing/${listing.id}'),
                                  onToggleSave: () => ref
                                      .read(appStateProvider.notifier)
                                      .toggleWishlistListing(listing.id),
                                ),
                              );
                            },
                          ),
                    flatmates.isEmpty
                        ? _EmptyResults(
                            icon: Icons.people_outline_rounded,
                            message: 'No flatmates match your current filters.',
                            onReset: () {
                              _searchController.clear();
                              ref
                                  .read(appStateProvider.notifier)
                                  .resetFilters();
                            },
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                            itemCount: flatmates.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 16),
                            itemBuilder: (context, index) {
                              final mate = flatmates[index];
                              final match = state.matchWith(mate);
                              return StaggeredItem(
                                index: index,
                                child: FlatmateCard(
                                  profile: mate,
                                  matchResult: match,
                                  isSaved:
                                      state.savedProfileIds.contains(mate.id),
                                  onTap: () =>
                                      context.push('/flatmate/${mate.id}'),
                                  onToggleSave: () => ref
                                      .read(appStateProvider.notifier)
                                      .toggleWishlistProfile(mate.id),
                                ),
                              );
                            },
                          ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _EmptyResults extends StatelessWidget {
  const _EmptyResults({
    required this.icon,
    required this.message,
    required this.onReset,
  });

  final IconData icon;
  final String message;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 52, color: AppColors.textMuted),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: 170,
              child: OutlinedButton(
                onPressed: onReset,
                child: const Text('Reset Filters'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
