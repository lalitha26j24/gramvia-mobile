import '../models/government_office.dart';

class OfficeFinderService {
  OfficeFinderService._();

  static final OfficeFinderService instance = OfficeFinderService._();

  static const List<GovernmentOffice> offices = [
    GovernmentOffice(
      id: 'pan-01',
      name: 'Gram Panchayat Office — Ward 1',
      type: OfficeType.panchayat,
      address: 'Main Bazaar Road, Near Water Tank, Gram Panchayat Campus',
      phone: '+91 44 2740 1102',
      email: 'panchayat.ward1@tn.gov.in',
      hours: 'Mon–Fri · 9:30 AM – 5:00 PM',
      latitude: 12.97180,
      longitude: 77.59490,
      distanceKm: 0.6,
      isVerified: true,
      services: ['Water tax', 'Birth/Death record', 'Building permit', 'Grievances'],
    ),
    GovernmentOffice(
      id: 'bdo-01',
      name: 'Block Development Office (BDO)',
      type: OfficeType.bdo,
      address: 'Panchayat Union Complex, Taluk Road, Block Headquarters',
      phone: '+91 44 2740 2250',
      email: 'bdo.office@tn.gov.in',
      hours: 'Mon–Fri · 10:00 AM – 5:30 PM',
      latitude: 12.97640,
      longitude: 77.60120,
      distanceKm: 3.4,
      isVerified: true,
      services: ['Rural housing', 'MGNREGA', 'Water schemes', 'Subsidies'],
    ),
    GovernmentOffice(
      id: 'dist-01',
      name: 'District Collectorate Office',
      type: OfficeType.district,
      address: 'Collectorate Campus, GST Main Road, District Headquarters',
      phone: '+91 44 2742 3000',
      email: 'collector@district.gov.in',
      hours: 'Mon–Fri · 10:00 AM – 5:45 PM',
      latitude: 12.98910,
      longitude: 77.61450,
      distanceKm: 11.2,
      isVerified: true,
      services: ['Public grievances', 'Revenue records', 'Disasters', 'Approvals'],
    ),
    GovernmentOffice(
      id: 'esev-01',
      name: 'e-Sevai Centre — Town Hall',
      type: OfficeType.eSevai,
      address: 'Shop 4, Municipal Complex, Opposite Bus Stand',
      phone: '+91 44 2740 8891',
      email: 'esevai.townhall@tn.gov.in',
      hours: 'Mon–Sat · 9:00 AM – 6:00 PM',
      latitude: 12.97320,
      longitude: 77.59680,
      distanceKm: 1.1,
      isVerified: true,
      services: ['Community certificate', 'Income certificate', 'Aadhaar update', 'Ration card'],
    ),
    GovernmentOffice(
      id: 'esev-02',
      name: 'e-Sevai Centre — Railway Road',
      type: OfficeType.eSevai,
      address: '12 Station Road, Near Post Office',
      phone: '+91 44 2740 8944',
      email: 'esevai.station@tn.gov.in',
      hours: 'Mon–Sat · 9:30 AM – 6:00 PM',
      latitude: 12.96950,
      longitude: 77.59210,
      distanceKm: 1.9,
      isVerified: true,
      services: ['Encumbrance cert', 'Patta/Chitta', 'Utility payments', 'Smart card'],
    ),
  ];

  List<GovernmentOffice> search({
    String query = '',
    OfficeType? type,
  }) {
    final normalized = query.trim().toLowerCase();
    return offices.where((office) {
      if (type != null && office.type != type) return false;
      if (normalized.isEmpty) return true;
      return office.name.toLowerCase().contains(normalized) ||
          office.address.toLowerCase().contains(normalized) ||
          office.type.label.toLowerCase().contains(normalized) ||
          office.services.any((s) => s.toLowerCase().contains(normalized));
    }).toList()
      ..sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
  }
}
