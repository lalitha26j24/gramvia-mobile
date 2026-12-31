import React, { useRef, useState } from 'react';
import { StyleSheet, Text, TouchableOpacity, View } from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { useTheme } from '../theme/ThemeContext';
import { useLanguage } from '../i18n/LanguageContext';
import { getSampleVoiceQuery, speakText } from '../services/voiceService';
import { radii, spacing } from '../theme/colors';

interface ReadAloudButtonProps {
  text: string;
  label?: string;
}

export const ReadAloudButton: React.FC<ReadAloudButtonProps> = ({
  text,
  label = 'Read Aloud',
}) => {
  const { colors } = useTheme();
  const { language } = useLanguage();
  const [speaking, setSpeaking] = useState(false);
  const stopRef = useRef<(() => void) | null>(null);

  const toggle = () => {
    if (speaking) {
      stopRef.current?.();
      stopRef.current = null;
      setSpeaking(false);
      return;
    }
    stopRef.current = speakText(text, language, {
      onStart: () => setSpeaking(true),
      onStop: () => setSpeaking(false),
    });
  };

  return (
    <TouchableOpacity
      onPress={toggle}
      style={[
        styles.pill,
        {
          backgroundColor: speaking ? colors.secondary : `${colors.primary}1A`,
          borderColor: speaking ? colors.secondary : colors.primary,
        },
      ]}
    >
      <Ionicons
        name={speaking ? 'stop-circle-outline' : 'volume-high-outline'}
        size={16}
        color={speaking ? '#FFFFFF' : colors.primary}
      />
      <Text style={{ color: speaking ? '#FFFFFF' : colors.primary, fontSize: 12, fontWeight: '700' }}>
        {speaking ? 'Stop Reading' : label}
      </Text>
    </TouchableOpacity>
  );
};

interface VoiceSearchButtonProps {
  onTranscript: (text: string) => void;
}

export const VoiceSearchButton: React.FC<VoiceSearchButtonProps> = ({
  onTranscript,
}) => {
  const { colors } = useTheme();
  const { language } = useLanguage();
  const [listening, setListening] = useState(false);

  const handlePress = () => {
    setListening(true);
    setTimeout(() => {
      onTranscript(getSampleVoiceQuery(language));
      setListening(false);
    }, 650);
  };

  return (
    <TouchableOpacity
      onPress={handlePress}
      accessibilityRole="button"
      accessibilityLabel="Voice Search"
      style={[
        styles.micBtn,
        { backgroundColor: listening ? colors.danger : colors.secondary },
      ]}
    >
      <Ionicons name={listening ? 'radio-outline' : 'mic-outline'} size={20} color="#FFFFFF" />
    </TouchableOpacity>
  );
};

const styles = StyleSheet.create({
  pill: {
    flexDirection: 'row',
    alignItems: 'center',
    alignSelf: 'flex-start',
    gap: 6,
    paddingHorizontal: 12,
    paddingVertical: 6,
    borderRadius: radii.pill,
    borderWidth: 1,
    marginTop: 4,
  },
  micBtn: {
    width: 44,
    height: 44,
    borderRadius: radii.pill,
    alignItems: 'center',
    justifyContent: 'center',
  },
});
