import { LanguageCode } from './index';

export interface ReadinessDocument {
  id: string;
  label: string;
  required: boolean;
}

export interface ReadinessQuestionnaire {
  id: string;
  serviceTitle: Record<LanguageCode, string>;
  eligibilityQuestion: string;
  documents: ReadinessDocument[];
}
