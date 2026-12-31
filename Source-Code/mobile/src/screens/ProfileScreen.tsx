import React from 'react';
import { ScrollView, StyleSheet, Text, TouchableOpacity, View } from 'react-native';
import { useTheme } from '../theme/ThemeContext';
import { useLanguage } from '../i18n/LanguageContext';
import { getActiveRegion } from '../config/regions';
import { ScreenHeader } from '../components/ScreenHeader';
import { LanguageCode } from '../types';
import { radii, spacing } from '../theme/colors';

const LANGUAGES: { code: LanguageCode; label: string }[] = [
  { code: 'en', label: 'English' },
  { code: 'ta', label: 'தமிழ்' },
  { code: 'hi', label: 'हिन्दी' },
];

export const ProfileScreen: React.FC = () => {
  const { colors, isDark, setMode } = useTheme();
  const { language, setLanguage, t } = useLanguage();
  const region = getActiveRegion('TN');

  return (
    <View style={[styles.root, { backgroundColor: colors.background }]}>
      <ScreenHeader title={t.profile.title} subtitle={t.profile.subtitle} />
      <ScrollView contentContainerStyle={styles.content}>
        <View style={[styles.card, { backgroundColor: colors.surface, borderColor: colors.border }]}>
          <Text style={[styles.label, { color: colors.text }]}>{t.common.language}</Text>
          <View style={styles.pillRow}>
            {LANGUAGES.map((item) => {
              const active = language === item.code;
              return (
                <TouchableOpacity
                  key={item.code}
                  onPress={() => setLanguage(item.code)}
                  style={[
                    styles.pill,
                    {
                      backgroundColor: active ? colors.primary : colors.background,
                      borderColor: active ? colors.primary : colors.border,
                    },
                  ]}
                >
                  <Text style={{ color: active ? '#FFFFFF' : colors.text, fontWeight: '600' }}>
                    {item.label}
                  </Text>
                </TouchableOpacity>
              );
            })}
          </View>
        </View>

        <View style={[styles.card, { backgroundColor: colors.surface, borderColor: colors.border }]}>
          <Text style={[styles.label, { color: colors.text }]}>{t.common.theme}</Text>
          <View style={styles.pillRow}>
            <TouchableOpacity
              onPress={() => setMode('light')}
              style={[
                styles.pill,
                {
                  backgroundColor: !isDark ? colors.secondary : colors.background,
                  borderColor: !isDark ? colors.secondary : colors.border,
                },
              ]}
            >
              <Text style={{ color: !isDark ? '#FFFFFF' : colors.text, fontWeight: '600' }}>
                {t.common.lightMode}
              </Text>
            </TouchableOpacity>
            <TouchableOpacity
              onPress={() => setMode('dark')}
              style={[
                styles.pill,
                {
                  backgroundColor: isDark ? colors.primary : colors.background,
                  borderColor: isDark ? colors.primary : colors.border,
                },
              ]}
            >
              <Text style={{ color: isDark ? '#FFFFFF' : colors.text, fontWeight: '600' }}>
                {t.common.darkMode}
              </Text>
            </TouchableOpacity>
          </View>
        </View>

        <View style={[styles.card, { backgroundColor: colors.surface, borderColor: colors.border }]}>
          <Text style={[styles.label, { color: colors.text }]}>{t.profile.region}</Text>
          <Text style={[styles.regionValue, { color: colors.primary }]}>
            {region.name[language]} • {region.localBodyTerm[language]}
          </Text>
        </View>
      </ScrollView>
    </View>
  );
};

const styles = StyleSheet.create({
  root: { flex: 1 },
  content: { padding: spacing.lg, gap: spacing.md },
  card: {
    borderRadius: radii.md,
    borderWidth: 1,
    padding: spacing.md,
    gap: spacing.sm,
  },
  label: { fontSize: 15, fontWeight: '700' },
  pillRow: { flexDirection: 'row', flexWrap: 'wrap', gap: spacing.sm },
  pill: {
    paddingHorizontal: 14,
    paddingVertical: 8,
    borderRadius: radii.pill,
    borderWidth: 1,
  },
  regionValue: { fontSize: 14, fontWeight: '600' },
});
