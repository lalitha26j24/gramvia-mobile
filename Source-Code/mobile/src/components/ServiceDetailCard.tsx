import React from 'react';
import { Linking, StyleSheet, Text, TouchableOpacity, View } from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { GovernmentService } from '../types/governmentServices';
import { useTheme } from '../theme/ThemeContext';
import { useLanguage } from '../i18n/LanguageContext';
import { AppBadge, AppButton, AppCard } from './index';
import { spacing } from '../theme/colors';

interface ServiceDetailCardProps {
  service: GovernmentService;
  expanded: boolean;
  onToggle: () => void;
}

export const ServiceDetailCard: React.FC<ServiceDetailCardProps> = ({
  service,
  expanded,
  onToggle,
}) => {
  const { colors } = useTheme();
  const { language } = useLanguage();

  return (
    <AppCard variant="elevated" style={styles.card}>
      <TouchableOpacity activeOpacity={0.82} onPress={onToggle} style={styles.header}>
        <View style={styles.titleBlock}>
          <View style={styles.badgeRow}>
            {service.verified ? <AppBadge label="Verified Fee" tone="success" /> : null}
            <AppBadge label={service.verifiedFee} tone="primary" />
          </View>
          <Text style={[styles.title, { color: colors.text }]}>{service.title[language]}</Text>
          <Text style={[styles.summary, { color: colors.textMuted }]}>
            {service.summary[language]}
          </Text>
        </View>
        <Ionicons
          name={expanded ? 'chevron-up' : 'chevron-down'}
          size={20}
          color={colors.textMuted}
        />
      </TouchableOpacity>

      {expanded ? (
        <View style={[styles.details, { borderTopColor: colors.border }]}>
          <Text style={[styles.heading, { color: colors.text }]}>Eligibility</Text>
          {service.eligibility.map((item) => (
            <Text key={item} style={[styles.item, { color: colors.textMuted }]}>
              • {item}
            </Text>
          ))}

          <Text style={[styles.heading, { color: colors.text }]}>Documents Required</Text>
          {service.documents.map((doc) => (
            <Text key={doc} style={[styles.item, { color: colors.textMuted }]}>
              • {doc}
            </Text>
          ))}

          <Text style={[styles.heading, { color: colors.text }]}>Procedure</Text>
          {service.procedure.map((step, i) => (
            <Text key={step} style={[styles.item, { color: colors.textMuted }]}>
              {i + 1}. {step}
            </Text>
          ))}

          <View style={styles.metaBox}>
            <Text style={[styles.metaLine, { color: colors.text }]}>
              Office: <Text style={{ color: colors.primary }}>{service.responsibleOffice}</Text>
            </Text>
            <Text style={[styles.metaLine, { color: colors.text }]}>
              Timeline: <Text style={{ color: colors.textMuted }}>{service.timeline}</Text>
            </Text>
          </View>

          <AppButton
            label={`Open ${service.officialLabel}`}
            icon="open-outline"
            variant="secondary"
            onPress={() => Linking.openURL(service.officialUrl)}
            style={styles.linkBtn}
          />
        </View>
      ) : null}
    </AppCard>
  );
};

const styles = StyleSheet.create({
  card: { gap: spacing.sm },
  header: {
    flexDirection: 'row',
    alignItems: 'flex-start',
    justifyContent: 'space-between',
    gap: spacing.sm,
  },
  titleBlock: { flex: 1, gap: 6 },
  badgeRow: { flexDirection: 'row', flexWrap: 'wrap', gap: 6 },
  title: { fontSize: 16, fontWeight: '700' },
  summary: { fontSize: 13, lineHeight: 19 },
  details: {
    borderTopWidth: 1,
    paddingTop: spacing.sm,
    gap: 4,
  },
  heading: { fontSize: 13, fontWeight: '700', marginTop: spacing.xs + 2 },
  item: { fontSize: 13, lineHeight: 19 },
  metaBox: { marginTop: spacing.sm, gap: 2 },
  metaLine: { fontSize: 12, fontWeight: '700' },
  linkBtn: { marginTop: spacing.sm },
});
