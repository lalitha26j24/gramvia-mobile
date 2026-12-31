import React from 'react';
import { ScrollView, StyleSheet, Text, TouchableOpacity, View } from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { useTheme } from '../theme/ThemeContext';
import { useLanguage } from '../i18n/LanguageContext';
import { useUser } from '../context/UserContext';
import { getActiveRegion } from '../config/regions';
import { AppBadge, AppButton, AppCard, ScreenHeader } from '../components';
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
  const { isGuest, profile, resetOnboarding } = useUser();
  const region = getActiveRegion(profile.stateCode);

  return (
    <View style={[styles.root, { backgroundColor: colors.background }]}>
      <ScreenHeader title={t.profile.title} subtitle={t.profile.subtitle} />
      <ScrollView contentContainerStyle={styles.content}>
        <AppCard variant="elevated" style={styles.profileCard}>
          <View style={[styles.avatar, { backgroundColor: colors.primary }]}>
            <Ionicons name="person" size={28} color="#FFFFFF" />
          </View>
          <View style={styles.profileInfo}>
            <Text style={[styles.profileName, { color: colors.text }]}>
              {isGuest || !profile.name ? 'Guest Citizen' : profile.name}
            </Text>
            <AppBadge
              label={isGuest ? 'Guest Access' : 'Verified Profile'}
              tone={isGuest ? 'warning' : 'success'}
            />
            {profile.phone ? (
              <Text style={[styles.metaText, { color: colors.textMuted }]}>{profile.phone}</Text>
            ) : null}
          </View>
        </AppCard>

        <AppCard style={styles.card}>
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
        </AppCard>

        <AppCard style={styles.card}>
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
        </AppCard>

        <AppCard style={styles.card}>
          <Text style={[styles.label, { color: colors.text }]}>{t.profile.region}</Text>
          <Text style={[styles.regionValue, { color: colors.primary }]}>
            {region.name[language]} • {profile.district}
            {profile.panchayat ? ` • ${profile.panchayat}` : ''}
          </Text>
          <Text style={[styles.metaText, { color: colors.textMuted }]}>
            {region.localBodyTerm[language]}
          </Text>
        </AppCard>

        <AppButton
          label="Edit Onboarding / Location"
          variant="outline"
          icon="settings-outline"
          onPress={resetOnboarding}
        />
      </ScrollView>
    </View>
  );
};

const styles = StyleSheet.create({
  root: { flex: 1 },
  content: { padding: spacing.lg, gap: spacing.md },
  profileCard: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: spacing.md,
  },
  avatar: {
    width: 56,
    height: 56,
    borderRadius: radii.pill,
    alignItems: 'center',
    justifyContent: 'center',
  },
  profileInfo: { flex: 1, gap: 4 },
  profileName: { fontSize: 18, fontWeight: '800' },
  metaText: { fontSize: 12 },
  card: { gap: spacing.sm },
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
