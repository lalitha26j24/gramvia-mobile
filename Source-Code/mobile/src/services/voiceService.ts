import { LanguageCode } from '../types';

export const VOICE_LOCALES: Record<LanguageCode, string> = {
  ta: 'ta-IN',
  en: 'en-IN',
  hi: 'hi-IN',
};

export interface VoiceCallbacks {
  onStart?: () => void;
  onStop?: () => void;
  onTranscript?: (text: string) => void;
}

/**
 * Voice service abstraction for Tamil (ta-IN), English (en-IN), and Hindi (hi-IN).
 * Wire `expo-speech` for native TTS and `@react-native-voice/voice` or backend
 * Whisper STT when building the production APK.
 */
export function speakText(
  text: string,
  language: LanguageCode,
  callbacks?: VoiceCallbacks
): () => void {
  const locale = VOICE_LOCALES[language];
  callbacks?.onStart?.();
  // Simulated read-aloud duration fallback when expo-speech is not installed
  const estimatedMs = Math.min(Math.max(text.length * 45, 1500), 8000);
  const timer = setTimeout(() => {
    callbacks?.onStop?.();
  }, estimatedMs);

  void locale;
  return () => {
    clearTimeout(timer);
    callbacks?.onStop?.();
  };
}

export function getSampleVoiceQuery(language: LanguageCode): string {
  if (language === 'ta') return 'குடிநீர்';
  if (language === 'hi') return 'पेंशन';
  return 'Income Certificate';
}
