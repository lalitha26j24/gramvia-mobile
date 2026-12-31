import { GovServiceCategory, GovernmentService } from '../types/governmentServices';
import { LanguageCode } from '../types';

export const GOV_SERVICE_CATEGORIES: {
  id: GovServiceCategory | 'all';
  label: Record<LanguageCode, string>;
}[] = [
  { id: 'all', label: { en: 'All', ta: 'அனைத்தும்', hi: 'सभी' } },
  { id: 'certificates', label: { en: 'Certificates', ta: 'சான்றிதழ்கள்', hi: 'प्रमाण पत्र' } },
  { id: 'revenue', label: { en: 'Revenue', ta: 'வருவாய்', hi: 'राजस्व' } },
  { id: 'welfare', label: { en: 'Welfare', ta: 'நலத்திட்டம்', hi: 'कल्याण' } },
  { id: 'housing', label: { en: 'Housing', ta: 'வீட்டுவசதி', hi: 'आवास' } },
  { id: 'rural', label: { en: 'Rural Works', ta: 'ஊரக வளர்ச்சி', hi: 'ग्रामीण कार्य' } },
  { id: 'utilities', label: { en: 'Utilities', ta: 'சேவைகள்', hi: 'सुविधाएँ' } },
];

export const GOVERNMENT_SERVICES: GovernmentService[] = [
  {
    id: 'srv-community-cert',
    category: 'certificates',
    regionCode: 'TN',
    verified: true,
    title: {
      en: 'Community Certificate',
      ta: 'சாதிச் சான்றிதழ்',
      hi: 'जाति प्रमाण पत्र',
    },
    summary: {
      en: 'Official certificate for education, scholarships, and government employment benefits.',
      ta: 'கல்வி, உதவித்தொகை மற்றும் அரசு வேலைவாய்ப்புக்கான அதிகாரப்பூர்வ சான்றிதழ்.',
      hi: 'शिक्षा, छात्रवृत्ति और सरकारी रोजगार लाभों के लिए आधिकारिक प्रमाण पत्र।',
    },
    eligibility: [
      'Resident of Tamil Nadu with valid address proof',
      'Parent or sibling community record for verification',
    ],
    documents: ['Applicant Photo', 'Aadhaar Card', 'Ration Card', 'Parent Community Certificate'],
    procedure: [
      'Apply online through TN e-Sevai or visit your nearest e-Sevai center.',
      'VAO and Revenue Inspector verify supporting documents.',
      'Download the digitally signed certificate once approved by Tahsildar.',
    ],
    responsibleOffice: 'Taluk Office / Tahsildar',
    verifiedFee: '₹60 (e-Sevai service fee)',
    timeline: '15 working days',
    officialUrl: 'https://www.tnesevai.tn.gov.in/',
    officialLabel: 'TN e-Sevai Portal',
  },
  {
    id: 'srv-income-cert',
    category: 'revenue',
    regionCode: 'TN',
    verified: true,
    title: {
      en: 'Income Certificate',
      ta: 'வருமானச் சான்றிதழ்',
      hi: 'आय प्रमाण पत्र',
    },
    summary: {
      en: 'Proof of annual family income required for welfare schemes, loans, and scholarships.',
      ta: 'நலத்திட்டங்கள், கடன் மற்றும் உதவித்தொகைக்கான குடும்ப ஆண்டு வருமானச் சான்று.',
      hi: 'कल्याणकारी योजनाओं, ऋण और छात्रवृत्ति के लिए वार्षिक पारिवारिक आय का प्रमाण।',
    },
    eligibility: [
      'Permanent resident of the village/taluk',
      'All earning members of the household must be declared',
    ],
    documents: ['Aadhaar Card', 'Ration Card', 'Salary slip / Self-declaration', 'Passport photo'],
    procedure: [
      'Submit application on TN e-Sevai portal.',
      'Upload self-declaration and address proof.',
      'VAO/RI field verification followed by Tahsildar approval.',
    ],
    responsibleOffice: 'Village Administrative Officer (VAO) / Tahsildar',
    verifiedFee: '₹60 (e-Sevai service fee)',
    timeline: '7–15 working days',
    officialUrl: 'https://www.tnesevai.tn.gov.in/',
    officialLabel: 'TN e-Sevai Portal',
  },
  {
    id: 'srv-patta-transfer',
    category: 'revenue',
    regionCode: 'TN',
    verified: true,
    title: {
      en: 'Patta / Chitta View & Transfer',
      ta: 'பட்டா / சிட்டா பார்வை மற்றும் பெயர் மாற்றம்',
      hi: 'पट्टा / चिट्टा देखें और हस्तांतरण',
    },
    summary: {
      en: 'Verify land ownership records or apply for Patta transfer after property registration.',
      ta: 'நில உரிமை ஆவணங்களை சரிபார்க்க அல்லது பட்டா பெயர் மாற்றத்திற்கு விண்ணப்பிக்க.',
      hi: 'भूमि स्वामित्व रिकॉर्ड सत्यापित करें या संपत्ति पंजीकरण के बाद पट्टा हस्तांतरण करें।',
    },
    eligibility: [
      'Registered land owner or legal heir with valid sale/settlement deed',
    ],
    documents: ['Sale Deed / Gift Deed', 'Encumbrance Certificate (EC)', 'Previous Patta copy', 'Aadhaar'],
    procedure: [
      'View current Patta/Chitta free on the TN e-Services Land Records portal.',
      'For name transfer, submit application via e-Sevai with deed details.',
      'Surveyor/Tahsildar updates the land record after verification.',
    ],
    responsibleOffice: 'Taluk Land Records / Tahsildar',
    verifiedFee: 'Free (View) / ₹60–₹100 (Transfer)',
    timeline: '15–30 working days',
    officialUrl: 'https://eservices.tn.gov.in/',
    officialLabel: 'TN Land Records Portal',
  },
  {
    id: 'srv-old-age-pension',
    category: 'welfare',
    regionCode: 'TN',
    verified: true,
    title: {
      en: 'Old Age Pension (OAP)',
      ta: 'முதியோர் ஓய்வூதியம்',
      hi: 'वृद्धावस्था पेंशन',
    },
    summary: {
      en: 'Monthly financial assistance for eligible senior citizens under the Social Security Scheme.',
      ta: 'தகுதியுள்ள மூத்த குடிமக்களுக்கு மாதாந்திர நிதி உதவித் திட்டம்.',
      hi: 'सामाजिक सुरक्षा योजना के तहत पात्र वरिष्ठ नागरिकों के लिए मासिक वित्तीय सहायता।',
    },
    eligibility: [
      'Age 60 years and above',
      'Destitute / no regular income or family support as per scheme norms',
    ],
    documents: ['Aadhaar Card', 'Age Proof', 'Bank Passbook', 'Ration Card', 'Passport Photo'],
    procedure: [
      'Apply at the nearest e-Sevai center or Taluk Social Security office.',
      'Revenue Inspector conducts field verification.',
      'Monthly pension is credited directly to your bank account.',
    ],
    responsibleOffice: 'Special Tahsildar (Social Security Scheme)',
    verifiedFee: 'Free (Govt Scheme)',
    timeline: '30–45 days',
    officialUrl: 'https://www.tn.gov.in/',
    officialLabel: 'Tamil Nadu Govt Portal',
  },
  {
    id: 'srv-pmay-housing',
    category: 'housing',
    regionCode: 'TN',
    verified: true,
    title: {
      en: 'Rural Housing Assistance (PMAY-G)',
      ta: 'ஊரக வீட்டுவசதி உதவி (PMAY-G)',
      hi: 'ग्रामीण आवास सहायता (PMAY-G)',
    },
    summary: {
      en: 'Financial grant for eligible rural families to build safe, pucca houses.',
      ta: 'தகுதியுள்ள கிராமப்புற குடும்பங்கள் பாதுகாப்பான வீடு கட்ட நிதி உதவி.',
      hi: 'पात्र ग्रामीण परिवारों को पक्का घर बनाने के लिए वित्तीय सहायता।',
    },
    eligibility: [
      'Houseless or living in kutcha/dilapidated houses',
      'Included in SECC / Gram Sabha priority list',
    ],
    documents: ['Aadhaar Card', 'Job Card (MGNREGA)', 'Bank Passbook', 'Land/Patta proof'],
    procedure: [
      'Verify inclusion in the Gram Sabha priority housing list.',
      'Submit Aadhaar-linked bank details to the Block Development Office.',
      'Installments are released in stages based on geo-tagged construction photos.',
    ],
    responsibleOffice: 'Block Development Officer (BDO)',
    verifiedFee: 'Free (Direct Benefit Transfer)',
    timeline: 'Stage-wise disbursement',
    officialUrl: 'https://pmayg.nic.in/',
    officialLabel: 'PMAY-G Official Portal',
  },
  {
    id: 'srv-mgnrega-card',
    category: 'rural',
    regionCode: 'TN',
    verified: true,
    title: {
      en: 'MGNREGA Job Card Registration',
      ta: '100 நாள் வேலை அட்டை பதிவு',
      hi: 'मनरेगा जॉब कार्ड पंजीकरण',
    },
    summary: {
      en: 'Free household job card enabling up to 100 days of guaranteed wage employment.',
      ta: 'ஆண்டுக்கு 100 நாட்கள் வேலை வாய்ப்பு பெற இலவச குடும்ப வேலை அட்டை.',
      hi: 'प्रति वर्ष 100 दिनों के गारंटीकृत रोजगार के लिए निःशुल्क जॉब कार्ड।',
    },
    eligibility: [
      'Adult members of a rural household willing to do unskilled manual work',
    ],
    documents: ['Aadhaar Card', 'Ration Card', 'Bank Passbook', 'Passport Photos'],
    procedure: [
      'Submit household member details at the Gram Panchayat office.',
      'Verification is completed by the Panchayat Secretary.',
      'Receive your free Job Card and demand work in writing whenever needed.',
    ],
    responsibleOffice: 'Gram Panchayat / BDO',
    verifiedFee: 'Free (₹0)',
    timeline: '15 days',
    officialUrl: 'https://nrega.nic.in/',
    officialLabel: 'MGNREGA Official Portal',
  },
  {
    id: 'srv-eb-bill',
    category: 'utilities',
    regionCode: 'TN',
    verified: true,
    title: {
      en: 'Electricity (TANGEDCO) Connection & Bill',
      ta: 'மின்சாரம் (TANGEDCO) இணைப்பு மற்றும் கட்டணம்',
      hi: 'बिजली (TANGEDCO) कनेक्शन और बिल',
    },
    summary: {
      en: 'Check domestic electricity bills, apply for new connections, or report outages.',
      ta: 'வீட்டு மின் கட்டணம் செலுத்த, புதிய இணைப்பு பெற அல்லது மின்தடையை தெரிவிக்க.',
      hi: 'घरेलू बिजली बिल जांचें, नए कनेक्शन के लिए आवेदन करें या कटौती की सूचना दें।',
    },
    eligibility: [
      'Property owner or authorized tenant with valid address proof',
    ],
    documents: ['Property tax receipt / Patta', 'Aadhaar Card', 'Consumer Service Number'],
    procedure: [
      'Visit the TANGEDCO portal or mobile service with your consumer number.',
      'Pay bills online and download digital receipts.',
      'Track new service connection requests via the acknowledgement ID.',
    ],
    responsibleOffice: 'TANGEDCO Assistant Engineer Office',
    verifiedFee: 'As per tariff / ₹50–₹500 app fee',
    timeline: '7–15 days (new connection)',
    officialUrl: 'https://www.tangedco.org/',
    officialLabel: 'TANGEDCO Official Portal',
  },
];
