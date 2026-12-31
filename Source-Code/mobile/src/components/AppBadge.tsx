import React from 'react';
import { StyleSheet, Text, View } from 'react-native';
import { useTheme } from '../theme/ThemeContext';
import { radii } from '../theme/colors';

type BadgeTone = 'primary' | 'secondary' | 'success' | 'warning' | 'danger';

interface AppBadgeProps {
  label: string;
  tone?: BadgeTone;
}

export const AppBadge: React.FC<AppBadgeProps> = ({ label, tone = 'primary' }) => {
  const { colors } = useTheme();

  const colorMap: Record<BadgeTone, string> = {
    primary: colors.primary,
    secondary: colors.secondary,
    success: colors.success,
    warning: colors.warning,
    danger: colors.danger,
  };

  return (
    <View style={[styles.badge, { backgroundColor: `${colorMap[tone]}1F` }]}>
      <Text style={[styles.label, { color: colorMap[tone] }]}>{label}</Text>
    </View>
  );
};

const styles = StyleSheet.create({
  badge: {
    alignSelf: 'flex-start',
    paddingHorizontal: 10,
    paddingVertical: 4,
    borderRadius: radii.pill,
  },
  label: {
    fontSize: 11,
    fontWeight: '700',
    letterSpacing: 0.3,
  },
});
