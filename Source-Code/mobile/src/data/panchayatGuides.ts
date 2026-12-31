import { GuideCategory, PanchayatGuide } from '../types/guides';
import { LanguageCode } from '../types';

export const GUIDE_CATEGORIES: {
  id: GuideCategory | 'all';
  label: Record<LanguageCode, string>;
  icon: string;
}[] = [
  { id: 'all', label: { en: 'All', ta: 'அனைத்தும்', hi: 'सभी' }, icon: 'apps-outline' },
  { id: 'certificates', label: { en: 'Certificates', ta: 'சான்றிதழ்கள்', hi: 'प्रमाण पत्र' }, icon: 'document-text-outline' },
  { id: 'tax', label: { en: 'Property Tax', ta: 'சொத்து வரி', hi: 'संपत्ति कर' }, icon: 'cash-outline' },
  { id: 'water', label: { en: 'Water', ta: 'குடிநீர்', hi: 'जल' }, icon: 'water-outline' },
  { id: 'sanitation', label: { en: 'Sanitation', ta: 'சுகாதாரம்', hi: 'स्वच्छता' }, icon: 'leaf-outline' },
  { id: 'mgnrega', label: { en: 'MGNREGA', ta: '100 நாள் வேலை', hi: 'मनरेगा' }, icon: 'hammer-outline' },
  { id: 'welfare', label: { en: 'Welfare', ta: 'நலத்திட்டங்கள்', hi: 'कल्याण' }, icon: 'heart-outline' },
  { id: 'responsibilities', label: { en: 'Rights & Duties', ta: 'உரிமைகள்', hi: 'अधिकार' }, icon: 'shield-checkmark-outline' },
];

export const PANCHAYAT_GUIDES: PanchayatGuide[] = [
  {
    id: 'guide-birth-death-cert',
    category: 'certificates',
    regionCode: 'TN',
    verified: true,
    lastUpdated: '2026-12',
    title: {
      en: 'Birth & Death Certificates',
      ta: 'பிறப்பு மற்றும் இறப்பு சான்றிதழ்கள்',
      hi: 'जन्म और मृत्यु प्रमाण पत्र',
    },
    summary: {
      en: 'How to register and download official birth/death certificates via your Gram Panchayat or TN e-Sevai.',
      ta: 'கிராம ஊராட்சி அல்லது தமிழ்நாடு இ-சேவை மூலம் பிறப்பு/இறப்பு சான்றிதழ் பெறுவது எப்படி.',
      hi: 'ग्राम पंचायत या ई-सेवा के माध्यम से जन्म और मृत्यु प्रमाण पत्र प्राप्त करने की प्रक्रिया।',
    },
    documents: ['Hospital discharge/death slip', 'Parents/Applicant Aadhaar', 'Address proof (Ration card)'],
    steps: [
      'Register the event within 21 days at the Gram Panchayat office or online portal.',
      'Submit hospital record and identity proof for verification.',
      'Collect the signed digital certificate from e-Sevai or download via QR verification.',
    ],
    timeline: '7–14 working days',
    authority: 'Village Panchayat Secretary / Registrar',
  },
  {
    id: 'guide-property-tax',
    category: 'tax',
    regionCode: 'TN',
    verified: true,
    lastUpdated: '2026-12',
    title: {
      en: 'House & Property Tax Payment',
      ta: 'வீட்டு வரி மற்றும் சொத்து வரி',
      hi: 'गृह और संपत्ति कर भुगतान',
    },
    summary: {
      en: 'Assessment, half-yearly payment, and official receipt tracking for village properties.',
      ta: 'கிராம சொத்துகளுக்கான வரி மதிப்பீடு, அரையாண்டு கட்டணம் மற்றும் ரசீது.',
      hi: 'ग्रामीण संपत्तियों के लिए कर मूल्यांकन, भुगतान और रसीद ट्रैकिंग।',
    },
    documents: ['Previous tax receipt', 'Patta / Ownership document', 'Assessment number'],
    steps: [
      'Locate your property assessment number on your previous receipt.',
      'Pay online via the Tamil Nadu Rural Development portal or at the Panchayat office.',
      'Always collect a stamped/digital receipt for your records.',
    ],
    timeline: 'Instant online / Same day offline',
    authority: 'Gram Panchayat President & Secretary',
  },
  {
    id: 'guide-water-supply',
    category: 'water',
    regionCode: 'TN',
    verified: true,
    lastUpdated: '2026-12',
    title: {
      en: 'Drinking Water Connection & Complaints',
      ta: 'குடிநீர் இணைப்பு மற்றும் புகார்கள்',
      hi: 'पेयजल कनेक्शन और शिकायतें',
    },
    summary: {
      en: 'Apply for a new household tap connection or report leaks, low pressure, and quality issues.',
      ta: 'புதிய குடிநீர் குழாய் இணைப்பு அல்லது கசிவு/தரப் புகார்களை பதிவு செய்ய.',
      hi: 'नए नल कनेक्शन के लिए आवेदन करें या पानी की समस्या की शिकायत करें।',
    },
    documents: ['House tax receipt', 'Aadhaar card', 'Ration card copy'],
    steps: [
      'Submit the household tap application at the Panchayat office.',
      'Pay the prescribed connection deposit and obtain a receipt.',
      'For leaks or irregular supply, log an issue in the Report tab with location.',
    ],
    timeline: '15–30 days for new connection',
    authority: 'TWAD / Gram Panchayat Water Committee',
  },
  {
    id: 'guide-sanitation',
    category: 'sanitation',
    regionCode: 'TN',
    verified: true,
    lastUpdated: '2026-12',
    title: {
      en: 'Sanitation & Solid Waste Management',
      ta: 'சுகாதாரம் மற்றும் திடக்கழிவு மேலாண்மை',
      hi: 'स्वच्छता और ठोस अपशिष्ट प्रबंधन',
    },
    summary: {
      en: 'Door-to-door waste collection, drainage maintenance, and Swachh Bharat toilet support.',
      ta: 'வீடுதோறும் குப்பை சேகரிப்பு, வடிகால் பராமரிப்பு மற்றும் கழிப்பறை உதவி.',
      hi: 'डोर-टू-डोर कचरा संग्रहण, नाली रखरखाव और स्वच्छ भारत सहायता।',
    },
    documents: ['Ration card / Address proof', 'Bank passbook (for subsidy)'],
    steps: [
      'Separate wet and dry waste daily for Panchayat sanitation workers.',
      'Request blocked drain cleaning directly through your ward member or GRAMVIA.',
      'Eligible households can apply for individual toilet construction grants.',
    ],
    timeline: '2–5 days for cleanup requests',
    authority: 'Village Panchayat Sanitation Wing',
  },
  {
    id: 'guide-mgnrega',
    category: 'mgnrega',
    regionCode: 'TN',
    verified: true,
    lastUpdated: '2026-12',
    title: {
      en: 'MGNREGA 100-Day Employment Scheme',
      ta: '100 நாள் வேலை வாய்ப்புத் திட்டம் (MGNREGA)',
      hi: 'मनरेगा 100 दिन रोजगार गारंटी योजना',
    },
    summary: {
      en: 'Guaranteed 100 days of wage employment per year for rural households with direct bank payment.',
      ta: 'கிராமப்புற குடும்பங்களுக்கு ஆண்டுக்கு 100 நாட்கள் உறுதிசெய்யப்பட்ட வேலை வாய்ப்பு.',
      hi: 'ग्रामीण परिवारों को प्रति वर्ष 100 दिनों का गारंटीकृत रोजगार और सीधा बैंक भुगतान।',
    },
    documents: ['Aadhaar card', 'Ration card', 'Bank passbook', 'Passport photos'],
    steps: [
      'Apply for a Job Card at your Gram Panchayat office (free of cost).',
      'Submit a written work demand and receive a dated receipt.',
      'Wages are credited directly to your bank account within 15 days of work.',
    ],
    timeline: '15 days for job card / wage credit',
    authority: 'Block Development Officer (BDO) / Panchayat',
  },
  {
    id: 'guide-welfare-schemes',
    category: 'welfare',
    regionCode: 'TN',
    verified: true,
    lastUpdated: '2026-12',
    title: {
      en: 'Welfare Schemes & Pensions',
      ta: 'அரசு நலத்திட்டங்கள் மற்றும் ஓய்வூதியம்',
      hi: 'कल्याणकारी योजनाएँ और पेंशन',
    },
    summary: {
      en: 'Old-age pension, widow support, housing aid (PMAY-G), and Kalaignar Magalir Urimai guidelines.',
      ta: 'முதியோர் ஓய்வூதியம், வீடு கட்டும் உதவி மற்றும் மகளிர் உரிமைத் திட்ட வழிகாட்டி.',
      hi: 'वृद्धावस्था पेंशन, आवास सहायता और महिला कल्याण योजनाओं की जानकारी।',
    },
    documents: ['Aadhaar card', 'Ration card', 'Income/Age certificate', 'Bank passbook'],
    steps: [
      'Check eligibility criteria for your household category.',
      'Apply at the nearest e-Sevai center or Village Administrative Office (VAO).',
      'Track approval status using your acknowledgement number.',
    ],
    timeline: '30–45 days',
    authority: 'Social Welfare / Revenue Department',
  },
  {
    id: 'guide-responsibilities',
    category: 'responsibilities',
    regionCode: 'TN',
    verified: true,
    lastUpdated: '2026-12',
    title: {
      en: 'Panchayat Responsibilities & Gram Sabha Rights',
      ta: 'ஊராட்சி பொறுப்புகள் மற்றும் கிராம சபை உரிமைகள்',
      hi: 'पंचायत की जिम्मेदारियाँ और ग्राम सभा अधिकार',
    },
    summary: {
      en: 'Know your right to attend Gram Sabha meetings, inspect budgets, and question public works.',
      ta: 'கிராம சபை கூட்டங்களில் பங்கேற்கவும், வரவு செலவுகளை அறியவும் உள்ள உரிமைகள்.',
      hi: 'ग्राम सभा बैठकों में भाग लेने, बजट देखने और सार्वजनिक कार्यों पर प्रश्न पूछने के अधिकार।',
    },
    documents: ['Voter ID (for Gram Sabha voting)', 'Ration card'],
    steps: [
      'Attend Gram Sabha meetings held on Republic Day, Labour Day, Independence Day, Gandhi Jayanti, and special dates.',
      'Review approved village development budgets and contractor lists.',
      'Raise resolutions for urgent road, water, or streetlight needs.',
    ],
    timeline: 'Ongoing civic right',
    authority: 'Gram Sabha / Rural Development Dept',
  },
];
