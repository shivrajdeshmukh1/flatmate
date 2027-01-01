import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/chat/domain/chat_models.dart';
import '../../features/listings/domain/flat_listing.dart';
import '../../features/notifications/domain/app_notification.dart';
import '../../features/profile/domain/user_profile.dart';
import '../data/sample_data.dart';
import '../utils/match_score.dart';

class SearchFilters {
  const SearchFilters({
    this.query = '',
    this.city = 'All',
    this.selectedAreas = const {},
    this.maxBudget = 50000,
    this.roomType = 'Any',
    this.gender = 'Any',
    this.moveInBefore,
    this.hideDealBreakerMismatches = true,
  });

  final String query;
  final String city;
  final Set<String> selectedAreas;
  final int maxBudget;
  final String roomType;
  final String gender;
  final DateTime? moveInBefore;
  final bool hideDealBreakerMismatches;

  int get activeFilterCount {
    var count = 0;
    if (city != 'All') count++;
    if (maxBudget < 50000) count++;
    if (roomType != 'Any') count++;
    if (gender != 'Any') count++;
    if (moveInBefore != null) count++;
    if (!hideDealBreakerMismatches) count++;
    return count;
  }

  SearchFilters copyWith({
    String? query,
    String? city,
    Set<String>? selectedAreas,
    int? maxBudget,
    String? roomType,
    String? gender,
    DateTime? moveInBefore,
    bool clearMoveInDate = false,
    bool? hideDealBreakerMismatches,
  }) {
    return SearchFilters(
      query: query ?? this.query,
      city: city ?? this.city,
      selectedAreas: selectedAreas ?? this.selectedAreas,
      maxBudget: maxBudget ?? this.maxBudget,
      roomType: roomType ?? this.roomType,
      gender: gender ?? this.gender,
      moveInBefore: clearMoveInDate ? null : (moveInBefore ?? this.moveInBefore),
      hideDealBreakerMismatches:
          hideDealBreakerMismatches ?? this.hideDealBreakerMismatches,
    );
  }
}

class AppState {
  const AppState({
    required this.isLoggedIn,
    required this.hasSeenOnboarding,
    required this.hasChosenRole,
    required this.stayLoggedIn,
    required this.currentUser,
    required this.flatmates,
    required this.listings,
    required this.savedListingIds,
    required this.savedProfileIds,
    required this.savedAreas,
    required this.blockedUserIds,
    required this.conversations,
    required this.notifications,
    required this.filters,
    required this.reportsCount,
  });

  final bool isLoggedIn;
  final bool hasSeenOnboarding;
  final bool hasChosenRole;
  final bool stayLoggedIn;
  final FlatmateProfile currentUser;
  final List<FlatmateProfile> flatmates;
  final List<FlatListing> listings;
  final Set<String> savedListingIds;
  final Set<String> savedProfileIds;
  final List<String> savedAreas;
  final Set<String> blockedUserIds;
  final List<ChatConversation> conversations;
  final List<AppNotification> notifications;
  final SearchFilters filters;
  final int reportsCount;

  AppState copyWith({
    bool? isLoggedIn,
    bool? hasSeenOnboarding,
    bool? hasChosenRole,
    bool? stayLoggedIn,
    FlatmateProfile? currentUser,
    List<FlatmateProfile>? flatmates,
    List<FlatListing>? listings,
    Set<String>? savedListingIds,
    Set<String>? savedProfileIds,
    List<String>? savedAreas,
    Set<String>? blockedUserIds,
    List<ChatConversation>? conversations,
    List<AppNotification>? notifications,
    SearchFilters? filters,
    int? reportsCount,
  }) {
    return AppState(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      hasSeenOnboarding: hasSeenOnboarding ?? this.hasSeenOnboarding,
      hasChosenRole: hasChosenRole ?? this.hasChosenRole,
      stayLoggedIn: stayLoggedIn ?? this.stayLoggedIn,
      currentUser: currentUser ?? this.currentUser,
      flatmates: flatmates ?? this.flatmates,
      listings: listings ?? this.listings,
      savedListingIds: savedListingIds ?? this.savedListingIds,
      savedProfileIds: savedProfileIds ?? this.savedProfileIds,
      savedAreas: savedAreas ?? this.savedAreas,
      blockedUserIds: blockedUserIds ?? this.blockedUserIds,
      conversations: conversations ?? this.conversations,
      notifications: notifications ?? this.notifications,
      filters: filters ?? this.filters,
      reportsCount: reportsCount ?? this.reportsCount,
    );
  }

  FlatmateProfile? profileById(String id) {
    if (id == currentUser.id) return currentUser;
    for (final p in flatmates) {
      if (p.id == id) return p;
    }
    return null;
  }

  FlatListing? listingById(String id) {
    for (final l in listings) {
      if (l.id == id) return l;
    }
    return null;
  }

  ChatConversation? conversationById(String id) {
    for (final c in conversations) {
      if (c.id == id) return c;
    }
    return null;
  }

  int get unreadNotificationCount =>
      notifications.where((n) => !n.isRead).length;

  int get unreadChatCount => conversations
      .where((c) => !blockedUserIds.contains(c.peerId))
      .fold(0, (sum, c) => sum + c.unreadCount);

  MatchResult matchWith(FlatmateProfile other) =>
      MatchCalculator.compare(currentUser, other);

  List<FlatListing> get visibleListings {
    final q = filters.query.trim().toLowerCase();
    return listings.where((l) {
      if (l.status != ListingStatus.active) return false;
      if (l.ownerId == currentUser.id) return false;
      if (blockedUserIds.contains(l.ownerId)) return false;
      if (filters.city != 'All' && l.city != filters.city) return false;
      if (filters.selectedAreas.isNotEmpty &&
          !filters.selectedAreas.contains(l.area)) {
        return false;
      }
      if (l.rent > filters.maxBudget) return false;
      if (filters.roomType != 'Any' && l.roomType != filters.roomType) {
        return false;
      }
      if (filters.gender != 'Any' &&
          l.preferredGender != 'Any' &&
          l.preferredGender != filters.gender) {
        return false;
      }
      if (filters.moveInBefore != null &&
          l.availableDate.isAfter(filters.moveInBefore!)) {
        return false;
      }
      if (q.isNotEmpty) {
        final hay =
            '${l.title} ${l.area} ${l.city} ${l.roomType}'.toLowerCase();
        if (!hay.contains(q)) return false;
      }
      if (filters.hideDealBreakerMismatches) {
        final owner = profileById(l.ownerId);
        if (owner != null && matchWith(owner).hasDealBreakerConflict) {
          return false;
        }
      }
      return true;
    }).toList();
  }

  List<FlatmateProfile> get visibleFlatmates {
    final q = filters.query.trim().toLowerCase();
    return flatmates.where((p) {
      if (blockedUserIds.contains(p.id)) return false;
      if (filters.city != 'All' && p.city != filters.city) return false;
      if (filters.selectedAreas.isNotEmpty &&
          !p.preferredAreas.any(filters.selectedAreas.contains)) {
        return false;
      }
      if (filters.gender != 'Any' && p.gender != filters.gender) return false;
      if (p.budgetMax > filters.maxBudget + 10000) return false;
      if (filters.moveInBefore != null &&
          p.moveInDate.isAfter(filters.moveInBefore!)) {
        return false;
      }
      if (q.isNotEmpty) {
        final hay =
            '${p.name} ${p.profession} ${p.city} ${p.preferredAreas.join(' ')}'
                .toLowerCase();
        if (!hay.contains(q)) return false;
      }
      if (filters.hideDealBreakerMismatches &&
          matchWith(p).hasDealBreakerConflict) {
        return false;
      }
      return true;
    }).toList()
      ..sort((a, b) => matchWith(b).score.compareTo(matchWith(a).score));
  }

  int get hiddenDealBreakerCount {
    return flatmates
        .where((p) =>
            !blockedUserIds.contains(p.id) &&
            matchWith(p).hasDealBreakerConflict)
        .length;
  }

  List<FlatListing> get myListings => listings
      .where((l) =>
          l.ownerId == currentUser.id && l.status != ListingStatus.deleted)
      .toList();
}

class AppStateNotifier extends Notifier<AppState> {
  @override
  AppState build() {
    return AppState(
      isLoggedIn: false,
      hasSeenOnboarding: false,
      hasChosenRole: false,
      stayLoggedIn: true,
      currentUser: SampleData.currentUser,
      flatmates: SampleData.flatmates,
      listings: SampleData.listings,
      savedListingIds: {'l1'},
      savedProfileIds: {'u1'},
      savedAreas: List<String>.from(SampleData.currentUser.preferredAreas),
      blockedUserIds: const {},
      conversations: SampleData.conversations,
      notifications: SampleData.notifications,
      filters: const SearchFilters(),
      reportsCount: 0,
    );
  }

  void completeOnboarding() {
    state = state.copyWith(hasSeenOnboarding: true);
  }

  void signInWithGoogleMock() {
    state = state.copyWith(
      isLoggedIn: true,
      hasSeenOnboarding: true,
    );
  }

  void selectRole(UserRole role) {
    state = state.copyWith(
      hasChosenRole: true,
      currentUser: state.currentUser.copyWith(role: role),
    );
  }

  void setStayLoggedIn(bool value) {
    state = state.copyWith(stayLoggedIn: value);
  }

  void logout() {
    state = state.copyWith(
      isLoggedIn: false,
      hasChosenRole: false,
    );
  }

  void deleteAccountMock() {
    state = build().copyWith(hasSeenOnboarding: false);
  }

  void updateProfile(FlatmateProfile updated) {
    state = state.copyWith(
      currentUser: updated,
      savedAreas: List<String>.from(updated.preferredAreas),
    );
  }

  void updateFilters(SearchFilters filters) {
    state = state.copyWith(filters: filters);
  }

  void resetFilters() {
    state = state.copyWith(filters: const SearchFilters());
  }

  void toggleFilterArea(String area) {
    final next = Set<String>.from(state.filters.selectedAreas);
    if (!next.add(area)) next.remove(area);
    state = state.copyWith(filters: state.filters.copyWith(selectedAreas: next));
  }

  void toggleSavedArea(String area) {
    final next = List<String>.from(state.savedAreas);
    if (next.contains(area)) {
      next.remove(area);
    } else {
      next.add(area);
    }
    state = state.copyWith(
      savedAreas: next,
      currentUser: state.currentUser.copyWith(preferredAreas: next),
    );
  }

  void toggleWishlistListing(String listingId) {
    final next = Set<String>.from(state.savedListingIds);
    if (!next.add(listingId)) next.remove(listingId);
    state = state.copyWith(savedListingIds: next);
  }

  void toggleWishlistProfile(String profileId) {
    final next = Set<String>.from(state.savedProfileIds);
    if (!next.add(profileId)) next.remove(profileId);
    state = state.copyWith(savedProfileIds: next);
  }

  void addListing(FlatListing listing) {
    state = state.copyWith(listings: [listing, ...state.listings]);
  }

  void updateListing(FlatListing updated) {
    state = state.copyWith(
      listings: [
        for (final l in state.listings) l.id == updated.id ? updated : l,
      ],
    );
  }

  void togglePauseListing(String id) {
    state = state.copyWith(
      listings: [
        for (final l in state.listings)
          if (l.id == id)
            l.copyWith(
              status: l.status == ListingStatus.active
                  ? ListingStatus.paused
                  : ListingStatus.active,
            )
          else
            l,
      ],
    );
  }

  void deleteListing(String id) {
    state = state.copyWith(
      listings: [
        for (final l in state.listings)
          if (l.id == id) l.copyWith(status: ListingStatus.deleted) else l,
      ],
    );
  }

  /// Finds existing conversation with [peerId] or creates a pending chat request.
  String openOrCreateConversation({
    required String peerId,
    String? listingId,
    String? introMessage,
  }) {
    for (final c in state.conversations) {
      if (c.peerId == peerId) return c.id;
    }
    final id = 'c_${DateTime.now().millisecondsSinceEpoch}';
    final initialMessages = introMessage == null
        ? <ChatMessage>[]
        : [
            ChatMessage(
              id: 'm_${DateTime.now().millisecondsSinceEpoch}',
              conversationId: id,
              senderId: state.currentUser.id,
              body: introMessage,
              sentAt: DateTime.now(),
            ),
          ];
    final created = ChatConversation(
      id: id,
      peerId: peerId,
      listingId: listingId,
      initiatedByMe: true,
      status: ConversationStatus.pending,
      messages: initialMessages,
    );
    state = state.copyWith(conversations: [created, ...state.conversations]);
    return id;
  }

  void acceptConversation(String conversationId) {
    state = state.copyWith(
      conversations: [
        for (final c in state.conversations)
          if (c.id == conversationId)
            c.copyWith(status: ConversationStatus.accepted, unreadCount: 0)
          else
            c,
      ],
    );
  }

  void declineConversation(String conversationId) {
    state = state.copyWith(
      conversations: [
        for (final c in state.conversations)
          if (c.id == conversationId)
            c.copyWith(status: ConversationStatus.declined, unreadCount: 0)
          else
            c,
      ],
    );
  }

  void markConversationRead(String conversationId) {
    state = state.copyWith(
      conversations: [
        for (final c in state.conversations)
          if (c.id == conversationId && c.unreadCount > 0)
            c.copyWith(unreadCount: 0)
          else
            c,
      ],
    );
  }

  void sendMessage(String conversationId, String body, {String? imageUrl}) {
    final trimmed = body.trim();
    if (trimmed.isEmpty && imageUrl == null) return;
    final msg = ChatMessage(
      id: 'm_${DateTime.now().millisecondsSinceEpoch}',
      conversationId: conversationId,
      senderId: state.currentUser.id,
      body: trimmed,
      imageUrl: imageUrl,
      sentAt: DateTime.now(),
    );
    state = state.copyWith(
      conversations: [
        for (final c in state.conversations)
          if (c.id == conversationId)
            c.copyWith(messages: [...c.messages, msg])
          else
            c,
      ],
    );
  }

  void blockUser(String userId) {
    final next = Set<String>.from(state.blockedUserIds)..add(userId);
    final savedProfiles = Set<String>.from(state.savedProfileIds)..remove(userId);
    state = state.copyWith(
      blockedUserIds: next,
      savedProfileIds: savedProfiles,
    );
  }

  void unblockUser(String userId) {
    final next = Set<String>.from(state.blockedUserIds)..remove(userId);
    state = state.copyWith(blockedUserIds: next);
  }

  void submitReport() {
    state = state.copyWith(reportsCount: state.reportsCount + 1);
  }

  void markAllNotificationsRead() {
    state = state.copyWith(
      notifications: [
        for (final n in state.notifications) n.copyWith(isRead: true),
      ],
    );
  }
}

final appStateProvider =
    NotifierProvider<AppStateNotifier, AppState>(AppStateNotifier.new);
