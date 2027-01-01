import '../../../core/data/indian_cities.dart';

enum ListingStatus {
  active('Active'),
  paused('Paused'),
  deleted('Deleted');

  const ListingStatus(this.label);
  final String label;
}

class FlatListing {
  const FlatListing({
    required this.id,
    required this.ownerId,
    required this.title,
    required this.description,
    required this.city,
    required this.area,
    required this.approxLat,
    required this.approxLng,
    required this.rent,
    required this.deposit,
    required this.roomType,
    required this.furnishing,
    required this.amenities,
    required this.availableDate,
    required this.preferredFlatmate,
    required this.preferredGender,
    required this.photos,
    this.status = ListingStatus.active,
    this.createdAt,
  });

  final String id;
  final String ownerId;
  final String title;
  final String description;
  final String city;
  final String area;
  /// Intentionally rounded / offset coordinates to protect exact address.
  final double approxLat;
  final double approxLng;
  final int rent;
  final int deposit;
  final String roomType; // Private Room | Shared Room | Master Suite | Entire Flat
  final String furnishing; // Fully Furnished | Semi-Furnished | Unfurnished
  final List<String> amenities;
  final DateTime availableDate;
  final String preferredFlatmate;
  final String preferredGender; // Any | Female | Male
  final List<String> photos;
  final ListingStatus status;
  final DateTime? createdAt;

  FlatListing copyWith({
    String? title,
    String? description,
    String? city,
    String? area,
    double? approxLat,
    double? approxLng,
    int? rent,
    int? deposit,
    String? roomType,
    String? furnishing,
    List<String>? amenities,
    DateTime? availableDate,
    String? preferredFlatmate,
    String? preferredGender,
    List<String>? photos,
    ListingStatus? status,
  }) {
    return FlatListing(
      id: id,
      ownerId: ownerId,
      title: title ?? this.title,
      description: description ?? this.description,
      city: city ?? this.city,
      area: area ?? this.area,
      approxLat: approxLat ?? this.approxLat,
      approxLng: approxLng ?? this.approxLng,
      rent: rent ?? this.rent,
      deposit: deposit ?? this.deposit,
      roomType: roomType ?? this.roomType,
      furnishing: furnishing ?? this.furnishing,
      amenities: amenities ?? this.amenities,
      availableDate: availableDate ?? this.availableDate,
      preferredFlatmate: preferredFlatmate ?? this.preferredFlatmate,
      preferredGender: preferredGender ?? this.preferredGender,
      photos: photos ?? this.photos,
      status: status ?? this.status,
      createdAt: createdAt,
    );
  }
}

abstract final class ListingOptions {
  static const roomTypes = [
    'Private Room',
    'Master Suite',
    'Shared Room',
    'Entire Flat',
  ];

  static const furnishings = [
    'Fully Furnished',
    'Semi-Furnished',
    'Unfurnished',
  ];

  static const genders = ['Any', 'Female', 'Male'];

  static const amenities = [
    'Wi-Fi',
    'AC',
    'Washing Machine',
    'Kitchen',
    'Attached Bath',
    'Balcony',
    'Parking',
    'Power Backup',
    'Gym',
    'Security',
    'Maid / Cook',
    'Lift',
  ];

  static List<String> get cities => IndianCities.names;
}
