import { StateRegionConfig } from '../types';

export const DEFAULT_REGION_CODE = 'TN';

/**
 * Scalable region registry.
 * Initial launch target is Tamil Nadu (TN), structured so additional
 * Indian states and union territories can be enabled with zero refactor.
 */
export const INDIA_REGIONS: StateRegionConfig[] = [
  {
    code: 'TN',
    name: {
      en: 'Tamil Nadu',
      ta: 'தமிழ்நாடு',
      hi: 'तमिलनाडु',
    },
    defaultLanguage: 'ta',
    supportedLanguages: ['ta', 'en', 'hi'],
    isActive: true,
    localBodyTerm: {
      en: 'Gram Panchayat',
      ta: 'கிராம ஊராட்சி',
      hi: 'ग्राम पंचायत',
    },
  },
  {
    code: 'KA',
    name: {
      en: 'Karnataka',
      ta: 'கர்நாடகா',
      hi: 'कर्नाटक',
    },
    defaultLanguage: 'en',
    supportedLanguages: ['en', 'hi'],
    isActive: false,
    localBodyTerm: {
      en: 'Gram Panchayat',
      ta: 'கிராம ஊராட்சி',
      hi: 'ग्राम पंचायत',
    },
  },
  {
    code: 'KL',
    name: {
      en: 'Kerala',
      ta: 'கேரளா',
      hi: 'केरल',
    },
    defaultLanguage: 'en',
    supportedLanguages: ['en', 'hi'],
    isActive: false,
    localBodyTerm: {
      en: 'Grama Panchayat',
      ta: 'கிராம ஊராட்சி',
      hi: 'ग्राम पंचायत',
    },
  },
];

export function getActiveRegion(code: string = DEFAULT_REGION_CODE): StateRegionConfig {
  return INDIA_REGIONS.find((r) => r.code === code) ?? INDIA_REGIONS[0];
}
