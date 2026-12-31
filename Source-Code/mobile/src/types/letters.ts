export type LetterKind = 'application' | 'complaint';

export interface LetterTemplate {
  id: string;
  kind: LetterKind;
  title: string;
  defaultRecipient: string;
  defaultSubject: string;
  defaultBody: string;
}

export interface LetterDraft {
  templateId: string;
  kind: LetterKind;
  applicantName: string;
  village: string;
  district: string;
  phone: string;
  recipient: string;
  subject: string;
  body: string;
  notes: string;
}
