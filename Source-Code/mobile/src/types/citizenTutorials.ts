import { LanguageCode } from './index';

export interface TutorialStep {
  title: string;
  explanation: string;
}

export interface TutorialFaq {
  question: string;
  answer: string;
}

export interface CitizenTutorial {
  id: string;
  title: Record<LanguageCode, string>;
  applicationExplanation: Record<LanguageCode, string>;
  steps: TutorialStep[];
  realLifeExample: {
    scenario: string;
    outcome: string;
  };
  commonMistakes: string[];
  faqs: TutorialFaq[];
}
