import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/state/app_state.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/staggered_item.dart';
import '../../discovery/presentation/widgets/flat_card.dart';
import '../../discovery/presentation/widgets/flatmate_card.dart';

class WishlistScreen extends ConsumerWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appStateProvider);
    final savedListings = state.listings
        .where((l) =>
            state.savedListingIds.contains(l.id) &&
            !state.blockedUserIds.contains(l.ownerId))
        .toList();
    final savedProfiles = state.flatmates
        .where((p) =>
            state.savedProfileIds.contains(p.id) &&
            !state.blockedUserIds.contains(p.id))
        .toList();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text('Wishlist'),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(54),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
              child: Container(
                height: 44,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.surfaceBorder),
                ),
                child: TabBar(
                  indicatorSize: TabBarIndicatorSize.tab,
                  dividerColor: Colors.transparent,
                  indicator: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  labelColor: Colors.white,
                  unselectedLabelColor: AppColors.textSecondary,
                  labelStyle: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                  ),
                  tabs: [
                    Tab(text: 'Flats (${savedListings.length})'),
                    Tab(text: 'People (${savedProfiles.length})'),
                  ],
                ),
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            savedListings.isEmpty
                ? _EmptyWishlist(
                    title: 'No saved flats yet',
                    subtitle: 'Tap the heart on any room to shortlist it here.',
                    onBrowse: () => context.go('/home'),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
                    itemCount: savedListings.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final listing = savedListings[index];
                      final owner = state.profileById(listing.ownerId);
                      final score =
                          owner == null ? null : state.matchWith(owner).score;
                      return StaggeredItem(
                        index: index,
                        child: FlatCard(
                          listing: listing,
                          matchScore: score,
                          heroPrefix: 'wish_flat',
                          isSaved: true,
                          onTap: () => context.push(
                            '/listing/${listing.id}?hero=wish_flat',
                          ),
                          onToggleSave: () => ref
                              .read(appStateProvider.notifier)
                              .toggleWishlistListing(listing.id),
                        ),
                      );
                    },
                  ),
            savedProfiles.isEmpty
                ? _EmptyWishlist(
                    title: 'No saved flatmates yet',
                    subtitle:
                        'Shortlist compatible people to compare and chat later.',
                    onBrowse: () => context.go('/home'),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
                    itemCount: savedProfiles.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final mate = savedProfiles[index];
                      return StaggeredItem(
                        index: index,
                        child: FlatmateCard(
                          profile: mate,
                          matchResult: state.matchWith(mate),
                          heroPrefix: 'wish_mate',
                          isSaved: true,
                          onTap: () => context.push(
                            '/flatmate/${mate.id}?hero=wish_mate',
                          ),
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
    );
  }
}

class _EmptyWishlist extends StatelessWidget {
  const _EmptyWishlist({
    required this.title,
    required this.subtitle,
    required this.onBrowse,
  });

  final String title;
  final String subtitle;
  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.accentSoft,
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Icon(
                Icons.favorite_outline_rounded,
                size: 34,
                color: AppColors.accentLight,
              ),
            ),
            const SizedBox(height: 16),
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 180,
              child: ElevatedButton(
                onPressed: onBrowse,
                child: const Text('Explore Discover'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
