export type LanguageCode = 'en' | 'ta' | 'hi';
export type ThemeMode = 'light' | 'dark';

export interface StateRegionConfig {
  code: string;
  name: Record<LanguageCode, string>;
  defaultLanguage: LanguageCode;
  supportedLanguages: LanguageCode[];
  isActive: boolean;
  localBodyTerm: Record<LanguageCode, string>;
}

export type RootTabParamList = {
  Home: undefined;
  Services: undefined;
  AIAssistant: undefined;
  ReportIssues: undefined;
  MyActivity: undefined;
  Profile: undefined;
};
