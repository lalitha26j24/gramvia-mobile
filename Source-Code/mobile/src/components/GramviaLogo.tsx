import React from 'react';
import { StyleSheet, Text, View } from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { useTheme } from '../theme/ThemeContext';
import { useLanguage } from '../i18n/LanguageContext';
import { radii, spacing } from '../theme/colors';

interface GramviaLogoProps {
  size?: 'sm' | 'md' | 'lg';
  showTagline?: boolean;
  inverted?: boolean;
}

export const GramviaLogo: React.FC<GramviaLogoProps> = ({
  size = 'md',
  showTagline = false,
  inverted = false,
}) => {
  const { colors } = useTheme();
  const { t } = useLanguage();

  const iconBox = size === 'sm' ? 36 : size === 'lg' ? 84 : 52;
  const iconSize = size === 'sm' ? 20 : size === 'lg' ? 44 : 28;
  const titleSize = size === 'sm' ? 16 : size === 'lg' ? 32 : 22;

  return (
    <View style={[styles.container, size === 'lg' && styles.centered]}>
      <View
        style={[
          styles.emblem,
          {
            width: iconBox,
            height: iconBox,
            borderRadius: size === 'lg' ? radii.lg : radii.md,
            backgroundColor: inverted ? '#FFFFFF' : colors.primary,
            borderColor: inverted ? 'rgba(255,255,255,0.4)' : colors.secondary,
          },
        ]}
      >
        <Ionicons
          name="leaf"
          size={iconSize}
          color={inverted ? colors.primary : '#FFFFFF'}
        />
        <View
          style={[
            styles.accentDot,
            {
              backgroundColor: inverted ? colors.secondary : '#AEE8D1',
              width: size === 'lg' ? 14 : 8,
              height: size === 'lg' ? 14 : 8,
            },
          ]}
        />
      </View>

      <View style={size === 'lg' ? styles.centeredText : undefined}>
        <Text
          style={[
            styles.wordmark,
            {
              fontSize: titleSize,
              color: inverted ? '#FFFFFF' : colors.text,
            },
          ]}
        >
          {t.appName}
        </Text>
        {showTagline ? (
          <Text
            style={[
              styles.tagline,
              {
                color: inverted ? '#D7F3E7' : colors.textMuted,
                textAlign: size === 'lg' ? 'center' : 'left',
              },
            ]}
          >
            {t.tagline}
          </Text>
        ) : null}
      </View>
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: spacing.sm + 2,
  },
  centered: {
    flexDirection: 'column',
    alignItems: 'center',
    gap: spacing.md,
  },
  centeredText: {
    alignItems: 'center',
  },
  emblem: {
    alignItems: 'center',
    justifyContent: 'center',
    borderWidth: 2,
    position: 'relative',
  },
  accentDot: {
    position: 'absolute',
    bottom: 6,
    right: 6,
    borderRadius: radii.pill,
  },
  wordmark: {
    fontWeight: '800',
    letterSpacing: 1.5,
  },
  tagline: {
    fontSize: 12,
    fontWeight: '500',
    marginTop: 2,
    maxWidth: 260,
    lineHeight: 17,
  },
});
