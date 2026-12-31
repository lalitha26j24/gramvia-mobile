export interface ChatReference {
  label: string;
  url: string;
}

export interface ChatMessage {
  id: string;
  role: 'user' | 'assistant';
  text: string;
  timestamp: string;
  checklist?: string[];
  references?: ChatReference[];
}
