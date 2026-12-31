import { LanguageCode } from './index';

export type GovServiceCategory =
  | 'certificates'
  | 'revenue'
  | 'welfare'
  | 'housing'
  | 'rural'
  | 'utilities';

export interface GovernmentService {
  id: string;
  category: GovServiceCategory;
  regionCode: string;
  verified: boolean;
  title: Record<LanguageCode, string>;
  summary: Record<LanguageCode, string>;
  eligibility: string[];
  documents: string[];
  procedure: string[];
  responsibleOffice: string;
  verifiedFee: string;
  timeline: string;
  officialUrl: string;
  officialLabel: string;
}
