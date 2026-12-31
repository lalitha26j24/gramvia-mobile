import { EligibilityGroup, GovernmentScheme } from '../types/schemes';

export const ELIGIBILITY_FILTERS: { id: EligibilityGroup; label: string }[] = [
  { id: 'all', label: 'All Citizens' },
  { id: 'women', label: 'Women' },
  { id: 'farmers', label: 'Farmers' },
  { id: 'students', label: 'Students' },
  { id: 'workers', label: 'Workers' },
  { id: 'seniors', label: 'Seniors' },
  { id: 'housing', label: 'Housing' },
];

export const GOVERNMENT_SCHEMES: GovernmentScheme[] = [
  {
    id: 'sch-kmur',
    level: 'tamilnadu',
    eligibilityGroups: ['women'],
    title: {
      en: 'Kalaignar Magalir Urimai Thogai',
      ta: 'கலைஞர் மகளிர் உரிமைத் தொகை',
      hi: 'कलैग्नार मगलिर उरिमै थोगई',
    },
    benefitHighlight: '₹1,000 / month',
    summary: {
      en: 'Monthly direct bank assistance recognizing the contribution of eligible women heads of households in Tamil Nadu.',
      ta: 'தகுதியுள்ள குடும்பத் தலைவிகளுக்கு மாதம் ₹1,000 நேரடி வங்கி உதவி.',
      hi: 'तमिलनाडु में पात्र महिला परिवार प्रमुखों को प्रति माह ₹1,000 की सीधी सहायता।',
    },
    eligibilityCriteria: ['Woman head of household aged 21+', 'Within Tamil Nadu annual income & land norms'],
    documents: ['Aadhaar Card', 'Ration Card (Smart Card)', 'Bank Passbook'],
    officialUrl: 'https://kmut.tn.gov.in/',
    officialLabel: 'KMUT Portal',
  },
  {
    id: 'sch-pudhumai-penn',
    level: 'tamilnadu',
    eligibilityGroups: ['women', 'students'],
    title: {
      en: 'Pudhumai Penn Higher Education Scheme',
      ta: 'புதுமைப் பெண் திட்டம்',
      hi: 'पुदुमई पेन उच्च शिक्षा योजना',
    },
    benefitHighlight: '₹1,000 / month',
    summary: {
      en: 'Monthly scholarship for girl students who studied Classes 6–12 in government schools and pursue higher education.',
      ta: 'அரசுப் பள்ளிகளில் 6–12 பயின்ற மாணவிகளுக்கு உயர்கல்வி உதவித்தொகை.',
      hi: 'सरकारी स्कूलों में कक्षा 6–12 पढ़ने वाली छात्राओं को उच्च शिक्षा छात्रवृत्ति।',
    },
    eligibilityCriteria: ['Studied Classes 6–12 in TN Govt Schools', 'Enrolled in UG / Diploma / ITI'],
    documents: ['School Bonafide', 'College Admission Proof', 'Aadhaar', 'Bank Passbook'],
    officialUrl: 'https://www.pudhumaipenn.tn.gov.in/',
    officialLabel: 'Pudhumai Penn Portal',
  },
  {
    id: 'sch-pm-kisan',
    level: 'central',
    eligibilityGroups: ['farmers'],
    title: {
      en: 'PM-KISAN Samman Nidhi',
      ta: 'பிஎம் கிசான் சம்மான் நிதி',
      hi: 'पीएम-किसान सम्मान निधि',
    },
    benefitHighlight: '₹6,000 / year',
    summary: {
      en: 'Income support of ₹6,000 per year in three equal installments for eligible landholding farmer families.',
      ta: 'தகுதியுள்ள விவசாய குடும்பங்களுக்கு ஆண்டுக்கு ₹6,000 மூன்று தவணைகளில்.',
      hi: 'पात्र किसान परिवारों को तीन किस्तों में प्रति वर्ष ₹6,000 की आय सहायता।',
    },
    eligibilityCriteria: ['Small and marginal landholding farmer family', 'Active Aadhaar-linked bank account'],
    documents: ['Aadhaar Card', 'Patta / Land Ownership Record', 'Bank Passbook'],
    officialUrl: 'https://pmkisan.gov.in/',
    officialLabel: 'PM-KISAN Portal',
  },
  {
    id: 'sch-cmchis',
    level: 'tamilnadu',
    eligibilityGroups: ['workers', 'seniors', 'women'],
    title: {
      en: 'Chief Minister’s Comprehensive Health Insurance',
      ta: 'முதலமைச்சரின் விரிவான மருத்துவக் காப்பீடு',
      hi: 'मुख्यमंत्री व्यापक स्वास्थ्य बीमा',
    },
    benefitHighlight: 'Up to ₹5 Lakh / year',
    summary: {
      en: 'Cashless hospitalization coverage at empaneled government and private hospitals across Tamil Nadu.',
      ta: 'தமிழ்நாட்டின் அங்கீகரிக்கப்பட்ட மருத்துவமனைகளில் இலவச மருத்துவ சிகிச்சை.',
      hi: 'तमिलनाडु के सूचीबद्ध अस्पतालों में ₹5 लाख तक का कैशलेस उपचार।',
    },
    eligibilityCriteria: ['Resident family within annual income limit', 'Valid Smart Ration Card'],
    documents: ['Smart Ration Card', 'Income Certificate', 'Aadhaar Card'],
    officialUrl: 'https://www.cmchistn.com/',
    officialLabel: 'CMCHIS Portal',
  },
  {
    id: 'sch-pmay-g',
    level: 'central',
    eligibilityGroups: ['housing', 'workers'],
    title: {
      en: 'PM Awas Yojana – Gramin (PMAY-G)',
      ta: 'பிரதமர் கிராமப்புற வீட்டுவசதித் திட்டம்',
      hi: 'प्रधानमंत्री आवास योजना – ग्रामीण',
    },
    benefitHighlight: 'House Construction Grant',
    summary: {
      en: 'Financial grant to construct a pucca house with basic amenities for eligible rural households.',
      ta: 'தகுதியுள்ள கிராமப்புற குடும்பங்களுக்கு பாதுகாப்பான வீடு கட்ட நிதி உதவி.',
      hi: 'पात्र ग्रामीण परिवारों को पक्का मकान बनाने के लिए वित्तीय अनुदान।',
    },
    eligibilityCriteria: ['Houseless or living in kutcha house', 'Listed in Gram Sabha priority list'],
    documents: ['Aadhaar Card', 'MGNREGA Job Card', 'Bank Passbook', 'Land Proof'],
    officialUrl: 'https://pmayg.nic.in/',
    officialLabel: 'PMAY-G Portal',
  },
];
