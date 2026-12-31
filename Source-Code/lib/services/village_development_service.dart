import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/development_project.dart';

class VillageDevelopmentService {
  VillageDevelopmentService._();

  static final VillageDevelopmentService instance =
      VillageDevelopmentService._();

  static const _suggestionsKey = 'gramvia_gram_sabha_suggestions_v1';

  static const GramSabhaMeeting upcomingMeeting = GramSabhaMeeting(
    title: 'Quarterly Gram Sabha Meeting',
    dateLabel: '26 Jan 2027 · 10:00 AM',
    venue: 'Gram Panchayat Community Hall, Ward 1',
    agenda: [
      'Review of drinking water pipeline expansion',
      'Ward-wise road repair and drainage budget',
      'Streetlight LED upgrade status report',
      'Public grievance & citizen suggestion review',
    ],
    sourceLabel: 'Public Panchayat Notice Board',
  );

  static const List<DevelopmentItem> items = [
    DevelopmentItem(
      id: 'proj-01',
      title: 'Overhead Water Tank & Pipeline Upgrade',
      type: DevelopmentItemType.project,
      sector: 'Water Supply',
      ward: 'Ward 2 & Ward 3',
      status: 'In Progress',
      progress: 0.72,
      budgetLabel: '₹24.5 Lakhs',
      sourceLabel: 'eGramSwaraj Public Portal',
      summary:
          'New 60,000L overhead tank with distribution pipelines to 180 households.',
      lastUpdated: 'Dec 2026',
    ),
    DevelopmentItem(
      id: 'proj-02',
      title: 'Solar LED Streetlight Installation',
      type: DevelopmentItemType.project,
      sector: 'Energy & Safety',
      ward: 'Ward 1–6',
      status: 'Completed',
      progress: 1.0,
      budgetLabel: '₹9.2 Lakhs',
      sourceLabel: 'Panchayat Annual Progress Report',
      summary: 'Installed 48 solar LED poles along main roads and bus stops.',
      lastUpdated: 'Nov 2026',
    ),
    DevelopmentItem(
      id: 'plan-01',
      title: 'Stormwater Drainage Master Plan (2026–27)',
      type: DevelopmentItemType.plan,
      sector: 'Drainage',
      ward: 'Ward 4 & Ward 5',
      status: 'Approved',
      progress: 0.35,
      budgetLabel: '₹18.0 Lakhs',
      sourceLabel: 'Gram Panchayat Development Plan (GPDP)',
      summary:
          'Covered concrete drains to prevent monsoon waterlogging near the school.',
      lastUpdated: 'Dec 2026',
    ),
    DevelopmentItem(
      id: 'asset-01',
      title: 'Government Primary Health Sub-Centre',
      type: DevelopmentItemType.asset,
      sector: 'Healthcare',
      ward: 'Ward 1',
      status: 'Operational',
      progress: 1.0,
      budgetLabel: 'Public Asset',
      sourceLabel: 'District Asset Register',
      summary:
          'Community clinic offering maternal care, immunizations, and basic checkups.',
      lastUpdated: 'Oct 2026',
    ),
    DevelopmentItem(
      id: 'asset-02',
      title: 'Village Rainwater Recharge Pond',
      type: DevelopmentItemType.asset,
      sector: 'Water Conservation',
      ward: 'Ward 3',
      status: 'Operational',
      progress: 0.85,
      budgetLabel: 'Public Asset',
      sourceLabel: 'eGramSwaraj Asset Directory',
      summary: 'Desilted percolation pond supporting groundwater recharge.',
      lastUpdated: 'Dec 2026',
    ),
  ];

  Future<List<CitizenSuggestion>> loadSuggestions() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_suggestionsKey);
    if (raw == null || raw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((e) => CitizenSuggestion.fromJson(e as Map<String, dynamic>))
          .toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } catch (_) {
      return const [];
    }
  }

  Future<void> saveSuggestions(List<CitizenSuggestion> list) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _suggestionsKey,
      jsonEncode(list.map((e) => e.toJson()).toList()),
    );
  }
}
