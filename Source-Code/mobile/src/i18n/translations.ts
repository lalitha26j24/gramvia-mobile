import { LanguageCode } from '../types';

export interface TranslationStrings {
  appName: string;
  tagline: string;
  regionLabel: string;
  tabs: {
    home: string;
    services: string;
    aiAssistant: string;
    reportIssues: string;
    myActivity: string;
    profile: string;
  };
  common: {
    language: string;
    theme: string;
    lightMode: string;
    darkMode: string;
    comingSoon: string;
    phase1Badge: string;
  };
  home: {
    greeting: string;
    heroTitle: string;
    heroSubtitle: string;
    quickHighlights: string;
    panchayatUpdates: string;
    schemesHighlight: string;
    citizenRights: string;
  };
  services: {
    title: string;
    subtitle: string;
  };
  aiAssistant: {
    title: string;
    subtitle: string;
  };
  reportIssues: {
    title: string;
    subtitle: string;
  };
  myActivity: {
    title: string;
    subtitle: string;
  };
  profile: {
    title: string;
    subtitle: string;
    region: string;
  };
}

export const translations: Record<LanguageCode, TranslationStrings> = {
  en: {
    appName: 'GRAMVIA',
    tagline: 'Your Village, Your Rights, Your Digital Guide.',
    regionLabel: 'Tamil Nadu, India',
    tabs: {
      home: 'Home',
      services: 'Services',
      aiAssistant: 'AI Guide',
      reportIssues: 'Report',
      myActivity: 'Activity',
      profile: 'Profile',
    },
    common: {
      language: 'Language',
      theme: 'Appearance',
      lightMode: 'Light',
      darkMode: 'Dark',
      comingSoon: 'Full module coming in upcoming phases.',
      phase1Badge: 'Phase 1 • Initialized',
    },
    home: {
      greeting: 'Welcome to GRAMVIA',
      heroTitle: 'Connecting every village citizen to rights & services',
      heroSubtitle: 'Starting with Tamil Nadu Gram Panchayats — built to scale across India.',
      quickHighlights: 'Core Pillars',
      panchayatUpdates: 'Panchayat Services & Village Works',
      schemesHighlight: 'Government Schemes & Eligibility',
      citizenRights: 'Citizen Rights & Gram Sabha Guide',
    },
    services: {
      title: 'Panchayat Services',
      subtitle: 'Access certificates, tax info, water supply, and government schemes.',
    },
    aiAssistant: {
      title: 'GRAMVIA AI Assistant',
      subtitle: 'Ask about schemes, eligibility, and citizen rights in Tamil, English, or Hindi.',
    },
    reportIssues: {
      title: 'Report Village Issues',
      subtitle: 'Submit road, streetlight, water, or sanitation issues to your Panchayat.',
    },
    myActivity: {
      title: 'My Activity',
      subtitle: 'Track your service requests, reported issues, and saved schemes.',
    },
    profile: {
      title: 'Citizen Profile',
      subtitle: 'Manage language, theme, and village region preferences.',
      region: 'Active Region',
    },
  },
  ta: {
    appName: 'கிராம்வியா',
    tagline: 'உங்கள் கிராமம், உங்கள் உரிமைகள், உங்கள் டிஜிட்டல் வழிகாட்டி.',
    regionLabel: 'தமிழ்நாடு, இந்தியா',
    tabs: {
      home: 'முகப்பு',
      services: 'சேவைகள்',
      aiAssistant: 'AI உதவி',
      reportIssues: 'புகார்',
      myActivity: 'செயல்பாடு',
      profile: 'சுயவிவரம்',
    },
    common: {
      language: 'மொழி',
      theme: 'தோற்றம்',
      lightMode: 'ஒளி',
      darkMode: 'இருள்',
      comingSoon: 'முழு தொகுதி அடுத்த கட்டங்களில் வரும்.',
      phase1Badge: 'கட்டம் 1 • தொடங்கப்பட்டது',
    },
    home: {
      greeting: 'கிராம்வியாவிற்கு வரவேற்கிறோம்',
      heroTitle: 'ஒவ்வொரு கிராம மக்களையும் உரிமைகள் மற்றும் சேவைகளுடன் இணைக்கிறோம்',
      heroSubtitle: 'தமிழ்நாடு கிராம ஊராட்சிகளில் தொடக்கம் — இந்தியா முழுவதும் விரிவுபடுத்த வடிவமைக்கப்பட்டது.',
      quickHighlights: 'முக்கிய தூண்கள்',
      panchayatUpdates: 'ஊராட்சி சேவைகள் மற்றும் கிராம வளர்ச்சிப் பணிகள்',
      schemesHighlight: 'அரசு திட்டங்கள் மற்றும் தகுதிகள்',
      citizenRights: 'குடிமக்கள் உரிமைகள் மற்றும் கிராம சபை வழிகாட்டி',
    },
    services: {
      title: 'ஊராட்சி சேவைகள்',
      subtitle: 'சான்றிதழ்கள், வரி தகவல், குடிநீர் மற்றும் அரசு திட்டங்களை அணுகவும்.',
    },
    aiAssistant: {
      title: 'கிராம்வியா AI உதவியாளர்',
      subtitle: 'தமிழ், ஆங்கிலம் அல்லது இந்தியில் திட்டங்கள் மற்றும் உரிமைகள் குறித்து கேளுங்கள்.',
    },
    reportIssues: {
      title: 'கிராம பிரச்சினைகளை புகாரளிக்கவும்',
      subtitle: 'சாலை, தெருவிளக்கு, குடிநீர் அல்லது சுகாதார பிரச்சினைகளை பதிவு செய்யவும்.',
    },
    myActivity: {
      title: 'எனது செயல்பாடு',
      subtitle: 'உங்கள் சேவை கோரிக்கைகள், புகார்கள் மற்றும் சேமித்த திட்டங்களை கண்காணிக்கவும்.',
    },
    profile: {
      title: 'குடிமக்கள் சுயவிவரம்',
      subtitle: 'மொழி, தோற்றம் மற்றும் கிராம பகுதியை நிர்வகிக்கவும்.',
      region: 'செயலில் உள்ள பகுதி',
    },
  },
  hi: {
    appName: 'ग्रामविया',
    tagline: 'आपका गाँव, आपके अधिकार, आपका डिजिटल मार्गदर्शक।',
    regionLabel: 'तमिलनाडु, भारत',
    tabs: {
      home: 'होम',
      services: 'सेवाएँ',
      aiAssistant: 'AI सहायक',
      reportIssues: 'शिकायत',
      myActivity: 'गतिविधि',
      profile: 'प्रोफ़ाइल',
    },
    common: {
      language: 'भाषा',
      theme: 'थीम',
      lightMode: 'लाइट',
      darkMode: 'डार्क',
      comingSoon: 'पूर्ण मॉड्यूल आगामी चरणों में उपलब्ध होगा।',
      phase1Badge: 'चरण 1 • प्रारंभ',
    },
    home: {
      greeting: 'ग्रामविया में आपका स्वागत है',
      heroTitle: 'हर ग्रामीण नागरिक को अधिकारों और सेवाओं से जोड़ना',
      heroSubtitle: 'तमिलनाडु ग्राम पंचायतों से शुरुआत — पूरे भारत में विस्तार के लिए निर्मित।',
      quickHighlights: 'मुख्य स्तंभ',
      panchayatUpdates: 'पंचायत सेवाएँ और ग्राम विकास कार्य',
      schemesHighlight: 'सरकारी योजनाएँ और पात्रता',
      citizenRights: 'नागरिक अधिकार और ग्राम सभा मार्गदर्शिका',
    },
    services: {
      title: 'पंचायत सेवाएँ',
      subtitle: 'प्रमाण पत्र, कर जानकारी, जल आपूर्ति और सरकारी योजनाओं तक पहुँच।',
    },
    aiAssistant: {
      title: 'ग्रामविया AI सहायक',
      subtitle: 'तमिल, अंग्रेज़ी या हिंदी में योजनाओं और नागरिक अधिकारों के बारे में पूछें।',
    },
    reportIssues: {
      title: 'ग्राम समस्याएँ दर्ज करें',
      subtitle: 'सड़क, स्ट्रीटलाइट, पानी या स्वच्छता से जुड़ी समस्याएँ रिपोर्ट करें।',
    },
    myActivity: {
      title: 'मेरी गतिविधि',
      subtitle: 'अपने अनुरोधों, रिपोर्ट की गई समस्याओं और सहेजी गई योजनाओं को ट्रैक करें।',
    },
    profile: {
      title: 'नागरिक प्रोफ़ाइल',
      subtitle: 'भाषा, थीम और अपने ग्राम क्षेत्र को प्रबंधित करें।',
      region: 'सक्रिय क्षेत्र',
    },
  },
};
