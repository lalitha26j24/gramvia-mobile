/**
 * Bilingual Tamil / English / transliterated synonym groups for GRAMVIA search.
 * Enables queries like "water" <-> "குடிநீர்" <-> "thanneer" <-> "tap",
 * "pension" <-> "ஓய்வூதியம்" <-> "old age", etc.
 */
export const SEARCH_SYNONYMS: string[][] = [
  ['water', 'drinking water', 'tap', 'pipe', 'குடிநீர்', 'தண்ணீர்', 'thanneer', 'twad'],
  ['tax', 'house tax', 'property tax', 'வரி', 'வீட்டு வரி', 'சொத்து வரி', 'vari'],
  ['birth', 'death', 'certificate', 'பிறப்பு', 'இறப்பு', 'சான்றிதழ்', 'esevai'],
  ['income', 'salary', 'வருமானம்', 'வருமானச் சான்றிதழ்', 'varumanam'],
  ['community', 'caste', 'சாதி', 'சாதிச் சான்றிதழ்', 'jathi'],
  ['patta', 'chitta', 'land', 'பட்டா', 'சிட்டா', 'நிலம்', 'ec'],
  ['mgnrega', '100 days', 'job card', 'employment', '100 நாள்', 'வேலை', 'nrega'],
  ['pension', 'old age', 'senior', 'oap', 'ஓய்வூதியம்', 'முதியோர்', 'welfare'],
  ['housing', 'house', 'pmay', 'வீடு', 'வீட்டுவசதி', 'veedu'],
  ['sanitation', 'waste', 'garbage', 'drain', 'toilet', 'சுகாதாரம்', 'குப்பை', 'வடிகால்'],
  ['electricity', 'power', 'eb', 'tangedco', 'current', 'மின்சாரம்', 'கரண்ட்'],
  ['gram sabha', 'meeting', 'rights', 'கிராம சபை', 'உரிமை', 'sabha'],
];

export const SEARCH_SUGGESTIONS = [
  'Birth Certificate',
  'Property Tax',
  'குடிநீர்',
  'MGNREGA',
  'Patta',
  'Pension',
  'PMAY',
  'Gram Sabha',
];

export function expandQueryTerms(query: string): string[] {
  const normalized = query.trim().toLowerCase();
  if (!normalized) return [];
  const terms = new Set<string>([normalized]);
  for (const group of SEARCH_SYNONYMS) {
    if (group.some((item) => item.toLowerCase().includes(normalized) || normalized.includes(item.toLowerCase()))) {
      group.forEach((item) => terms.add(item.toLowerCase()));
    }
  }
  return Array.from(terms);
}
