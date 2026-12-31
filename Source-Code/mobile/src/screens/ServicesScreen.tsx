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
import {
  GOV_SERVICE_CATEGORIES,
  GOVERNMENT_SERVICES,
} from '../data/governmentServices';
import { GuideCategory } from '../types/guides';
import { GovServiceCategory } from '../types/governmentServices';
import { AppBadge, AppCard, AppInput, ScreenHeader } from '../components';
import { ServiceDetailCard } from '../components/ServiceDetailCard';
import { TutorialCard } from '../components/TutorialCard';
import { DocumentReadinessCard } from '../components/DocumentReadinessCard';
import { LetterGeneratorPanel } from '../components/LetterGeneratorPanel';
import { SchemeFinderPanel } from '../components/SchemeFinderPanel';
import { ReadAloudButton, VoiceSearchButton } from '../components/VoiceControls';
import { CITIZEN_TUTORIALS } from '../data/citizenTutorials';
import { READINESS_CHECKLISTS } from '../data/readinessChecklists';
import { matchesSmartSearch } from '../utils/smartSearch';
import { SEARCH_SUGGESTIONS } from '../utils/searchSynonyms';
import { radii, spacing } from '../theme/colors';

type ExplorerMode = 'services' | 'schemes' | 'guides' | 'tutorials' | 'readiness' | 'letters';

export const ServicesScreen: React.FC = () => {
  const { colors } = useTheme();
  const { language, t } = useLanguage();
  const [mode, setMode] = useState<ExplorerMode>('services');
  const [selectedGuideCat, setSelectedGuideCat] = useState<GuideCategory | 'all'>('all');
  const [selectedServiceCat, setSelectedServiceCat] = useState<GovServiceCategory | 'all'>('all');
  const [searchQuery, setSearchQuery] = useState('');
  const [expandedId, setExpandedId] = useState<string | null>(GOVERNMENT_SERVICES[0].id);

  const filteredServices = useMemo(() => {
    return GOVERNMENT_SERVICES.filter((srv) => {
      const matchesCat = selectedServiceCat === 'all' || srv.category === selectedServiceCat;
      const text = `${srv.title.en} ${srv.title.ta} ${srv.title.hi} ${srv.summary.en} ${srv.summary.ta} ${srv.category}`;
      return matchesCat && matchesSmartSearch(searchQuery, text);
    });
  }, [searchQuery, selectedServiceCat]);

  const filteredGuides = useMemo(() => {
    return PANCHAYAT_GUIDES.filter((guide) => {
      const matchesCat = selectedGuideCat === 'all' || guide.category === selectedGuideCat;
      const text = `${guide.title.en} ${guide.title.ta} ${guide.title.hi} ${guide.summary.en} ${guide.summary.ta} ${guide.category}`;
      return matchesCat && matchesSmartSearch(searchQuery, text);
    });
  }, [searchQuery, selectedGuideCat]);

  return (
    <View style={[styles.root, { backgroundColor: colors.background }]}>
      <ScreenHeader title={t.services.title} subtitle={t.services.subtitle} />
      <ScrollView contentContainerStyle={styles.content}>
        <View style={[styles.segmentWrap, { backgroundColor: colors.surface, borderColor: colors.border }]}>
          <TouchableOpacity
            onPress={() => {
              setMode('services');
              setExpandedId(GOVERNMENT_SERVICES[0].id);
            }}
            style={[
              styles.segmentBtn,
              mode === 'services' && { backgroundColor: colors.primary },
            ]}
          >
            <Text style={{ color: mode === 'services' ? '#FFFFFF' : colors.text, fontWeight: '700', fontSize: 13 }}>
              Gov Services
            </Text>
          </TouchableOpacity>
          <TouchableOpacity
            onPress={() => setMode('schemes')}
            style={[
              styles.segmentBtn,
              mode === 'schemes' && { backgroundColor: colors.primary },
            ]}
          >
            <Text style={{ color: mode === 'schemes' ? '#FFFFFF' : colors.text, fontWeight: '700', fontSize: 11 }}>
              Schemes
            </Text>
          </TouchableOpacity>
          <TouchableOpacity
            onPress={() => {
              setMode('guides');
              setExpandedId(PANCHAYAT_GUIDES[0].id);
            }}
            style={[
              styles.segmentBtn,
              mode === 'guides' && { backgroundColor: colors.primary },
            ]}
          >
            <Text style={{ color: mode === 'guides' ? '#FFFFFF' : colors.text, fontWeight: '700', fontSize: 13 }}>
              Guides
            </Text>
          </TouchableOpacity>
          <TouchableOpacity
            onPress={() => {
              setMode('tutorials');
              setExpandedId(CITIZEN_TUTORIALS[0].id);
            }}
            style={[
              styles.segmentBtn,
              mode === 'tutorials' && { backgroundColor: colors.primary },
            ]}
          >
            <Text style={{ color: mode === 'tutorials' ? '#FFFFFF' : colors.text, fontWeight: '700', fontSize: 12 }}>
              Tutorials
            </Text>
          </TouchableOpacity>
          <TouchableOpacity
            onPress={() => setMode('readiness')}
            style={[
              styles.segmentBtn,
              mode === 'readiness' && { backgroundColor: colors.primary },
            ]}
          >
            <Text style={{ color: mode === 'readiness' ? '#FFFFFF' : colors.text, fontWeight: '700', fontSize: 11 }}>
              Docs
            </Text>
          </TouchableOpacity>
          <TouchableOpacity
            onPress={() => setMode('letters')}
            style={[
              styles.segmentBtn,
              mode === 'letters' && { backgroundColor: colors.primary },
            ]}
          >
            <Text style={{ color: mode === 'letters' ? '#FFFFFF' : colors.text, fontWeight: '700', fontSize: 11 }}>
              Letters
            </Text>
          </TouchableOpacity>
        </View>

        <View style={{ flexDirection: 'row', alignItems: 'center', gap: 8 }}>
          <View style={{ flex: 1 }}>
            <AppInput
              placeholder={
                mode === 'services'
                  ? 'Search certificate, patta, pension, குடிநீர்...'
                  : 'Search tax, water, MGNREGA, குடிநீர்...'
              }
              value={searchQuery}
              onChangeText={setSearchQuery}
            />
          </View>
          <VoiceSearchButton onTranscript={(text) => setSearchQuery(text)} />
        </View>

        {!searchQuery.trim() ? (
          <ScrollView horizontal showsHorizontalScrollIndicator={false} contentContainerStyle={styles.chipRow}>
            {SEARCH_SUGGESTIONS.map((s) => (
              <TouchableOpacity
                key={s}
                onPress={() => setSearchQuery(s)}
                style={[styles.chip, { backgroundColor: colors.surface, borderColor: colors.border }]}
              >
                <Text style={{ color: colors.primary, fontWeight: '600', fontSize: 12 }}>
                  {s}
                </Text>
              </TouchableOpacity>
            ))}
          </ScrollView>
        ) : null}

        {mode === 'services' ? (
          <>
            <ScrollView horizontal showsHorizontalScrollIndicator={false} contentContainerStyle={styles.chipRow}>
              {GOV_SERVICE_CATEGORIES.map((cat) => {
                const active = selectedServiceCat === cat.id;
                return (
                  <TouchableOpacity
                    key={cat.id}
                    onPress={() => setSelectedServiceCat(cat.id)}
                    style={[
                      styles.chip,
                      {
                        backgroundColor: active ? colors.secondary : colors.surface,
                        borderColor: active ? colors.secondary : colors.border,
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

            {filteredServices.map((service) => (
              <ServiceDetailCard
                key={service.id}
                service={service}
                expanded={expandedId === service.id}
                onToggle={() => setExpandedId(expandedId === service.id ? null : service.id)}
              />
            ))}
          </>
        ) : mode === 'schemes' ? (
          <SchemeFinderPanel />
        ) : mode === 'letters' ? (
          <LetterGeneratorPanel />
        ) : mode === 'readiness' ? (
          <>
            {READINESS_CHECKLISTS.map((checklist) => (
              <DocumentReadinessCard key={checklist.id} checklist={checklist} />
            ))}
          </>
        ) : mode === 'tutorials' ? (
          <>
            {CITIZEN_TUTORIALS.map((tutorial) => (
              <TutorialCard
                key={tutorial.id}
                tutorial={tutorial}
                expanded={expandedId === tutorial.id}
                onToggle={() => setExpandedId(expandedId === tutorial.id ? null : tutorial.id)}
              />
            ))}
          </>
        ) : (
          <>
            <ScrollView horizontal showsHorizontalScrollIndicator={false} contentContainerStyle={styles.chipRow}>
              {GUIDE_CATEGORIES.map((cat) => {
                const active = selectedGuideCat === cat.id;
                return (
                  <TouchableOpacity
                    key={cat.id}
                    onPress={() => setSelectedGuideCat(cat.id)}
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
                      <ReadAloudButton text={`${guide.title[language]}. ${guide.summary[language]}`} />
                    </View>
                  ) : null}
                </AppCard>
              );
            })}
          </>
        )}
      </ScrollView>
    </View>
  );
};

const styles = StyleSheet.create({
  root: { flex: 1 },
  content: { padding: spacing.lg, gap: spacing.md, paddingBottom: spacing.xl },
  segmentWrap: {
    flexDirection: 'row',
    padding: 4,
    borderRadius: radii.md,
    borderWidth: 1,
    gap: 4,
  },
  segmentBtn: {
    flex: 1,
    paddingVertical: 10,
    borderRadius: radii.sm,
    alignItems: 'center',
  },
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
});
