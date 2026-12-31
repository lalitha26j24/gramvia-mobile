import { ReadinessQuestionnaire } from '../types/readiness';

export const READINESS_CHECKLISTS: ReadinessQuestionnaire[] = [
  {
    id: 'ready-income',
    serviceTitle: {
      en: 'Income Certificate',
      ta: 'வருமானச் சான்றிதழ்',
      hi: 'आय प्रमाण पत्र',
    },
    eligibilityQuestion: 'Are all earning members of your household listed on the Ration Card?',
    documents: [
      { id: 'inc-aadhaar', label: 'Aadhaar Card (Applicant)', required: true },
      { id: 'inc-ration', label: 'Ration Card / Smart Card', required: true },
      { id: 'inc-photo', label: 'Recent Passport Size Photo', required: true },
      { id: 'inc-self', label: 'Self-Declaration / Salary Slip', required: true },
      { id: 'inc-prev', label: 'Previous Income Certificate (if renewal)', required: false },
    ],
  },
  {
    id: 'ready-mgnrega',
    serviceTitle: {
      en: 'MGNREGA Job Card',
      ta: '100 நாள் வேலை அட்டை',
      hi: 'मनरेगा जॉब कार्ड',
    },
    eligibilityQuestion: 'Are adult members willing to take up unskilled manual work in your village?',
    documents: [
      { id: 'mg-aadhaar', label: 'Aadhaar Card (all adult workers)', required: true },
      { id: 'mg-ration', label: 'Ration Card / Address Proof', required: true },
      { id: 'mg-bank', label: 'Aadhaar-linked Bank Passbook', required: true },
      { id: 'mg-photo', label: 'Passport Size Photos', required: true },
    ],
  },
  {
    id: 'ready-oap',
    serviceTitle: {
      en: 'Old Age Pension (OAP)',
      ta: 'முதியோர் ஓய்வூதியம்',
      hi: 'वृद्धावस्था पेंशन',
    },
    eligibilityQuestion: 'Is the applicant aged 60 years or above with no regular income source?',
    documents: [
      { id: 'oap-aadhaar', label: 'Aadhaar Card', required: true },
      { id: 'oap-age', label: 'Age Proof (Voter ID / Birth record)', required: true },
      { id: 'oap-bank', label: 'Bank Passbook Copy', required: true },
      { id: 'oap-ration', label: 'Ration Card Copy', required: true },
      { id: 'oap-photo', label: 'Passport Size Photo', required: true },
    ],
  },
];
