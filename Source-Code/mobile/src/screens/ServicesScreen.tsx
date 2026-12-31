import React, { useMemo, useState } from 'react';
import {
  ScrollView,
  StyleSheet,
  Text,
  TouchableOpacity,
  View,
} from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { useTheme } from '../theme/ThemeContext';
import { useLanguage } from '../i18n/LanguageContext';
import { GUIDE_CATEGORIES, PANCHAYAT_GUIDES } from '../data/panchayatGuides';
import { GuideCategory } from '../types/guides';
import { AppBadge, AppCard, AppInput, ScreenHeader } from '../components';
import { radii, spacing } from '../theme/colors';

export const ServicesScreen: React.FC = () => {
  const { colors } = useTheme();
  const { language, t } = useLanguage();
  const [selectedCategory, setSelectedCategory] = useState<GuideCategory | 'all'>('all');
  const [searchQuery, setSearchQuery] = useState('');
  const [expandedId, setExpandedId] = useState<string | null>(PANCHAYAT_GUIDES[0].id);

  const filteredGuides = useMemo(() => {
    const q = searchQuery.trim().toLowerCase();
    return PANCHAYAT_GUIDES.filter((guide) => {
      const matchesCategory =
        selectedCategory === 'all' || guide.category === selectedCategory;
      const matchesQuery =
        !q ||
        guide.title[language].toLowerCase().includes(q) ||
        guide.summary[language].toLowerCase().includes(q) ||
        guide.title.en.toLowerCase().includes(q);
      return matchesCategory && matchesQuery;
    });
  }, [language, searchQuery, selectedCategory]);

  return (
    <View style={[styles.root, { backgroundColor: colors.background }]}>
      <ScreenHeader title={t.services.title} subtitle={t.services.subtitle} />
      <ScrollView contentContainerStyle={styles.content}>
        <AppInput
          placeholder="Search certificates, tax, MGNREGA, water..."
          value={searchQuery}
          onChangeText={setSearchQuery}
        />

        <ScrollView
          horizontal
          showsHorizontalScrollIndicator={false}
          contentContainerStyle={styles.chipRow}
        >
          {GUIDE_CATEGORIES.map((cat) => {
            const active = selectedCategory === cat.id;
            return (
              <TouchableOpacity
                key={cat.id}
                onPress={() => setSelectedCategory(cat.id)}
                style={[
                  styles.chip,
                  {
                    backgroundColor: active ? colors.primary : colors.surface,
                    borderColor: active ? colors.primary : colors.border,
                  },
                ]}
              >
                <Text style={{ color: active ? '#FFFFFF' : colors.text, fontWeight: '600', fontSize: 12 }}>
                  {cat.label[language]}
                </Text>
              </TouchableOpacity>
            );
          })}
        </ScrollView>

        {filteredGuides.map((guide) => {
          const isOpen = expandedId === guide.id;
          return (
            <AppCard key={guide.id} variant="elevated" style={styles.guideCard}>
              <TouchableOpacity
                activeOpacity={0.8}
                onPress={() => setExpandedId(isOpen ? null : guide.id)}
                style={styles.guideHeader}
              >
                <View style={styles.guideTitleBlock}>
                  <View style={styles.badgeRow}>
                    {guide.verified ? <AppBadge label="Verified Guide" tone="success" /> : null}
                    <AppBadge label={guide.timeline} tone="secondary" />
                  </View>
                  <Text style={[styles.guideTitle, { color: colors.text }]}>
                    {guide.title[language]}
                  </Text>
                  <Text style={[styles.guideSummary, { color: colors.textMuted }]}>
                    {guide.summary[language]}
                  </Text>
                </View>
                <Ionicons
                  name={isOpen ? 'chevron-up' : 'chevron-down'}
                  size={20}
                  color={colors.textMuted}
                />
              </TouchableOpacity>

              {isOpen ? (
                <View style={[styles.details, { borderTopColor: colors.border }]}>
                  <Text style={[styles.subHeading, { color: colors.text }]}>Documents Needed</Text>
                  {guide.documents.map((doc) => (
                    <Text key={doc} style={[styles.bullet, { color: colors.textMuted }]}>
                      • {doc}
                    </Text>
                  ))}

                  <Text style={[styles.subHeading, { color: colors.text, marginTop: spacing.sm }]}>
                    Step-by-Step Process
                  </Text>
                  {guide.steps.map((step, i) => (
                    <Text key={step} style={[styles.bullet, { color: colors.textMuted }]}>
                      {i + 1}. {step}
                    </Text>
                  ))}

                  <Text style={[styles.authority, { color: colors.primary }]}>
                    Authority: {guide.authority}
                  </Text>
                </View>
              ) : null}
            </AppCard>
          );
        })}

        {filteredGuides.length === 0 ? (
          <Text style={[styles.empty, { color: colors.textMuted }]}>
            No guides match your search.
          </Text>
        ) : null}
      </ScrollView>
    </View>
  );
};

const styles = StyleSheet.create({
  root: { flex: 1 },
  content: { padding: spacing.lg, gap: spacing.md },
  chipRow: { gap: spacing.sm, paddingVertical: 4 },
  chip: {
    paddingHorizontal: 14,
    paddingVertical: 8,
    borderRadius: radii.pill,
    borderWidth: 1,
  },
  guideCard: { gap: spacing.sm },
  guideHeader: {
    flexDirection: 'row',
    alignItems: 'flex-start',
    justifyContent: 'space-between',
    gap: spacing.sm,
  },
  guideTitleBlock: { flex: 1, gap: 6 },
  badgeRow: { flexDirection: 'row', flexWrap: 'wrap', gap: 6 },
  guideTitle: { fontSize: 16, fontWeight: '700' },
  guideSummary: { fontSize: 13, lineHeight: 19 },
  details: {
    borderTopWidth: 1,
    paddingTop: spacing.sm,
    marginTop: spacing.xs,
    gap: 4,
  },
  subHeading: { fontSize: 13, fontWeight: '700' },
  bullet: { fontSize: 13, lineHeight: 19 },
  authority: { fontSize: 12, fontWeight: '700', marginTop: spacing.sm },
  empty: { textAlign: 'center', marginTop: spacing.xl, fontSize: 14 },
});
