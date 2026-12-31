import { ChatMessage } from '../types/aiChat';
import { LanguageCode } from '../types';
import { GOVERNMENT_SERVICES } from '../data/governmentServices';
import { GOVERNMENT_SCHEMES } from '../data/schemes';
import { PANCHAYAT_GUIDES } from '../data/panchayatGuides';
import { matchesSmartSearch } from '../utils/smartSearch';

export const AI_QUICK_PROMPTS = [
  'How do I apply for Income Certificate?',
  'Which schemes are available for women?',
  'How to get MGNREGA 100-day job card?',
  'Tell me about Gram Sabha rights',
];

/**
 * Generates an intelligent grounded response using GRAMVIA's verified local
 * datasets. Designed to seamlessly swap in the Node.js/Express AI API endpoint
 * once deployed (Phase 18+).
 */
export function generateAssistantReply(query: string, language: LanguageCode): ChatMessage {
  const timestamp = new Date().toLocaleTimeString('en-IN', {
    hour: '2-digit',
    minute: '2-digit',
  });

  const matchedService = GOVERNMENT_SERVICES.find((s) =>
    matchesSmartSearch(query, `${s.title.en} ${s.title.ta} ${s.title.hi} ${s.summary.en} ${s.category}`)
  );

  if (matchedService) {
    return {
      id: `ai-${Date.now()}`,
      role: 'assistant',
      timestamp,
      text: `${matchedService.title[language]}\n\n${matchedService.summary[language]}\n\nOffice: ${matchedService.responsibleOffice}\nVerified Fee: ${matchedService.verifiedFee}\nTimeline: ${matchedService.timeline}`,
      checklist: matchedService.documents,
      references: [{ label: matchedService.officialLabel, url: matchedService.officialUrl }],
    };
  }

  const matchedScheme = GOVERNMENT_SCHEMES.find((sc) =>
    matchesSmartSearch(
      query,
      `${sc.title.en} ${sc.title.ta} ${sc.title.hi} ${sc.summary.en} ${sc.eligibilityGroups.join(' ')}`
    )
  );

  if (matchedScheme) {
    return {
      id: `ai-${Date.now()}`,
      role: 'assistant',
      timestamp,
      text: `${matchedScheme.title[language]} (${matchedScheme.benefitHighlight})\n\n${matchedScheme.summary[language]}\n\nEligibility:\n• ${matchedScheme.eligibilityCriteria.join('\n• ')}`,
      checklist: matchedScheme.documents,
      references: [{ label: matchedScheme.officialLabel, url: matchedScheme.officialUrl }],
    };
  }

  const matchedGuide = PANCHAYAT_GUIDES.find((g) =>
    matchesSmartSearch(query, `${g.title.en} ${g.title.ta} ${g.title.hi} ${g.summary.en} ${g.category}`)
  );

  if (matchedGuide) {
    return {
      id: `ai-${Date.now()}`,
      role: 'assistant',
      timestamp,
      text: `${matchedGuide.title[language]}\n\n${matchedGuide.summary[language]}\n\nAuthority: ${matchedGuide.authority}`,
      checklist: matchedGuide.documents,
      references: [{ label: 'Tamil Nadu Govt Portal', url: 'https://www.tn.gov.in/' }],
    };
  }

  return {
    id: `ai-${Date.now()}`,
    role: 'assistant',
    timestamp,
    text: 'I can help you with Panchayat services, government schemes (Tamil Nadu & Central), required document checklists, and Gram Sabha citizen rights. Try asking about Income Certificate, MGNREGA, Patta, Pension, or Women welfare schemes.',
    references: [
      { label: 'TN e-Sevai Portal', url: 'https://www.tnesevai.tn.gov.in/' },
      { label: 'Tamil Nadu Govt Portal', url: 'https://www.tn.gov.in/' },
    ],
  };
}
