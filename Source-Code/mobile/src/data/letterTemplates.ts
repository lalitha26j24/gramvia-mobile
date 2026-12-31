import { LetterTemplate } from '../types/letters';

export const LETTER_TEMPLATES: LetterTemplate[] = [
  {
    id: 'tpl-water-conn',
    kind: 'application',
    title: 'Household Drinking Water Connection',
    defaultRecipient: 'The President / Secretary, Gram Panchayat',
    defaultSubject: 'Application for New Household Drinking Water Tap Connection',
    defaultBody:
      'I respectfully request a new household drinking water tap connection for my residence. I have attached my house tax receipt and Aadhaar copy for verification.',
  },
  {
    id: 'tpl-mgnrega-demand',
    kind: 'application',
    title: 'MGNREGA Work Demand Application',
    defaultRecipient: 'The Gram Panchayat Secretary / BDO',
    defaultSubject: 'Written Demand for Employment under MGNREGA (100 Days)',
    defaultBody:
      'I am a registered Job Card holder in this village and formally request unskilled manual employment under MGNREGA for the next 15 days. Kindly issue a dated receipt.',
  },
  {
    id: 'tpl-streetlight-complaint',
    kind: 'complaint',
    title: 'Non-Working Streetlight Complaint',
    defaultRecipient: 'The President, Gram Panchayat',
    defaultSubject: 'Complaint Regarding Non-Functioning Streetlight',
    defaultBody:
      'The streetlight near our street has not been working for the past several days, causing safety issues at night. Kindly arrange for repair or LED replacement at the earliest.',
  },
  {
    id: 'tpl-drainage-complaint',
    kind: 'complaint',
    title: 'Blocked Drainage / Road Repair Complaint',
    defaultRecipient: 'The Panchayat Secretary / Sanitation Wing',
    defaultSubject: 'Request to Clear Blocked Drainage and Repair Road',
    defaultBody:
      'Drainage water is stagnating on our street and creating unhygienic conditions. I kindly request immediate cleaning and necessary road repair.',
  },
];
