import React, { useState } from 'react';
import { ScrollView, StyleSheet, Text, TouchableOpacity, View } from 'react-native';
import { useNavigation } from '@react-navigation/native';
import { BottomTabNavigationProp } from '@react-navigation/bottom-tabs';
import { Ionicons } from '@expo/vector-icons';
import { useTheme } from '../theme/ThemeContext';
import { useLanguage } from '../i18n/LanguageContext';
import { useUser } from '../context/UserContext';
import {
  DEFAULT_CHECKLISTS,
  VILLAGE_ANNOUNCEMENTS,
  VILLAGE_HIGHLIGHTS,
} from '../data/homeDashboard';
import { PANCHAYAT_GUIDES } from '../data/panchayatGuides';
import { RootTabParamList } from '../types';
import { AppBadge, AppCard, GramviaLogo, ScreenHeader, SectionHeader } from '../components';
import { radii, spacing } from '../theme/colors';

export const HomeScreen: React.FC = () => {
  const { colors } = useTheme();
  const { language, t } = useLanguage();
  const { isGuest, profile } = useUser();
  const navigation = useNavigation<BottomTabNavigationProp<RootTabParamList>>();
  const [checkedIds, setCheckedIds] = useState<string[]>([]);

  const toggleCheck = (id: string) => {
    setCheckedIds((prev) =>
      prev.includes(id) ? prev.filter((item) => item !== id) : [...prev, id]
    );
  };

  const shortcuts: {
    label: string;
    icon: keyof typeof Ionicons.glyphMap;
    tab: keyof RootTabParamList;
    color: string;
  }[] = [
    { label: t.tabs.services, icon: 'grid-outline', tab: 'Services', color: colors.primary },
    { label: t.tabs.aiAssistant, icon: 'sparkles-outline', tab: 'AIAssistant', color: colors.secondary },
    { label: t.tabs.reportIssues, icon: 'megaphone-outline', tab: 'ReportIssues', color: '#B45309' },
    { label: t.tabs.myActivity, icon: 'time-outline', tab: 'MyActivity', color: colors.accent },
  ];

  const greetingTitle =
    isGuest || !profile.name ? t.home.greeting : `Hello, ${profile.name}`;

  return (
    <View style={[styles.root, { backgroundColor: colors.background }]}>
      <ScreenHeader
        title={greetingTitle}
        subtitle={`${profile.district}${profile.panchayat ? ` • ${profile.panchayat}` : ''} • ${t.regionLabel}`}
      />
      <ScrollView contentContainerStyle={styles.content}>
        <View style={[styles.heroCard, { backgroundColor: colors.secondary }]}>
          <GramviaLogo size="sm" inverted />
          <Text style={styles.heroTitle}>{t.home.heroTitle}</Text>
          <Text style={styles.heroSubtitle}>{t.tagline}</Text>
        </View>

        <SectionHeader title="Quick Services" />
        <View style={styles.shortcutGrid}>
          {shortcuts.map((item) => (
            <TouchableOpacity
              key={item.tab}
              activeOpacity={0.82}
              onPress={() => navigation.navigate(item.tab)}
              style={[
                styles.shortcutTile,
                { backgroundColor: colors.surface, borderColor: colors.border },
              ]}
            >
              <View style={[styles.shortcutIcon, { backgroundColor: item.color }]}>
                <Ionicons name={item.icon} size={20} color="#FFFFFF" />
              </View>
              <Text style={[styles.shortcutLabel, { color: colors.text }]} numberOfLines={1}>
                {item.label}
              </Text>
            </TouchableOpacity>
          ))}
        </View>

        <SectionHeader title="Village Highlights" />
        <View style={styles.highlightRow}>
          {VILLAGE_HIGHLIGHTS.map((hl) => (
            <AppCard key={hl.id} variant="elevated" style={styles.highlightCard}>
              <Ionicons
                name={hl.icon as keyof typeof Ionicons.glyphMap}
                size={20}
                color={colors.primary}
              />
              <Text style={[styles.highlightMetric, { color: colors.text }]}>{hl.metric}</Text>
              <Text style={[styles.highlightLabel, { color: colors.textMuted }]} numberOfLines={2}>
                {hl.label[language]}
              </Text>
            </AppCard>
          ))}
        </View>

        <SectionHeader title="Announcements" />
        {VILLAGE_ANNOUNCEMENTS.map((ann) => (
          <AppCard key={ann.id} variant="outlined" style={styles.stackCard}>
            <View style={styles.annTop}>
              <AppBadge
                label={ann.priority === 'high' ? 'Important' : 'Update'}
                tone={ann.priority === 'high' ? 'warning' : 'primary'}
              />
              <Text style={[styles.annDate, { color: colors.textMuted }]}>{ann.date}</Text>
            </View>
            <Text style={[styles.cardTitle, { color: colors.text }]}>{ann.title[language]}</Text>
            <Text style={[styles.cardBody, { color: colors.textMuted }]}>{ann.body[language]}</Text>
          </AppCard>
        ))}

        <SectionHeader
          title="Recent Guides"
          actionLabel="View All"
          onAction={() => navigation.navigate('Services')}
        />
        {PANCHAYAT_GUIDES.slice(0, 2).map((guide) => (
          <TouchableOpacity
            key={guide.id}
            activeOpacity={0.82}
            onPress={() => navigation.navigate('Services')}
          >
            <AppCard variant="elevated" style={styles.guideRow}>
              <View style={styles.guideText}>
                <Text style={[styles.cardTitle, { color: colors.text }]}>
                  {guide.title[language]}
                </Text>
                <Text style={[styles.cardBody, { color: colors.textMuted }]} numberOfLines={2}>
                  {guide.summary[language]}
                </Text>
              </View>
              <Ionicons name="chevron-forward" size={18} color={colors.textMuted} />
            </AppCard>
          </TouchableOpacity>
        ))}

        <SectionHeader title="Saved Checklists" />
        <AppCard variant="tinted" style={styles.stackCard}>
          {DEFAULT_CHECKLISTS.map((chk) => {
            const done = checkedIds.includes(chk.id);
            return (
              <TouchableOpacity
                key={chk.id}
                onPress={() => toggleCheck(chk.id)}
                style={styles.checkRow}
              >
                <Ionicons
                  name={done ? 'checkbox' : 'square-outline'}
                  size={20}
                  color={done ? colors.success : colors.textMuted}
                />
                <Text
                  style={[
                    styles.checkLabel,
                    {
                      color: done ? colors.textMuted : colors.text,
                      textDecorationLine: done ? 'line-through' : 'none',
                    },
                  ]}
                >
                  {chk.label[language]}
                </Text>
              </TouchableOpacity>
            );
          })}
        </AppCard>
      </ScrollView>
    </View>
  );
};

const styles = StyleSheet.create({
  root: { flex: 1 },
  content: { padding: spacing.lg, gap: spacing.md, paddingBottom: spacing.xl },
  heroCard: { borderRadius: radii.lg, padding: spacing.lg, gap: spacing.sm },
  heroTitle: { color: '#FFFFFF', fontSize: 19, fontWeight: '800', lineHeight: 25 },
  heroSubtitle: { color: '#D7E5F2', fontSize: 13 },
  shortcutGrid: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: spacing.sm,
  },
  shortcutTile: {
    width: '48%',
    flexDirection: 'row',
    alignItems: 'center',
    gap: spacing.sm,
    padding: spacing.sm + 4,
    borderRadius: radii.md,
    borderWidth: 1,
  },
  shortcutIcon: {
    width: 34,
    height: 34,
    borderRadius: radii.sm,
    alignItems: 'center',
    justifyContent: 'center',
  },
  shortcutLabel: { fontSize: 13, fontWeight: '700', flex: 1 },
  highlightRow: { flexDirection: 'row', gap: spacing.sm },
  highlightCard: { flex: 1, alignItems: 'center', gap: 4, padding: spacing.sm + 2 },
  highlightMetric: { fontSize: 17, fontWeight: '800' },
  highlightLabel: { fontSize: 11, textAlign: 'center', lineHeight: 14 },
  stackCard: { gap: spacing.xs + 2 },
  annTop: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center' },
  annDate: { fontSize: 11, fontWeight: '600' },
  cardTitle: { fontSize: 14, fontWeight: '700' },
  cardBody: { fontSize: 12, lineHeight: 18 },
  guideRow: { flexDirection: 'row', alignItems: 'center', gap: spacing.sm },
  guideText: { flex: 1, gap: 4 },
  checkRow: { flexDirection: 'row', alignItems: 'center', gap: spacing.sm, paddingVertical: 4 },
  checkLabel: { flex: 1, fontSize: 13, lineHeight: 18 },
});
