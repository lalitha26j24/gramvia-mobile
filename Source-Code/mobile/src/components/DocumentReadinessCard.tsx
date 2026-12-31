import React, { useMemo, useState } from 'react';
import { StyleSheet, Text, TouchableOpacity, View } from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { ReadinessQuestionnaire } from '../types/readiness';
import { useTheme } from '../theme/ThemeContext';
import { useLanguage } from '../i18n/LanguageContext';
import { AppBadge, AppCard } from './index';
import { radii, spacing } from '../theme/colors';

interface DocumentReadinessCardProps {
  checklist: ReadinessQuestionnaire;
}

export const DocumentReadinessCard: React.FC<DocumentReadinessCardProps> = ({
  checklist,
}) => {
  const { colors } = useTheme();
  const { language } = useLanguage();
  const [eligible, setEligible] = useState<boolean | null>(null);
  const [checkedIds, setCheckedIds] = useState<string[]>([]);

  const requiredDocs = useMemo(
    () => checklist.documents.filter((d) => d.required),
    [checklist.documents]
  );

  const missingRequired = useMemo(
    () => requiredDocs.filter((d) => !checkedIds.includes(d.id)),
    [requiredDocs, checkedIds]
  );

  const percentage = useMemo(() => {
    if (!requiredDocs.length) return 100;
    const readyCount = requiredDocs.length - missingRequired.length;
    return Math.round((readyCount / requiredDocs.length) * 100);
  }, [missingRequired.length, requiredDocs.length]);

  const toggleDoc = (id: string) => {
    setCheckedIds((prev) =>
      prev.includes(id) ? prev.filter((item) => item !== id) : [...prev, id]
    );
  };

  return (
    <AppCard variant="elevated" style={styles.card}>
      <View style={styles.topRow}>
        <Text style={[styles.title, { color: colors.text }]}>
          {checklist.serviceTitle[language]}
        </Text>
        <AppBadge
          label={`${percentage}% Ready`}
          tone={percentage === 100 ? 'success' : percentage >= 50 ? 'warning' : 'danger'}
        />
      </View>

      <View style={[styles.track, { backgroundColor: colors.border }]}>
        <View
          style={[
            styles.fill,
            {
              width: `${percentage}%`,
              backgroundColor:
                percentage === 100
                  ? colors.success
                  : percentage >= 50
                  ? colors.warning
                  : colors.danger,
            },
          ]}
        />
      </View>

      <Text style={[styles.question, { color: colors.textMuted }]}>
        {checklist.eligibilityQuestion}
      </Text>
      <View style={styles.answerRow}>
        <TouchableOpacity
          onPress={() => setEligible(true)}
          style={[
            styles.answerBtn,
            {
              backgroundColor: eligible === true ? colors.primary : colors.background,
              borderColor: eligible === true ? colors.primary : colors.border,
            },
          ]}
        >
          <Text style={{ color: eligible === true ? '#FFFFFF' : colors.text, fontWeight: '600', fontSize: 12 }}>
            Yes
          </Text>
        </TouchableOpacity>
        <TouchableOpacity
          onPress={() => setEligible(false)}
          style={[
            styles.answerBtn,
            {
              backgroundColor: eligible === false ? colors.secondary : colors.background,
              borderColor: eligible === false ? colors.secondary : colors.border,
            },
          ]}
        >
          <Text style={{ color: eligible === false ? '#FFFFFF' : colors.text, fontWeight: '600', fontSize: 12 }}>
            Not Sure
          </Text>
        </TouchableOpacity>
      </View>

      <View style={styles.list}>
        {checklist.documents.map((doc) => {
          const checked = checkedIds.includes(doc.id);
          return (
            <TouchableOpacity
              key={doc.id}
              onPress={() => toggleDoc(doc.id)}
              style={styles.docRow}
            >
              <Ionicons
                name={checked ? 'checkbox' : 'square-outline'}
                size={20}
                color={checked ? colors.success : colors.textMuted}
              />
              <Text style={[styles.docLabel, { color: colors.text }]}>
                {doc.label}
                {!doc.required ? ' (Optional)' : ''}
              </Text>
            </TouchableOpacity>
          );
        })}
      </View>

      {missingRequired.length > 0 ? (
        <View style={[styles.alertBox, { backgroundColor: `${colors.warning}1A`, borderColor: colors.warning }]}>
          <Ionicons name="alert-circle-outline" size={18} color={colors.warning} />
          <Text style={[styles.alertText, { color: colors.text }]}>
            Missing {missingRequired.length} required document{missingRequired.length > 1 ? 's' : ''}:{' '}
            {missingRequired.map((d) => d.label).join(', ')}
          </Text>
        </View>
      ) : (
        <View style={[styles.alertBox, { backgroundColor: `${colors.success}1A`, borderColor: colors.success }]}>
          <Ionicons name="checkmark-circle-outline" size={18} color={colors.success} />
          <Text style={[styles.alertText, { color: colors.success, fontWeight: '700' }]}>
            All required documents are ready! You can apply now.
          </Text>
        </View>
      )}
    </AppCard>
  );
};

const styles = StyleSheet.create({
  card: { gap: spacing.sm },
  topRow: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', gap: 8 },
  title: { flex: 1, fontSize: 16, fontWeight: '700' },
  track: { height: 8, borderRadius: radii.pill, overflow: 'hidden' },
  fill: { height: '100%', borderRadius: radii.pill },
  question: { fontSize: 12, lineHeight: 17 },
  answerRow: { flexDirection: 'row', gap: spacing.sm },
  answerBtn: {
    paddingHorizontal: 14,
    paddingVertical: 6,
    borderRadius: radii.pill,
    borderWidth: 1,
  },
  list: { gap: 6, marginTop: 4 },
  docRow: { flexDirection: 'row', alignItems: 'center', gap: spacing.sm },
  docLabel: { flex: 1, fontSize: 13 },
  alertBox: {
    flexDirection: 'row',
    alignItems: 'flex-start',
    gap: 8,
    padding: spacing.sm + 2,
    borderRadius: radii.sm,
    borderWidth: 1,
    marginTop: 4,
  },
  alertText: { flex: 1, fontSize: 12, lineHeight: 17 },
});
