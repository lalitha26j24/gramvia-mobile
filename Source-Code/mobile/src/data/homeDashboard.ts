import { LanguageCode } from '../types';

export interface VillageAnnouncement {
  id: string;
  date: string;
  priority: 'high' | 'normal';
  title: Record<LanguageCode, string>;
  body: Record<LanguageCode, string>;
}

export interface ChecklistItem {
  id: string;
  label: Record<LanguageCode, string>;
}

export interface VillageHighlight {
  id: string;
  metric: string;
  label: Record<LanguageCode, string>;
  icon: string;
}

export const VILLAGE_ANNOUNCEMENTS: VillageAnnouncement[] = [
  {
    id: 'ann-gram-sabha',
    date: 'Jan 26, 2027',
    priority: 'high',
    title: {
      en: 'Gram Sabha Meeting Scheduled',
      ta: 'கிராம சபை கூட்டம் அறிவிப்பு',
      hi: 'ग्राम सभा बैठक की सूचना',
    },
    body: {
      en: 'Annual budget review and water supply plan discussion at the Panchayat Hall at 10:00 AM.',
      ta: 'ஊராட்சி மன்ற அலுவலகத்தில் காலை 10:00 மணிக்கு வரவு-செலவு மற்றும் குடிநீர் திட்ட ஆலோசனை.',
      hi: 'पंचायत भवन में सुबह 10:00 बजे वार्षिक बजट और पेयजल योजना पर चर्चा।',
    },
  },
  {
    id: 'ann-water-maintenance',
    date: 'Jan 03, 2027',
    priority: 'normal',
    title: {
      en: 'Overhead Tank Maintenance',
      ta: 'மேல்நிலை நீர்த்தேக்க தொட்டி பராமரிப்பு',
      hi: 'ओवरहेड टैंक रखरखाव',
    },
    body: {
      en: 'Morning supply will be delayed by 2 hours in Ward 3 and Ward 4 during cleaning.',
      ta: 'சுத்தம் செய்யும் பணியால் வார்டு 3 மற்றும் 4-ல் காலை குடிநீர் விநியோகம் 2 மணி நேரம் தாமதமாகும்.',
      hi: 'सफाई कार्य के कारण वार्ड 3 और 4 में सुबह की पानी आपूर्ति 2 घंटे देरी से होगी।',
    },
  },
];

export const DEFAULT_CHECKLISTS: ChecklistItem[] = [
  {
    id: 'chk-mgnrega',
    label: {
      en: 'Keep Aadhaar & bank passbook ready for MGNREGA job card',
      ta: '100 நாள் வேலை அட்டைக்கு ஆதார் மற்றும் வங்கி புத்தகத்தை தயாராக வைக்கவும்',
      hi: 'मनरेगा जॉब कार्ड के लिए आधार और बैंक पासबुक तैयार रखें',
    },
  },
  {
    id: 'chk-tax',
    label: {
      en: 'Verify half-yearly house tax receipt',
      ta: 'அரையாண்டு வீட்டு வரி ரசீதை சரிபார்க்கவும்',
      hi: 'अर्धवार्षिक गृह कर रसीद सत्यापित करें',
    },
  },
  {
    id: 'chk-sabha',
    label: {
      en: 'Carry Voter ID for the upcoming Gram Sabha',
      ta: 'கிராம சபை கூட்டத்திற்கு வாக்காளர் அடையாள அட்டையை எடுத்துச் செல்லவும்',
      hi: 'आगामी ग्राम सभा के लिए मतदाता पहचान पत्र साथ रखें',
    },
  },
];

export const VILLAGE_HIGHLIGHTS: VillageHighlight[] = [
  {
    id: 'hl-roads',
    metric: '12 km',
    label: { en: 'Roads Maintained', ta: 'பராமரிக்கப்பட்ட சாலைகள்', hi: 'सड़कों का रखरखाव' },
    icon: 'trail-sign-outline',
  },
  {
    id: 'hl-lights',
    metric: '94%',
    label: { en: 'LED Streetlights', ta: 'LED தெருவிளக்குகள்', hi: 'LED स्ट्रीटलाइट' },
    icon: 'bulb-outline',
  },
  {
    id: 'hl-taps',
    metric: '1,240',
    label: { en: 'Household Taps', ta: 'வீட்டு குடிநீர் இணைப்புகள்', hi: 'घरेलू नल कनेक्शन' },
    icon: 'water-outline',
  },
];
