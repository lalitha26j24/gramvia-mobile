import React from 'react';
import { ScrollView, StyleSheet, Text, View } from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { useTheme } from '../theme/ThemeContext';
import { useLanguage } from '../i18n/LanguageContext';
import { ScreenHeader } from '../components/ScreenHeader';
import { radii, spacing } from '../theme/colors';

export const HomeScreen: React.FC = () => {
  const { colors } = useTheme();
  const { t } = useLanguage();

  const pillars = [
    { icon: 'business-outline' as const, label: t.home.panchayatUpdates, color: colors.primary },
    { icon: 'document-text-outline' as const, label: t.home.schemesHighlight, color: colors.secondaryLight },
    { icon: 'shield-checkmark-outline' as const, label: t.home.citizenRights, color: colors.accent },
  ];

  return (
    <View style={[styles.root, { backgroundColor: colors.background }]}>
      <ScreenHeader title={t.home.greeting} subtitle={t.tagline} />
      <ScrollView contentContainerStyle={styles.content}>
        <View style={[styles.heroCard, { backgroundColor: colors.secondary }]}>
          <View style={styles.badge}>
            <Text style={styles.badgeText}>{t.common.phase1Badge}</Text>
          </View>
          <Text style={styles.heroTitle}>{t.home.heroTitle}</Text>
          <Text style={styles.heroSubtitle}>{t.home.heroSubtitle}</Text>
          <View style={styles.regionRow}>
            <Ionicons name="location-outline" size={16} color="#AEE8D1" />
            <Text style={styles.regionText}>{t.regionLabel}</Text>
          </View>
        </View>

        <Text style={[styles.sectionTitle, { color: colors.text }]}>{t.home.quickHighlights}</Text>
        {pillars.map((item) => (
          <View
            key={item.label}
            style={[styles.card, { backgroundColor: colors.surface, borderColor: colors.border }]}
          >
            <View style={[styles.iconWrap, { backgroundColor: item.color }]}>
              <Ionicons name={item.icon} size={22} color="#FFFFFF" />
            </View>
            <Text style={[styles.cardLabel, { color: colors.text }]}>{item.label}</Text>
            <Ionicons name="chevron-forward" size={18} color={colors.textMuted} />
          </View>
        ))}
      </ScrollView>
    </View>
  );
};

const styles = StyleSheet.create({
  root: { flex: 1 },
  content: { padding: spacing.lg, gap: spacing.md },
  heroCard: {
    borderRadius: radii.lg,
    padding: spacing.lg,
    gap: spacing.sm,
  },
  badge: {
    alignSelf: 'flex-start',
    backgroundColor: 'rgba(174,232,209,0.2)',
    paddingHorizontal: 10,
    paddingVertical: 4,
    borderRadius: radii.pill,
  },
  badgeText: { color: '#AEE8D1', fontSize: 11, fontWeight: '700' },
  heroTitle: { color: '#FFFFFF', fontSize: 20, fontWeight: '800', lineHeight: 26 },
  heroSubtitle: { color: '#D7E5F2', fontSize: 13, lineHeight: 19 },
  regionRow: { flexDirection: 'row', alignItems: 'center', gap: 6, marginTop: 4 },
  regionText: { color: '#AEE8D1', fontSize: 12, fontWeight: '600' },
  sectionTitle: { fontSize: 16, fontWeight: '700', marginTop: spacing.sm },
  card: {
    flexDirection: 'row',
    alignItems: 'center',
    padding: spacing.md,
    borderRadius: radii.md,
    borderWidth: 1,
    gap: spacing.md,
  },
  iconWrap: {
    width: 42,
    height: 42,
    borderRadius: radii.sm,
    alignItems: 'center',
    justifyContent: 'center',
  },
  cardLabel: { flex: 1, fontSize: 14, fontWeight: '600' },
});
