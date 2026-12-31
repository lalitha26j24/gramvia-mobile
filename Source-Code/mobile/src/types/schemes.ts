import { LanguageCode } from './index';

export type SchemeLevel = 'central' | 'tamilnadu';
export type EligibilityGroup = 'all' | 'farmers' | 'women' | 'students' | 'seniors' | 'housing' | 'workers';

export interface GovernmentScheme {
  id: string;
  level: SchemeLevel;
  eligibilityGroups: Exclude<EligibilityGroup, 'all'>[];
  title: Record<LanguageCode, string>;
  benefitHighlight: string;
  summary: Record<LanguageCode, string>;
  eligibilityCriteria: string[];
  documents: string[];
  officialUrl: string;
  officialLabel: string;
}
