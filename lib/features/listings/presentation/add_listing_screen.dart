import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/data/indian_cities.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/area_map_preview.dart';
import '../../../core/widgets/city_picker_sheet.dart';
import '../domain/flat_listing.dart';

class AddListingScreen extends ConsumerStatefulWidget {
  const AddListingScreen({super.key, this.editListingId});

  final String? editListingId;

  @override
  ConsumerState<AddListingScreen> createState() => _AddListingScreenState();
}

class _AddListingScreenState extends ConsumerState<AddListingScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _rentCtrl;
  late final TextEditingController _depositCtrl;
  late final TextEditingController _prefMateCtrl;

  String _city = 'Bengaluru';
  String _area = 'Indiranagar';
  String _roomType = 'Private Room';
  String _furnishing = 'Fully Furnished';
  String _gender = 'Any';
  DateTime _availableDate = DateTime.now().add(const Duration(days: 14));
  final Set<String> _amenities = {'Wi-Fi', 'Kitchen', 'Washing Machine'};
  bool _initializedFromEdit = false;

  static const _samplePhotoChoices = [
    'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?auto=format&fit=crop&w=1000&q=80',
    'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?auto=format&fit=crop&w=1000&q=80',
    'https://images.unsplash.com/photo-1484154218962-a197022b5858?auto=format&fit=crop&w=1000&q=80',
  ];

  final List<String> _selectedPhotos = [
    'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?auto=format&fit=crop&w=1000&q=80',
    'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?auto=format&fit=crop&w=1000&q=80',
  ];

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController();
    _descCtrl = TextEditingController();
    _rentCtrl = TextEditingController(text: '20000');
    _depositCtrl = TextEditingController(text: '40000');
    _prefMateCtrl =
        TextEditingController(text: 'Tidy working professional, non-smoker');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initializedFromEdit && widget.editListingId != null) {
      final existing =
          ref.read(appStateProvider).listingById(widget.editListingId!);
      if (existing != null) {
        _titleCtrl.text = existing.title;
        _descCtrl.text = existing.description;
        _rentCtrl.text = existing.rent.toString();
        _depositCtrl.text = existing.deposit.toString();
        _prefMateCtrl.text = existing.preferredFlatmate;
        _city = existing.city;
        _area = existing.area;
        _roomType = existing.roomType;
        _furnishing = existing.furnishing;
        _gender = existing.preferredGender;
        _availableDate = existing.availableDate;
        _amenities
          ..clear()
          ..addAll(existing.amenities);
        _selectedPhotos
          ..clear()
          ..addAll(existing.photos);
      }
      _initializedFromEdit = true;
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _rentCtrl.dispose();
    _depositCtrl.dispose();
    _prefMateCtrl.dispose();
    super.dispose();
  }

  void _saveListing() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final coords = IndianCities.coordsFor(_city, _area);
    final notifier = ref.read(appStateProvider.notifier);
    final state = ref.read(appStateProvider);

    final listing = FlatListing(
      id: widget.editListingId ?? 'l_${DateTime.now().millisecondsSinceEpoch}',
      ownerId: state.currentUser.id,
      title: _titleCtrl.text.trim(),
      description: _descCtrl.text.trim().isEmpty
          ? 'Bright comfortable space in a well-connected neighborhood.'
          : _descCtrl.text.trim(),
      city: _city,
      area: _area,
      approxLat: coords.$1,
      approxLng: coords.$2,
      rent: int.tryParse(_rentCtrl.text.trim()) ?? 20000,
      deposit: int.tryParse(_depositCtrl.text.trim()) ?? 40000,
      roomType: _roomType,
      furnishing: _furnishing,
      amenities: _amenities.toList(),
      availableDate: _availableDate,
      preferredFlatmate: _prefMateCtrl.text.trim(),
      preferredGender: _gender,
      photos: List<String>.from(_selectedPhotos),
      createdAt: DateTime.now(),
    );

    if (widget.editListingId != null) {
      notifier.updateListing(listing);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Listing updated!')),
      );
      context.pop();
    } else {
      notifier.addListing(listing);
      _titleCtrl.clear();
      _descCtrl.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Listing published to your profile (sample mode)!'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(appStateProvider);
    final areas = IndianCities.areasFor(_city);
    if (!areas.contains(_area)) _area = areas.first;
    final coords = IndianCities.coordsFor(_city, _area);
    final isEditing = widget.editListingId != null;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Listing' : 'Add Flat'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 110),
          children: [
            if (!isEditing && state.myListings.isNotEmpty) ...[
              Text(
                'Your listings (${state.myListings.length})',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
              ...state.myListings.map((l) => _MyListingTile(listing: l)),
              const SizedBox(height: 20),
              const Divider(),
              const SizedBox(height: 20),
              Text(
                'Post a new flat',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
            ],
            const Text(
              'Photos (multi-photo upload connects to Supabase Storage in Phase 3)',
              style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 98,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  ..._selectedPhotos.map(
                    (url) => Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Stack(
                        children: [
                          AppNetworkImage(
                            url: url,
                            width: 118,
                            height: 98,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          Positioned(
                            top: 6,
                            right: 6,
                            child: GestureDetector(
                              onTap: () {
                                if (_selectedPhotos.length > 1) {
                                  setState(() => _selectedPhotos.remove(url));
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: AppColors.background
                                      .withValues(alpha: 0.78),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.close_rounded,
                                  size: 14,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      final next = _samplePhotoChoices.firstWhere(
                        (u) => !_selectedPhotos.contains(u),
                        orElse: () => _samplePhotoChoices.first,
                      );
                      setState(() => _selectedPhotos.add(next));
                    },
                    child: Container(
                      width: 106,
                      height: 98,
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppColors.accent.withValues(alpha: 0.5),
                        ),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.add_photo_alternate_outlined,
                            color: AppColors.accentLight,
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Add photo',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.accentLight,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            TextFormField(
              controller: _titleCtrl,
              decoration: const InputDecoration(
                labelText: 'Listing title',
                hintText: 'e.g. Sunlit Private Room in 3BHK',
              ),
              validator: (v) => (v == null || v.trim().length < 4)
                  ? 'Enter a short title'
                  : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _descCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Description',
                hintText: 'Mention sunlight, vibe, workspace, nearby metro...',
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () async {
                      final picked = await showCityPickerSheet(
                        context,
                        selectedCity: _city,
                        title: 'Select city',
                      );
                      if (picked != null) {
                        setState(() {
                          _city = picked;
                          _area = IndianCities.areasFor(picked).first;
                        });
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
                  child: DropdownButtonFormField<String>(
                    key: ValueKey('area_$_city'),
                    initialValue: _area,
                    decoration: const InputDecoration(labelText: 'Area'),
                    items: areas
                        .map((a) => DropdownMenuItem(value: a, child: Text(a)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _area = v);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            AreaMapPreview(
              latitude: coords.$1,
              longitude: coords.$2,
              areaLabel: '$_area, $_city',
              height: 155,
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _rentCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Monthly rent (₹)',
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _depositCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Deposit (₹)',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Room type',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: ListingOptions.roomTypes.map((rt) {
                return ChoiceChip(
                  label: Text(rt),
                  selected: _roomType == rt,
                  onSelected: (_) => setState(() => _roomType = rt),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            const Text(
              'Furnishing',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: ListingOptions.furnishings.map((f) {
                return ChoiceChip(
                  label: Text(f),
                  selected: _furnishing == f,
                  onSelected: (_) => setState(() => _furnishing = f),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            const Text(
              'Amenities',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: ListingOptions.amenities.map((a) {
                return FilterChip(
                  label: Text(a),
                  selected: _amenities.contains(a),
                  onSelected: (sel) {
                    setState(() {
                      if (sel) {
                        _amenities.add(a);
                      } else {
                        _amenities.remove(a);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () async {
                final now = DateTime.now();
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _availableDate,
                  firstDate: now,
                  lastDate: now.add(const Duration(days: 365)),
                );
                if (picked != null) setState(() => _availableDate = picked);
              },
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.surfaceBorder),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_rounded,
                      size: 18,
                      color: AppColors.accentLight,
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'Available from:',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                    const Spacer(),
                    Text(
                      AppFormatters.shortDate(_availableDate),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _prefMateCtrl,
              decoration: const InputDecoration(
                labelText: 'Preferred flatmate',
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: ListingOptions.genders.map((g) {
                return ChoiceChip(
                  label: Text('Gender: $g'),
                  selected: _gender == g,
                  onSelected: (_) => setState(() => _gender = g),
                );
              }).toList(),
            ),
            const SizedBox(height: 22),
            ElevatedButton.icon(
              onPressed: _saveListing,
              icon: const Icon(Icons.check_rounded),
              label: Text(isEditing ? 'Save Changes' : 'Publish Listing'),
            ),
          ],
        ),
      ),
    );
  }
}

class _MyListingTile extends ConsumerWidget {
  const _MyListingTile({required this.listing});

  final FlatListing listing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final paused = listing.status == ListingStatus.paused;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.surfaceBorder),
      ),
      child: Column(
        children: [
          Row(
            children: [
              AppNetworkImage(
                url: listing.photos.first,
                width: 68,
                height: 68,
                borderRadius: BorderRadius.circular(14),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: paused
                                ? AppColors.warningSoft
                                : AppColors.successSoft,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            paused ? 'Paused' : 'Active',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: paused
                                  ? AppColors.warning
                                  : AppColors.success,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      listing.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14.5,
                      ),
                    ),
                    Text(
                      '${listing.area} • ${AppFormatters.currency(listing.rent)}/mo',
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () =>
                      context.push('/edit-listing/${listing.id}'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 38),
                  ),
                  icon: const Icon(Icons.edit_outlined, size: 16),
                  label: const Text('Edit', style: TextStyle(fontSize: 12.5)),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => ref
                      .read(appStateProvider.notifier)
                      .togglePauseListing(listing.id),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 38),
                  ),
                  icon: Icon(
                    paused ? Icons.play_arrow_rounded : Icons.pause_rounded,
                    size: 16,
                  ),
                  label: Text(
                    paused ? 'Resume' : 'Pause',
                    style: const TextStyle(fontSize: 12.5),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () {
                  ref
                      .read(appStateProvider.notifier)
                      .deleteListing(listing.id);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Listing deleted.')),
                  );
                },
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.dangerSoft,
                ),
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  color: AppColors.danger,
                  size: 19,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
