import { LanguageCode } from './index';

export type GuideCategory =
  | 'certificates'
  | 'tax'
  | 'water'
  | 'sanitation'
  | 'mgnrega'
  | 'welfare'
  | 'responsibilities';

export interface PanchayatGuide {
  id: string;
  category: GuideCategory;
  regionCode: string;
  verified: boolean;
  lastUpdated: string;
  title: Record<LanguageCode, string>;
  summary: Record<LanguageCode, string>;
  documents: string[];
  steps: string[];
  timeline: string;
  authority: string;
}
