import React from 'react';
import { StyleSheet, View, ViewStyle } from 'react-native';
import { useTheme } from '../theme/ThemeContext';
import { radii, spacing } from '../theme/colors';
import { shadows } from '../theme/typography';

interface AppCardProps {
  children: React.ReactNode;
  variant?: 'elevated' | 'outlined' | 'tinted';
  style?: ViewStyle;
}

export const AppCard: React.FC<AppCardProps> = ({
  children,
  variant = 'outlined',
  style,
}) => {
  const { colors, isDark } = useTheme();

  return (
    <View
      style={[
        styles.card,
        {
          backgroundColor:
            variant === 'tinted'
              ? isDark
                ? colors.surfaceElevated
                : '#EBF5F1'
              : colors.surface,
          borderColor: colors.border,
          borderWidth: variant === 'elevated' ? 0 : 1,
        },
        variant === 'elevated' && !isDark ? shadows.sm : null,
        style,
      ]}
    >
      {children}
    </View>
  );
};

const styles = StyleSheet.create({
  card: {
    borderRadius: radii.md,
    padding: spacing.md,
  },
});
