import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/state/app_state.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/animated_match_ring.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/area_map_preview.dart';
import '../../../core/widgets/heart_button.dart';
import '../../../core/widgets/safety_banner.dart';
import '../../safety/presentation/report_sheet.dart';

class FlatDetailScreen extends ConsumerStatefulWidget {
  const FlatDetailScreen({
    super.key,
    required this.listingId,
    this.heroPrefix = 'flat',
  });

  final String listingId;
  final String heroPrefix;

  @override
  ConsumerState<FlatDetailScreen> createState() => _FlatDetailScreenState();
}

class _FlatDetailScreenState extends ConsumerState<FlatDetailScreen> {
  final PageController _photoController = PageController();
  int _photoIndex = 0;

  @override
  void dispose() {
    _photoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(appStateProvider);
    final listing = state.listingById(widget.listingId);

    if (listing == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Listing not found.')),
      );
    }

    final owner = state.profileById(listing.ownerId);
    final isOwn = listing.ownerId == state.currentUser.id;
    final match =
        (owner != null && !isOwn) ? state.matchWith(owner) : null;
    final isSaved = state.savedListingIds.contains(listing.id);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 330,
            pinned: true,
            backgroundColor: AppColors.background,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.background.withValues(alpha: 0.65),
                ),
                icon: const Icon(Icons.arrow_back_rounded),
                onPressed: () => context.pop(),
              ),
            ),
            actions: [
              if (!isOwn) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: HeartButton(
                    isSaved: isSaved,
                    onTap: () => ref
                        .read(appStateProvider.notifier)
                        .toggleWishlistListing(listing.id),
                  ),
                ),
                const SizedBox(width: 6),
                Padding(
                  padding: const EdgeInsets.only(right: 10, top: 8, bottom: 8),
                  child: IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor:
                          AppColors.background.withValues(alpha: 0.65),
                    ),
                    icon: const Icon(Icons.more_horiz_rounded),
                    onPressed: () {
                      showReportSheet(
                        context,
                        ref,
                        targetName: listing.title,
                        targetUserId: listing.ownerId,
                      );
                    },
                  ),
                ),
              ],
            ],
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.parallax,
              background: Stack(
                fit: StackFit.expand,
                children: [
                  PageView.builder(
                    controller: _photoController,
                    itemCount: listing.photos.length,
                    onPageChanged: (i) => setState(() => _photoIndex = i),
                    itemBuilder: (context, index) {
                      final img = AppNetworkImage(url: listing.photos[index]);
                      if (index == 0) {
                        return Hero(
                          tag: '${widget.heroPrefix}_${listing.id}',
                          child: img,
                        );
                      }
                      return img;
                    },
                  ),
                  const IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0x550F1115),
                            Colors.transparent,
                            Color(0xCC0F1115),
                          ],
                          stops: [0.0, 0.5, 1.0],
                        ),
                      ),
                    ),
                  ),
                  if (listing.photos.length > 1)
                    Positioned(
                      bottom: 16,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(listing.photos.length, (i) {
                          final active = i == _photoIndex;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            height: 6,
                            width: active ? 22 : 6,
                            decoration: BoxDecoration(
                              color: active
                                  ? Colors.white
                                  : Colors.white.withValues(alpha: 0.45),
                              borderRadius: BorderRadius.circular(99),
                            ),
                          );
                        }),
                      ),
                    ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              listing.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(fontSize: 23),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on_rounded,
                                  size: 16,
                                  color: AppColors.accentLight,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${listing.area}, ${listing.city}',
                                  style: const TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      if (match != null)
                        AnimatedMatchRing(
                          score: match.score,
                          size: 58,
                          strokeWidth: 4.5,
                          label: 'match',
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const DepositWarningBanner(),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.surfaceBorder),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: _StatCell(
                                label: 'Monthly rent',
                                value: AppFormatters.currency(listing.rent),
                                highlight: true,
                              ),
                            ),
                            Container(
                              width: 1,
                              height: 36,
                              color: AppColors.surfaceBorder,
                            ),
                            Expanded(
                              child: _StatCell(
                                label: 'Security deposit',
                                value: AppFormatters.currency(listing.deposit),
                              ),
                            ),
                          ],
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 14),
                          child: Divider(),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: _StatCell(
                                label: 'Room type',
                                value: listing.roomType,
                              ),
                            ),
                            Expanded(
                              child: _StatCell(
                                label: 'Furnishing',
                                value: listing.furnishing,
                              ),
                            ),
                            Expanded(
                              child: _StatCell(
                                label: 'Available',
                                value: AppFormatters.dayMonth(
                                  listing.availableDate,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  Text(
                    'About this place',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    listing.description,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 14.5,
                          height: 1.5,
                        ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Preferred flatmate',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.surfaceBorder),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.people_outline_rounded,
                          color: AppColors.accentLight,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            '${listing.preferredFlatmate} • Gender: ${listing.preferredGender}',
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  Text(
                    'Amenities',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: listing.amenities
                        .map(
                          (a) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(12),
                              border:
                                  Border.all(color: AppColors.surfaceBorder),
                            ),
                            child: Text(
                              a,
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 22),
                  Text(
                    'Approximate location',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 10),
                  AreaMapPreview(
                    latitude: listing.approxLat,
                    longitude: listing.approxLng,
                    areaLabel: '${listing.area}, ${listing.city}',
                    height: 210,
                    interactive: true,
                  ),
                  if (owner != null && !isOwn) ...[
                    const SizedBox(height: 22),
                    Text(
                      'Listed by',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 10),
                    InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () => context.push('/flatmate/${owner.id}'),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.surfaceBorder),
                        ),
                        child: Row(
                          children: [
                            AppNetworkImage(
                              url: owner.photos.first,
                              width: 56,
                              height: 56,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        '${owner.name}, ${owner.age}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 15,
                                        ),
                                      ),
                                      if (owner.isVerified) ...[
                                        const SizedBox(width: 5),
                                        const Icon(
                                          Icons.verified_rounded,
                                          size: 16,
                                          color: AppColors.success,
                                        ),
                                      ],
                                    ],
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    owner.profession,
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 13,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    'Contact details hidden for safety',
                                    style: TextStyle(
                                      color: AppColors.textMuted,
                                      fontSize: 11.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.chevron_right_rounded,
                              color: AppColors.textMuted,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: isOwn
          ? null
          : SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                decoration: const BoxDecoration(
                  color: AppColors.surface,
                  border: Border(
                    top: BorderSide(color: AppColors.surfaceBorder),
                  ),
                ),
                child: Row(
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppFormatters.currency(listing.rent),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const Text(
                          'per month',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          final convoId = ref
                              .read(appStateProvider.notifier)
                              .openOrCreateConversation(
                                peerId: listing.ownerId,
                                listingId: listing.id,
                                introMessage:
                                    'Hi! I am interested in "${listing.title}" in ${listing.area}. Is it still available?',
                              );
                          context.push('/chat/$convoId');
                        },
                        icon: const Icon(Icons.chat_bubble_rounded, size: 18),
                        label: const Text('Request Chat'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

class _StatCell extends StatelessWidget {
  const _StatCell({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final String label;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11.5,
            color: AppColors.textMuted,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: highlight ? 19 : 13.5,
            fontWeight: FontWeight.w700,
            color: highlight ? AppColors.accentLight : AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
