enum OfficeType {
  panchayat('Panchayat', 'Village Panchayat Offices'),
  bdo('BDO Office', 'Block Development Offices'),
  district('District Office', 'District Collectorate & Dept. Offices'),
  eSevai('e-Sevai Centre', 'Common Service & e-Sevai Centres');

  const OfficeType(this.label, this.description);

  final String label;
  final String description;
}

class GovernmentOffice {
  const GovernmentOffice({
    required this.id,
    required this.name,
    required this.type,
    required this.address,
    required this.phone,
    required this.email,
    required this.hours,
    required this.latitude,
    required this.longitude,
    required this.distanceKm,
    required this.isVerified,
    required this.services,
  });

  final String id;
  final String name;
  final OfficeType type;
  final String address;
  final String phone;
  final String email;
  final String hours;
  final double latitude;
  final double longitude;
  final double distanceKm;
  final bool isVerified;
  final List<String> services;

  String get coordinatesLabel =>
      '${latitude.toStringAsFixed(5)}, ${longitude.toStringAsFixed(5)}';

  String get directionsUrl =>
      'https://www.google.com/maps/dir/?api=1&destination=$latitude,$longitude';
}
