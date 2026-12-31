import React, { useState } from 'react';
import { StyleSheet, Text, TouchableOpacity, View } from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { CitizenTutorial } from '../types/citizenTutorials';
import { useTheme } from '../theme/ThemeContext';
import { useLanguage } from '../i18n/LanguageContext';
import { AppBadge, AppCard } from './index';
import { spacing } from '../theme/colors';

interface TutorialCardProps {
  tutorial: CitizenTutorial;
  expanded: boolean;
  onToggle: () => void;
}

export const TutorialCard: React.FC<TutorialCardProps> = ({
  tutorial,
  expanded,
  onToggle,
}) => {
  const { colors } = useTheme();
  const { language } = useLanguage();
  const [openFaq, setOpenFaq] = useState<number | null>(null);

  return (
    <AppCard variant="elevated" style={styles.card}>
      <TouchableOpacity activeOpacity={0.82} onPress={onToggle} style={styles.header}>
        <View style={styles.titleBlock}>
          <AppBadge label="Step-by-Step Tutorial" tone="primary" />
          <Text style={[styles.title, { color: colors.text }]}>{tutorial.title[language]}</Text>
          <Text style={[styles.explain, { color: colors.textMuted }]}>
            {tutorial.applicationExplanation[language]}
          </Text>
        </View>
        <Ionicons
          name={expanded ? 'chevron-up' : 'chevron-down'}
          size={20}
          color={colors.textMuted}
        />
      </TouchableOpacity>

      {expanded ? (
        <View style={[styles.body, { borderTopColor: colors.border }]}>
          <Text style={[styles.heading, { color: colors.text }]}>Steps</Text>
          {tutorial.steps.map((step, i) => (
            <View key={step.title} style={styles.stepRow}>
              <Text style={[styles.stepNum, { backgroundColor: colors.primary }]}>{i + 1}</Text>
              <View style={styles.stepText}>
                <Text style={[styles.stepTitle, { color: colors.text }]}>{step.title}</Text>
                <Text style={[styles.desc, { color: colors.textMuted }]}>{step.explanation}</Text>
              </View>
            </View>
          ))}

          <View style={[styles.callout, { backgroundColor: colors.background, borderColor: colors.border }]}>
            <Text style={[styles.heading, { color: colors.secondary }]}>Real-Life Example</Text>
            <Text style={[styles.desc, { color: colors.text }]}>{tutorial.realLifeExample.scenario}</Text>
            <Text style={[styles.desc, { color: colors.success, fontWeight: '600', marginTop: 4 }]}>
              Outcome: {tutorial.realLifeExample.outcome}
            </Text>
          </View>

          <Text style={[styles.heading, { color: colors.danger }]}>Common Mistakes to Avoid</Text>
          {tutorial.commonMistakes.map((mistake) => (
            <Text key={mistake} style={[styles.desc, { color: colors.textMuted }]}>
              • {mistake}
            </Text>
          ))}

          <Text style={[styles.heading, { color: colors.text }]}>FAQs</Text>
          {tutorial.faqs.map((faq, idx) => (
            <TouchableOpacity
              key={faq.question}
              onPress={() => setOpenFaq(openFaq === idx ? null : idx)}
              style={[styles.faqRow, { borderColor: colors.border }]}
            >
              <View style={styles.faqHeader}>
                <Text style={[styles.faqQ, { color: colors.text }]}>{faq.question}</Text>
                <Ionicons
                  name={openFaq === idx ? 'remove' : 'add'}
                  size={16}
                  color={colors.primary}
                />
              </View>
              {openFaq === idx ? (
                <Text style={[styles.desc, { color: colors.textMuted, marginTop: 4 }]}>
                  {faq.answer}
                </Text>
              ) : null}
            </TouchableOpacity>
          ))}
        </View>
      ) : null}
    </AppCard>
  );
};

const styles = StyleSheet.create({
  card: { gap: spacing.sm },
  header: { flexDirection: 'row', justifyContent: 'space-between', gap: spacing.sm },
  titleBlock: { flex: 1, gap: 6 },
  title: { fontSize: 16, fontWeight: '700' },
  explain: { fontSize: 13, lineHeight: 19 },
  body: { borderTopWidth: 1, paddingTop: spacing.sm, gap: spacing.sm },
  heading: { fontSize: 13, fontWeight: '700', marginTop: 4 },
  stepRow: { flexDirection: 'row', gap: spacing.sm, alignItems: 'flex-start' },
  stepNum: {
    width: 22,
    height: 22,
    borderRadius: 11,
    color: '#FFFFFF',
    textAlign: 'center',
    lineHeight: 22,
    fontSize: 12,
    fontWeight: '700',
  },
  stepText: { flex: 1, gap: 2 },
  stepTitle: { fontSize: 13, fontWeight: '700' },
  desc: { fontSize: 12, lineHeight: 18 },
  callout: { borderWidth: 1, borderRadius: 10, padding: spacing.sm + 2, gap: 2 },
  faqRow: { borderWidth: 1, borderRadius: 10, padding: spacing.sm + 2 },
  faqHeader: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', gap: 8 },
  faqQ: { flex: 1, fontSize: 12, fontWeight: '700' },
});
