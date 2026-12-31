import React, { useMemo, useState } from 'react';
import { Alert, Share, StyleSheet, Text, TouchableOpacity, View } from 'react-native';
import { LETTER_TEMPLATES } from '../data/letterTemplates';
import { useUser } from '../context/UserContext';
import { useTheme } from '../theme/ThemeContext';
import { buildPrintableHtml, formatPlainTextLetter } from '../utils/letterGenerator';
import { AppBadge, AppButton, AppCard, AppInput } from './index';
import { radii, spacing } from '../theme/colors';

export const LetterGeneratorPanel: React.FC = () => {
  const { colors } = useTheme();
  const { profile } = useUser();
  const [selectedId, setSelectedId] = useState(LETTER_TEMPLATES[0].id);
  const template = LETTER_TEMPLATES.find((item) => item.id === selectedId) ?? LETTER_TEMPLATES[0];

  const [subject, setSubject] = useState(template.defaultSubject);
  const [body, setBody] = useState(template.defaultBody);
  const [notes, setNotes] = useState('');
  const [showPreview, setShowPreview] = useState(false);

  const selectTemplate = (id: string) => {
    const next = LETTER_TEMPLATES.find((item) => item.id === id);
    if (!next) return;
    setSelectedId(id);
    setSubject(next.defaultSubject);
    setBody(next.defaultBody);
  };

  const draft = useMemo(
    () => ({
      templateId: template.id,
      kind: template.kind,
      applicantName: profile.name || '',
      village: profile.panchayat || '',
      district: profile.district || 'Madurai',
      phone: profile.phone || '',
      recipient: template.defaultRecipient,
      subject,
      body,
      notes,
    }),
    [body, notes, profile.district, profile.name, profile.panchayat, profile.phone, subject, template]
  );

  const plainLetter = useMemo(() => formatPlainTextLetter(draft), [draft]);

  const handleShare = async () => {
    await Share.share({ title: draft.subject, message: plainLetter });
  };

  const handlePdfSummary = () => {
    const htmlLength = buildPrintableHtml(draft).length;
    Alert.alert(
      'Printable PDF Ready',
      `Your printable HTML/PDF summary (${htmlLength} bytes) has been prepared. Connect expo-print on device to save directly as PDF.`
    );
  };

  return (
    <View style={styles.root}>
      <View style={styles.chipRow}>
        {LETTER_TEMPLATES.map((tpl) => {
          const active = tpl.id === selectedId;
          return (
            <TouchableOpacity
              key={tpl.id}
              onPress={() => selectTemplate(tpl.id)}
              style={[
                styles.chip,
                {
                  backgroundColor: active
                    ? tpl.kind === 'complaint'
                      ? '#B45309'
                      : colors.primary
                    : colors.surface,
                  borderColor: active
                    ? tpl.kind === 'complaint'
                      ? '#B45309'
                      : colors.primary
                    : colors.border,
                },
              ]}
            >
              <Text style={{ color: active ? '#FFFFFF' : colors.text, fontSize: 12, fontWeight: '600' }}>
                {tpl.kind === 'complaint' ? 'Complaint: ' : 'App: '}
                {tpl.title}
              </Text>
            </TouchableOpacity>
          );
        })}
      </View>

      <AppCard variant="elevated" style={styles.card}>
        <AppBadge
          label={template.kind === 'complaint' ? 'Complaint Letter' : 'Application Letter'}
          tone={template.kind === 'complaint' ? 'warning' : 'primary'}
        />
        <AppInput label="Subject" value={subject} onChangeText={setSubject} />
        <AppInput
          label="Letter Body (Editable)"
          value={body}
          onChangeText={setBody}
          multiline
          style={styles.multiline}
        />
        <AppInput
          label="Personal Notes (Optional)"
          placeholder="e.g., Attach copy of house tax receipt"
          value={notes}
          onChangeText={setNotes}
        />

        <View style={styles.btnRow}>
          <AppButton
            label={showPreview ? 'Hide Preview' : 'Preview'}
            variant="outline"
            onPress={() => setShowPreview((p) => !p)}
            style={styles.flexBtn}
          />
          <AppButton
            label="Share"
            icon="share-social-outline"
            onPress={handleShare}
            style={styles.flexBtn}
          />
        </View>
        <AppButton
          label="Prepare Printable PDF Summary"
          icon="document-text-outline"
          variant="secondary"
          onPress={handlePdfSummary}
        />
      </AppCard>

      {showPreview ? (
        <AppCard variant="outlined" style={styles.card}>
          <Text style={[styles.previewTitle, { color: colors.text }]}>Printable Preview</Text>
          <Text style={[styles.previewBody, { color: colors.textMuted }]}>{plainLetter}</Text>
        </AppCard>
      ) : null}
    </View>
  );
};

const styles = StyleSheet.create({
  root: { gap: spacing.md },
  chipRow: { flexDirection: 'row', flexWrap: 'wrap', gap: spacing.sm },
  chip: {
    paddingHorizontal: 12,
    paddingVertical: 8,
    borderRadius: radii.pill,
    borderWidth: 1,
  },
  card: { gap: spacing.sm },
  multiline: { minHeight: 96, textAlignVertical: 'top' },
  btnRow: { flexDirection: 'row', gap: spacing.sm, marginTop: 4 },
  flexBtn: { flex: 1 },
  previewTitle: { fontSize: 14, fontWeight: '700' },
  previewBody: { fontSize: 12, lineHeight: 19 },
});
