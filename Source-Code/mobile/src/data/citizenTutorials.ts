import { CitizenTutorial } from '../types/citizenTutorials';

export const CITIZEN_TUTORIALS: CitizenTutorial[] = [
  {
    id: 'tut-certificate-apply',
    title: {
      en: 'How to Apply for an Income or Community Certificate',
      ta: 'வருமானம் அல்லது சாதிச் சான்றிதழ் விண்ணப்பிப்பது எப்படி',
      hi: 'आय या जाति प्रमाण पत्र के लिए आवेदन कैसे करें',
    },
    applicationExplanation: {
      en: 'This application verifies your household details through the Village Administrative Officer (VAO) and Revenue Inspector before the Tahsildar issues a QR-signed digital certificate.',
      ta: 'VAO மற்றும் வருவாய் ஆய்வாளர் சரிபார்ப்பிற்குப் பிறகு தாசில்தார் QR கையொப்பமிட்ட சான்றிதழை வழங்குகிறார்.',
      hi: 'VAO और राजस्व निरीक्षक के सत्यापन के बाद तहसीलदार QR-हस्ताक्षरित डिजिटल प्रमाण पत्र जारी करते हैं।',
    },
    steps: [
      { title: 'Register on TN e-Sevai', explanation: 'Create a citizen login using your mobile number and Aadhaar-linked details.' },
      { title: 'Upload clear scans', explanation: 'Upload legible PDF/JPG copies of Ration Card, Aadhaar, and supporting certificates.' },
      { title: 'Pay the official fee', explanation: 'Pay ₹60 online or at an authorized e-Sevai center and save the acknowledgement number.' },
      { title: 'Track & download', explanation: 'Check status weekly and download the signed certificate directly from the portal.' },
    ],
    realLifeExample: {
      scenario: 'Kavitha from Madurai needed an Income Certificate for her daughter’s college scholarship before the deadline.',
      outcome: 'She uploaded clear scans at her village e-Sevai center, saved the application ID, and received the approved certificate in 9 working days without middlemen.',
    },
    commonMistakes: [
      'Uploading blurry or cropped photos of the Ration Card',
      'Entering a name spelling that does not match Aadhaar',
      'Forgetting to keep the acknowledgement receipt/SMS',
    ],
    faqs: [
      { question: 'Is an agent required to apply?', answer: 'No. You can apply directly online or at any authorized TN e-Sevai center for the official fee of ₹60.' },
      { question: 'How long is an Income Certificate valid?', answer: 'Typically valid for 1 year from the date of issue.' },
    ],
  },
  {
    id: 'tut-mgnrega-work',
    title: {
      en: 'How to Demand Work Under MGNREGA (100 Days)',
      ta: '100 நாள் வேலைத் திட்டத்தில் வேலை கோருவது எப்படி',
      hi: 'मनरेगा (100 दिन) के तहत काम कैसे माँगें',
    },
    applicationExplanation: {
      en: 'Under MGNREGA, every registered rural household has a legal right to demand up to 100 days of unskilled manual work per financial year.',
      ta: 'பதிவு செய்யப்பட்ட ஒவ்வொரு கிராமப்புற குடும்பமும் ஆண்டுக்கு 100 நாட்கள் வேலை கோரும் சட்ட உரிமை உள்ளது.',
      hi: 'हर पंजीकृत ग्रामीण परिवार को प्रति वित्तीय वर्ष 100 दिनों तक का काम माँगने का कानूनी अधिकार है।',
    },
    steps: [
      { title: 'Get your free Job Card', explanation: 'Apply with Aadhaar, Ration Card, and bank passbook at the Gram Panchayat office.' },
      { title: 'Submit written work demand', explanation: 'Specify the dates you want to work and obtain a dated acknowledgement receipt.' },
      { title: 'Check attendance & muster roll', explanation: 'Ensure your daily attendance is recorded accurately at the worksite.' },
      { title: 'Verify bank credit', explanation: 'Wages must be credited directly to your bank account within 15 days.' },
    ],
    realLifeExample: {
      scenario: 'Murugan and 8 neighbors in Thanjavur submitted a dated written demand for canal desilting work.',
      outcome: 'Work was allotted within 12 days and wages were credited directly to their bank accounts with zero deductions.',
    },
    commonMistakes: [
      'Not collecting a dated receipt when requesting work',
      'Leaving the bank account unlinked with Aadhaar/NPCI',
      'Handing the Job Card permanently to someone else',
    ],
    faqs: [
      { question: 'What if work is not provided within 15 days?', answer: 'You are legally entitled to an unemployment allowance as per the Act.' },
      { question: 'Is there any fee for a Job Card?', answer: 'No, the Job Card is completely free.' },
    ],
  },
  {
    id: 'tut-gram-sabha',
    title: {
      en: 'How to Raise an Issue at the Gram Sabha',
      ta: 'கிராம சபையில் பிரச்சினையை எழுப்புவது எப்படி',
      hi: 'ग्राम सभा में मुद्दा कैसे उठाएँ',
    },
    applicationExplanation: {
      en: 'The Gram Sabha is the village assembly of all registered voters. Resolutions passed here guide Panchayat budgets, roads, water, and welfare priorities.',
      ta: 'கிராம சபை என்பது அனைத்து வாக்காளர்களின் பொதுக்குழு. இங்கு எடுக்கப்படும் தீர்மானங்கள் ஊராட்சி வளர்ச்சியை வழிநடத்துகின்றன.',
      hi: 'ग्राम सभा सभी मतदाताओं की सभा है। यहाँ पारित प्रस्ताव पंचायत के बजट और विकास कार्यों की दिशा तय करते हैं।',
    },
    steps: [
      { title: 'Check meeting date', explanation: 'Look for announcements in GRAMVIA or at the Panchayat notice board.' },
      { title: 'Prepare your point', explanation: 'Note the exact ward, street name, and issue (e.g., broken handpump or dark road).' },
      { title: 'Request resolution entry', explanation: 'Ask the Panchayat Secretary to record your issue and decision in the official minutes.' },
    ],
    realLifeExample: {
      scenario: 'Residents of Ward 4 raised frequent streetlight outages during the Republic Day Gram Sabha.',
      outcome: 'A resolution was recorded and 12 LED streetlights were installed the following month.',
    },
    commonMistakes: [
      'Raising issues verbally without requesting them in the official minutes',
      'Missing the meeting quorum time',
    ],
    faqs: [
      { question: 'Who can attend Gram Sabha?', answer: 'Every adult resident whose name is on the village voter list.' },
    ],
  },
];
