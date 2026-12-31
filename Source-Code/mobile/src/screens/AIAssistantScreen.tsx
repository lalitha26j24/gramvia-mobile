import React, { useState } from 'react';
import {
  KeyboardAvoidingView,
  Linking,
  Platform,
  ScrollView,
  StyleSheet,
  Text,
  TouchableOpacity,
  View,
} from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { useTheme } from '../theme/ThemeContext';
import { useLanguage } from '../i18n/LanguageContext';
import { AI_QUICK_PROMPTS, generateAssistantReply } from '../services/aiAssistant';
import { ChatMessage } from '../types/aiChat';
import { AppBadge, AppInput, ScreenHeader } from '../components';
import { ReadAloudButton, VoiceSearchButton } from '../components/VoiceControls';
import { radii, spacing } from '../theme/colors';

export const AIAssistantScreen: React.FC = () => {
  const { colors } = useTheme();
  const { language, t } = useLanguage();
  const [input, setInput] = useState('');
  const [messages, setMessages] = useState<ChatMessage[]>([
    {
      id: 'welcome-ai',
      role: 'assistant',
      timestamp: 'Now',
      text: 'Vanakkam! I am your GRAMVIA AI Assistant. Ask me about Panchayat services, government schemes, eligibility, documents, or citizen rights in Tamil, English, or Hindi.',
    },
  ]);

  const sendMessage = (text: string) => {
    const trimmed = text.trim();
    if (!trimmed) return;
    const now = new Date().toLocaleTimeString('en-IN', {
      hour: '2-digit',
      minute: '2-digit',
    });
    const userMsg: ChatMessage = {
      id: `user-${Date.now()}`,
      role: 'user',
      text: trimmed,
      timestamp: now,
    };
    const reply = generateAssistantReply(trimmed, language);
    setMessages((prev) => [...prev, userMsg, reply]);
    setInput('');
  };

  return (
    <KeyboardAvoidingView
      style={[styles.root, { backgroundColor: colors.background }]}
      behavior={Platform.OS === 'ios' ? 'padding' : undefined}
    >
      <ScreenHeader title={t.aiAssistant.title} subtitle={t.aiAssistant.subtitle} />

      <ScrollView contentContainerStyle={styles.chatList}>
        <ScrollView horizontal showsHorizontalScrollIndicator={false} contentContainerStyle={styles.promptRow}>
          {AI_QUICK_PROMPTS.map((prompt) => (
            <TouchableOpacity
              key={prompt}
              onPress={() => sendMessage(prompt)}
              style={[styles.promptChip, { backgroundColor: colors.surface, borderColor: colors.border }]}
            >
              <Text style={{ color: colors.primary, fontSize: 12, fontWeight: '600' }}>
                {prompt}
              </Text>
            </TouchableOpacity>
          ))}
        </ScrollView>

        {messages.map((msg) => {
          const isUser = msg.role === 'user';
          return (
            <View
              key={msg.id}
              style={[
                styles.bubble,
                isUser
                  ? { alignSelf: 'flex-end', backgroundColor: colors.primary }
                  : {
                      alignSelf: 'flex-start',
                      backgroundColor: colors.surface,
                      borderColor: colors.border,
                      borderWidth: 1,
                    },
              ]}
            >
              {!isUser ? <AppBadge label="Verified AI Guide" tone="success" /> : null}
              <Text style={[styles.msgText, { color: isUser ? '#FFFFFF' : colors.text }]}>
                {msg.text}
              </Text>

              {msg.checklist && msg.checklist.length > 0 ? (
                <View style={[styles.checklistBox, { backgroundColor: colors.background }]}>
                  <Text style={[styles.checkTitle, { color: colors.text }]}>Document Checklist</Text>
                  {msg.checklist.map((item) => (
                    <Text key={item} style={[styles.checkItem, { color: colors.textMuted }]}>
                      ✓ {item}
                    </Text>
                  ))}
                </View>
              ) : null}

              {msg.references && msg.references.length > 0 ? (
                <View style={styles.refRow}>
                  {msg.references.map((ref) => (
                    <TouchableOpacity
                      key={ref.url}
                      onPress={() => Linking.openURL(ref.url)}
                      style={[styles.refBtn, { borderColor: colors.secondary }]}
                    >
                      <Ionicons name="open-outline" size={14} color={colors.secondary} />
                      <Text style={[styles.refText, { color: colors.secondary }]}>{ref.label}</Text>
                    </TouchableOpacity>
                  ))}
                </View>
              ) : null}

              {!isUser ? <ReadAloudButton text={msg.text} /> : null}

              <Text style={[styles.time, { color: isUser ? '#D7F3E7' : colors.textMuted }]}>
                {msg.timestamp}
              </Text>
            </View>
          );
        })}
      </ScrollView>

      <View style={[styles.inputBar, { backgroundColor: colors.surface, borderTopColor: colors.border }]}>
        <View style={styles.inputWrap}>
          <AppInput
            placeholder="Ask about a scheme, service, or right..."
            value={input}
            onChangeText={setInput}
            onSubmitEditing={() => sendMessage(input)}
          />
        </View>
        <VoiceSearchButton onTranscript={(text) => setInput(text)} />
        <TouchableOpacity
          onPress={() => sendMessage(input)}
          style={[styles.sendBtn, { backgroundColor: colors.primary }]}
          accessibilityRole="button"
          accessibilityLabel="Send message"
        >
          <Ionicons name="send" size={20} color="#FFFFFF" />
        </TouchableOpacity>
      </View>
    </KeyboardAvoidingView>
  );
};

const styles = StyleSheet.create({
  root: { flex: 1 },
  chatList: { padding: spacing.md, gap: spacing.sm + 2, paddingBottom: spacing.xl },
  promptRow: { gap: spacing.sm, paddingBottom: spacing.xs },
  promptChip: {
    paddingHorizontal: 12,
    paddingVertical: 8,
    borderRadius: radii.pill,
    borderWidth: 1,
  },
  bubble: {
    maxWidth: '88%',
    padding: spacing.md,
    borderRadius: radii.md,
    gap: 6,
  },
  msgText: { fontSize: 13, lineHeight: 20 },
  checklistBox: {
    borderRadius: radii.sm,
    padding: spacing.sm,
    gap: 2,
    marginTop: 4,
  },
  checkTitle: { fontSize: 12, fontWeight: '700' },
  checkItem: { fontSize: 12, lineHeight: 17 },
  refRow: { flexDirection: 'row', flexWrap: 'wrap', gap: 6, marginTop: 4 },
  refBtn: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
    borderWidth: 1,
    borderRadius: radii.pill,
    paddingHorizontal: 10,
    paddingVertical: 4,
  },
  refText: { fontSize: 11, fontWeight: '700' },
  time: { fontSize: 10, alignSelf: 'flex-end' },
  inputBar: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: spacing.sm,
    padding: spacing.md,
    borderTopWidth: 1,
  },
  inputWrap: { flex: 1 },
  sendBtn: {
    width: 46,
    height: 46,
    borderRadius: radii.pill,
    alignItems: 'center',
    justifyContent: 'center',
  },
});
