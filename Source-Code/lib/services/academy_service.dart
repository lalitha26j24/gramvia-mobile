import 'package:shared_preferences/shared_preferences.dart';

import '../models/academy_module.dart';

class AcademyService {
  AcademyService._();

  static final AcademyService instance = AcademyService._();

  static const _completedKey = 'gramvia_academy_completed_v1';

  static const List<AcademyModule> modules = [
    AcademyModule(
      id: 'rights-01',
      title: 'Right to Information (RTI) & Service Delivery',
      category: AcademyCategory.rights,
      durationMinutes: 5,
      summary:
          'Understand how to request public records and track statutory timelines for citizen services.',
      keyPoints: [
        'Any citizen can file an RTI request for public authority records.',
        'Standard response timeline is 30 days (48 hours for life/liberty).',
        'Keep a copy of your application and acknowledgement receipt.',
      ],
      quiz: [
        QuizQuestion(
          question: 'What is the standard response time for an RTI request?',
          options: ['7 days', '30 days', '90 days'],
          correctIndex: 1,
          explanation: 'Public Information Officers must normally respond within 30 days.',
        ),
      ],
    ),
    AcademyModule(
      id: 'panchayat-01',
      title: 'How Gram Sabha Works',
      category: AcademyCategory.panchayat,
      durationMinutes: 4,
      summary:
          'Learn how village residents participate in budgets, audits, and local development decisions.',
      keyPoints: [
        'Every registered voter in the village is a member of the Gram Sabha.',
        'Gram Sabha approves annual development plans and beneficiary lists.',
        'Prepare written questions in advance for clearer follow-up.',
      ],
      quiz: [
        QuizQuestion(
          question: 'Who can attend and participate in a Gram Sabha meeting?',
          options: ['Only ward members', 'All registered village voters', 'Only officials'],
          correctIndex: 1,
          explanation: 'The Gram Sabha consists of all adults registered in the village electoral roll.',
        ),
      ],
    ),
    AcademyModule(
      id: 'safety-01',
      title: 'Digital Safety & Scam Prevention',
      category: AcademyCategory.safety,
      durationMinutes: 6,
      summary:
          'Protect your OTPs, Aadhaar details, and bank accounts when using online government services.',
      keyPoints: [
        'Government officials never call to ask for your OTP or UPI PIN.',
        'Verify official domains end with .gov.in or .nic.in.',
        'Avoid sharing screenshots of ID cards in unverified chat groups.',
      ],
      quiz: [
        QuizQuestion(
          question: 'What should you do if a caller asks for your OTP for a scheme?',
          options: ['Share it quickly', 'Hang up and verify officially', 'Forward it by SMS'],
          correctIndex: 1,
          explanation: 'Never share OTPs or PINs over the phone—official portals do not ask for them.',
        ),
      ],
    ),
    AcademyModule(
      id: 'portal-umang',
      title: 'UMANG App Tutorial',
      category: AcademyCategory.portals,
      durationMinutes: 4,
      portalName: 'UMANG',
      summary: 'Access hundreds of central and state government services in one mobile app.',
      keyPoints: [
        'Sign in with your mobile number and MPIN/OTP.',
        'Search by department (EPFO, Gas, Education, Health).',
        'Download receipts and check application status inside My Requests.',
      ],
    ),
    AcademyModule(
      id: 'portal-esevai',
      title: 'e-Sevai Portal Guide',
      category: AcademyCategory.portals,
      durationMinutes: 5,
      portalName: 'e-Sevai',
      summary: 'Apply for community, income, nativity, and other citizen certificates online.',
      keyPoints: [
        'Keep scanned copies of ID proof, address proof, and photo ready.',
        'Note the CAN (Citizen Access Number) for faster repeat applications.',
        'Use the acknowledgement number to track approval status.',
      ],
    ),
    AcademyModule(
      id: 'portal-digilocker',
      title: 'DigiLocker Setup & Usage',
      category: AcademyCategory.portals,
      durationMinutes: 4,
      portalName: 'DigiLocker',
      summary: 'Store and share legally valid digital copies of government documents.',
      keyPoints: [
        'Link Aadhaar to pull verified documents directly from issuers.',
        'Documents in Issued Documents are legally valid digital originals.',
        'Use Upload Documents for personal scans and backup.',
      ],
    ),
    AcademyModule(
      id: 'portal-mygov',
      title: 'MyGov Citizen Participation',
      category: AcademyCategory.portals,
      durationMinutes: 3,
      portalName: 'MyGov',
      summary: 'Participate in public consultations, polls, quizzes, and national initiatives.',
      keyPoints: [
        'Explore Do, Discuss, and Poll sections for open consultations.',
        'Verify official announcements and awareness campaigns.',
        'Contribute practical village-level feedback.',
      ],
    ),
    AcademyModule(
      id: 'portal-cpgrams',
      title: 'CPGRAMS Grievance Filing',
      category: AcademyCategory.portals,
      durationMinutes: 5,
      portalName: 'CPGRAMS',
      summary: 'Lodge and track formal public grievances with central or state departments.',
      keyPoints: [
        'Write a concise summary with dates, office names, and reference IDs.',
        'Attach supporting PDFs or photographs clearly.',
        'Save the Registration Number to check official disposal status.',
      ],
    ),
  ];

  Future<Set<String>> loadCompletedIds() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_completedKey) ?? const [];
    return list.toSet();
  }

  Future<void> saveCompletedIds(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_completedKey, ids.toList());
  }
}
