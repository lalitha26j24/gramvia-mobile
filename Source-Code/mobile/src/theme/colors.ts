export interface AppColors {
  primary: string;        // Deep Green
  primaryLight: string;
  secondary: string;      // Navy Blue
  secondaryLight: string;
  background: string;
  surface: string;
  surfaceElevated: string;
  text: string;
  textMuted: string;
  border: string;
  white: string;
  accent: string;
  success: string;
  warning: string;
  danger: string;
  tabBarBg: string;
  tabBarBorder: string;
  tabActive: string;
  tabInactive: string;
}

export const lightColors: AppColors = {
  primary: '#0B4F3A',
  primaryLight: '#147A5A',
  secondary: '#0F2942',
  secondaryLight: '#1E4366',
  background: '#F4F7F6',
  surface: '#FFFFFF',
  surfaceElevated: '#FFFFFF',
  text: '#0F2942',
  textMuted: '#4E657A',
  border: '#D6E2DD',
  white: '#FFFFFF',
  accent: '#1E8A63',
  success: '#0D7A52',
  warning: '#C97A10',
  danger: '#B42318',
  tabBarBg: '#FFFFFF',
  tabBarBorder: '#D6E2DD',
  tabActive: '#0B4F3A',
  tabInactive: '#5C7285',
};

export const darkColors: AppColors = {
  primary: '#1E8A63',
  primaryLight: '#33B082',
  secondary: '#0F2942',
  secondaryLight: '#244A70',
  background: '#081623',
  surface: '#0F2438',
  surfaceElevated: '#15304A',
  text: '#F2F7F5',
  textMuted: '#A7BAC9',
  border: '#203E59',
  white: '#FFFFFF',
  accent: '#33B082',
  success: '#33B082',
  warning: '#F0A83A',
  danger: '#F06A5E',
  tabBarBg: '#0B1C2C',
  tabBarBorder: '#1E3A54',
  tabActive: '#33B082',
  tabInactive: '#8AA0B2',
};

export const spacing = {
  xs: 4,
  sm: 8,
  md: 16,
  lg: 24,
  xl: 32,
};

export const radii = {
  sm: 8,
  md: 14,
  lg: 20,
  pill: 999,
};
