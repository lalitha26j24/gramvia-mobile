import React, { useMemo, useState } from 'react';
import { Linking, ScrollView, StyleSheet, Text, TouchableOpacity, View } from 'react-native';
import { ELIGIBILITY_FILTERS, GOVERNMENT_SCHEMES } from '../data/schemes';
import { EligibilityGroup, SchemeLevel } from '../types/schemes';
import { useTheme } from '../theme/ThemeContext';
import { useLanguage } from '../i18n/LanguageContext';
import { AppBadge, AppButton, AppCard } from './index';
import { radii, spacing } from '../theme/colors';

export const SchemeFinderPanel: React.FC = () => {
  const { colors } = useTheme();
  const { language } = useLanguage();
  const [level, setLevel] = useState<SchemeLevel | 'all'>('all');
  const [group, setGroup] = useState<EligibilityGroup>('all');

  const schemes = useMemo(() => {
    return GOVERNMENT_SCHEMES.filter((scheme) => {
      const matchLevel = level === 'all' || scheme.level === level;
      const matchGroup = group === 'all' || scheme.eligibilityGroups.includes(group);
      return matchLevel && matchGroup;
    });
  }, [group, level]);

  return (
    <View style={styles.root}>
      <View style={styles.row}>
        {(['all', 'tamilnadu', 'central'] as const).map((item) => {
          const active = level === item;
          return (
            <TouchableOpacity
              key={item}
              onPress={() => setLevel(item)}
              style={[
                styles.chip,
                {
                  backgroundColor: active ? colors.secondary : colors.surface,
                  borderColor: active ? colors.secondary : colors.border,
                },
              ]}
            >
              <Text style={{ color: active ? '#FFFFFF' : colors.text, fontSize: 12, fontWeight: '700' }}>
                {item === 'all' ? 'All Levels' : item === 'tamilnadu' ? 'Tamil Nadu' : 'Central Govt'}
              </Text>
            </TouchableOpacity>
          );
        })}
      </View>

      <ScrollView horizontal showsHorizontalScrollIndicator={false} contentContainerStyle={styles.row}>
        {ELIGIBILITY_FILTERS.map((f) => {
          const active = group === f.id;
          return (
            <TouchableOpacity
              key={f.id}
              onPress={() => setGroup(f.id)}
              style={[
                styles.chip,
                {
                  backgroundColor: active ? colors.primary : colors.surface,
                  borderColor: active ? colors.primary : colors.border,
                },
              ]}
            >
              <Text style={{ color: active ? '#FFFFFF' : colors.text, fontSize: 12, fontWeight: '600' }}>
                {f.label}
              </Text>
            </TouchableOpacity>
          );
        })}
      </ScrollView>

      {schemes.map((scheme) => (
        <AppCard key={scheme.id} variant="elevated" style={styles.card}>
          <View style={styles.badges}>
            <AppBadge
              label={scheme.level === 'tamilnadu' ? 'Tamil Nadu' : 'Central Govt'}
              tone={scheme.level === 'tamilnadu' ? 'primary' : 'secondary'}
            />
            <AppBadge label={scheme.benefitHighlight} tone="success" />
          </View>
          <Text style={[styles.title, { color: colors.text }]}>{scheme.title[language]}</Text>
          <Text style={[styles.body, { color: colors.textMuted }]}>{scheme.summary[language]}</Text>

          <Text style={[styles.sub, { color: colors.text }]}>Eligibility</Text>
          {scheme.eligibilityCriteria.map((c) => (
            <Text key={c} style={[styles.bullet, { color: colors.textMuted }]}>
              • {c}
            </Text>
          ))}

          <Text style={[styles.sub, { color: colors.text }]}>Required Documents</Text>
          <Text style={[styles.bullet, { color: colors.textMuted }]}>
            {scheme.documents.join(' • ')}
          </Text>

          <AppButton
            label={`Apply at ${scheme.officialLabel}`}
            icon="open-outline"
            variant="outline"
            onPress={() => Linking.openURL(scheme.officialUrl)}
            style={styles.btn}
          />
        </AppCard>
      ))}
    </View>
  );
};

const styles = StyleSheet.create({
  root: { gap: spacing.md },
  row: { flexDirection: 'row', flexWrap: 'wrap', gap: spacing.sm },
  chip: {
    paddingHorizontal: 12,
    paddingVertical: 7,
    borderRadius: radii.pill,
    borderWidth: 1,
  },
  card: { gap: 6 },
  badges: { flexDirection: 'row', flexWrap: 'wrap', gap: 6 },
  title: { fontSize: 16, fontWeight: '700' },
  body: { fontSize: 13, lineHeight: 19 },
  sub: { fontSize: 12, fontWeight: '700', marginTop: 4 },
  bullet: { fontSize: 12, lineHeight: 17 },
  btn: { marginTop: 8 },
});
