import React, { useState } from 'react';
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
import { useUser } from '../context/UserContext';
import { INDIA_REGIONS } from '../config/regions';
import { AppButton, AppCard, AppInput, GramviaLogo } from '../components';
import { LanguageCode } from '../types';
import { radii, spacing } from '../theme/colors';

const LANGUAGES: { code: LanguageCode; label: string; native: string }[] = [
  { code: 'ta', label: 'Tamil', native: 'தமிழ்' },
  { code: 'en', label: 'English', native: 'English' },
  { code: 'hi', label: 'Hindi', native: 'हिन्दी' },
];

const TN_DISTRICTS = [
  'Madurai',
  'Coimbatore',
  'Thanjavur',
  'Tiruchirappalli',
  'Salem',
  'Erode',
  'Tirunelveli',
  'Chennai',
];

export const OnboardingScreen: React.FC = () => {
  const { colors } = useTheme();
  const { language, setLanguage, t } = useLanguage();
  const { profile, completeOnboarding, continueAsGuest } = useUser();

  const [step, setStep] = useState(0);
  const [stateCode, setStateCode] = useState(profile.stateCode);
  const [district, setDistrict] = useState(profile.district);
  const [panchayat, setPanchayat] = useState(profile.panchayat);
  const [name, setName] = useState(profile.name);
  const [phone, setPhone] = useState(profile.phone);

  const totalSteps = 4;

  const renderStepContent = () => {
    if (step === 0) {
      return (
        <View style={styles.stepBlock}>
          <GramviaLogo size="lg" showTagline />
          <AppCard variant="tinted" style={styles.featureCard}>
            <View style={styles.featureRow}>
              <Ionicons name="business-outline" size={20} color={colors.primary} />
              <Text style={[styles.featureText, { color: colors.text }]}>
                {t.home.panchayatUpdates}
              </Text>
            </View>
            <View style={styles.featureRow}>
              <Ionicons name="document-text-outline" size={20} color={colors.primary} />
              <Text style={[styles.featureText, { color: colors.text }]}>
                {t.home.schemesHighlight}
              </Text>
            </View>
            <View style={styles.featureRow}>
              <Ionicons name="shield-checkmark-outline" size={20} color={colors.primary} />
              <Text style={[styles.featureText, { color: colors.text }]}>
                {t.home.citizenRights}
              </Text>
            </View>
          </AppCard>
        </View>
      );
    }

    if (step === 1) {
      return (
        <View style={styles.stepBlock}>
          <Text style={[styles.stepTitle, { color: colors.text }]}>{t.common.language}</Text>
          <Text style={[styles.stepSubtitle, { color: colors.textMuted }]}>
            Choose your preferred language / உங்கள் மொழியை தேர்ந்தெடுக்கவும்
          </Text>
          <View style={styles.optionList}>
            {LANGUAGES.map((item) => {
              const active = language === item.code;
              return (
                <TouchableOpacity
                  key={item.code}
                  onPress={() => setLanguage(item.code)}
                  style={[
                    styles.langCard,
                    {
                      backgroundColor: active ? colors.primary : colors.surface,
                      borderColor: active ? colors.primary : colors.border,
                    },
                  ]}
                >
                  <View>
                    <Text style={[styles.langNative, { color: active ? '#FFFFFF' : colors.text }]}>
                      {item.native}
                    </Text>
                    <Text
                      style={[
                        styles.langLabel,
                        { color: active ? '#D7F3E7' : colors.textMuted },
                      ]}
                    >
                      {item.label}
                    </Text>
                  </View>
                  <Ionicons
                    name={active ? 'checkmark-circle' : 'ellipse-outline'}
                    size={22}
                    color={active ? '#FFFFFF' : colors.textMuted}
                  />
                </TouchableOpacity>
              );
            })}
          </View>
        </View>
      );
    }

    if (step === 2) {
      return (
        <View style={styles.stepBlock}>
          <Text style={[styles.stepTitle, { color: colors.text }]}>{t.profile.region}</Text>
          <Text style={[styles.stepSubtitle, { color: colors.textMuted }]}>
            Select your state, district, and Gram Panchayat.
          </Text>

          <Text style={[styles.groupLabel, { color: colors.text }]}>State</Text>
          <View style={styles.chipRow}>
            {INDIA_REGIONS.map((reg) => {
              const active = stateCode === reg.code;
              return (
                <TouchableOpacity
                  key={reg.code}
                  disabled={!reg.isActive}
                  onPress={() => setStateCode(reg.code)}
                  style={[
                    styles.chip,
                    {
                      backgroundColor: active ? colors.secondary : colors.surface,
                      borderColor: active ? colors.secondary : colors.border,
                      opacity: reg.isActive ? 1 : 0.45,
                    },
                  ]}
                >
                  <Text style={{ color: active ? '#FFFFFF' : colors.text, fontWeight: '600' }}>
                    {reg.name[language]}
                    {!reg.isActive ? ' (Soon)' : ''}
                  </Text>
                </TouchableOpacity>
              );
            })}
          </View>

          <Text style={[styles.groupLabel, { color: colors.text }]}>District</Text>
          <View style={styles.chipRow}>
            {TN_DISTRICTS.map((item) => {
              const active = district === item;
              return (
                <TouchableOpacity
                  key={item}
                  onPress={() => setDistrict(item)}
                  style={[
                    styles.chip,
                    {
                      backgroundColor: active ? colors.primary : colors.surface,
                      borderColor: active ? colors.primary : colors.border,
                    },
                  ]}
                >
                  <Text style={{ color: active ? '#FFFFFF' : colors.text, fontWeight: '600' }}>
                    {item}
                  </Text>
                </TouchableOpacity>
              );
            })}
          </View>

          <AppInput
            label="Village / Gram Panchayat (Optional)"
            placeholder="e.g., Alanganallur"
            value={panchayat}
            onChangeText={setPanchayat}
          />
        </View>
      );
    }

    return (
      <View style={styles.stepBlock}>
        <Text style={[styles.stepTitle, { color: colors.text }]}>{t.profile.title}</Text>
        <Text style={[styles.stepSubtitle, { color: colors.textMuted }]}>
          Create your citizen profile or continue immediately as a guest.
        </Text>
        <AppInput
          label="Full Name"
          placeholder="Enter your name"
          value={name}
          onChangeText={setName}
        />
        <AppInput
          label="Mobile Number (Optional)"
          placeholder="+91 98765 43210"
          keyboardType="phone-pad"
          value={phone}
          onChangeText={setPhone}
        />
      </View>
    );
  };

  return (
    <View style={[styles.root, { backgroundColor: colors.background }]}>
      <View style={styles.progressBar}>
        {Array.from({ length: totalSteps }).map((_, idx) => (
          <View
            key={idx}
            style={[
              styles.progressDot,
              {
                backgroundColor: idx <= step ? colors.primary : colors.border,
                flex: idx === step ? 2 : 1,
              },
            ]}
          />
        ))}
      </View>

      <ScrollView contentContainerStyle={styles.scroll}>{renderStepContent()}</ScrollView>

      <View style={[styles.footer, { borderTopColor: colors.border }]}>
        {step > 0 ? (
          <AppButton
            label="Back"
            variant="outline"
            onPress={() => setStep((s) => s - 1)}
            style={styles.flexBtn}
          />
        ) : null}

        {step < totalSteps - 1 ? (
          <AppButton
            label="Next"
            onPress={() => setStep((s) => s + 1)}
            icon="arrow-forward"
            style={styles.flexBtn}
          />
        ) : (
          <AppButton
            label="Get Started"
            onPress={() =>
              completeOnboarding(
                { name: name.trim(), phone: phone.trim(), stateCode, district, panchayat: panchayat.trim() },
                name.trim().length === 0
              )
            }
            style={styles.flexBtn}
          />
        )}
      </View>

      {step === totalSteps - 1 ? (
        <TouchableOpacity onPress={continueAsGuest} style={styles.guestLink}>
          <Text style={[styles.guestText, { color: colors.secondary }]}>
            Continue as Guest
          </Text>
        </TouchableOpacity>
      ) : null}
    </View>
  );
};

const styles = StyleSheet.create({
  root: { flex: 1, paddingTop: 52 },
  progressBar: {
    flexDirection: 'row',
    gap: 6,
    paddingHorizontal: spacing.lg,
    marginBottom: spacing.md,
  },
  progressDot: { height: 5, borderRadius: radii.pill },
  scroll: { padding: spacing.lg, flexGrow: 1, justifyContent: 'center' },
  stepBlock: { gap: spacing.md },
  stepTitle: { fontSize: 24, fontWeight: '800' },
  stepSubtitle: { fontSize: 13, lineHeight: 19 },
  featureCard: { gap: spacing.md, marginTop: spacing.md },
  featureRow: { flexDirection: 'row', alignItems: 'center', gap: spacing.sm },
  featureText: { fontSize: 14, fontWeight: '600', flex: 1 },
  optionList: { gap: spacing.sm, marginTop: spacing.sm },
  langCard: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    padding: spacing.md,
    borderRadius: radii.md,
    borderWidth: 1.2,
  },
  langNative: { fontSize: 18, fontWeight: '700' },
  langLabel: { fontSize: 12, marginTop: 2 },
  groupLabel: { fontSize: 13, fontWeight: '700', marginTop: spacing.xs },
  chipRow: { flexDirection: 'row', flexWrap: 'wrap', gap: spacing.sm },
  chip: {
    paddingHorizontal: 12,
    paddingVertical: 8,
    borderRadius: radii.pill,
    borderWidth: 1,
  },
  footer: {
    flexDirection: 'row',
    gap: spacing.sm,
    padding: spacing.lg,
    borderTopWidth: 1,
  },
  flexBtn: { flex: 1 },
  guestLink: { alignItems: 'center', paddingBottom: spacing.lg },
  guestText: { fontSize: 14, fontWeight: '700' },
});
