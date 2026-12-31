import React from 'react';
import { createBottomTabNavigator } from '@react-navigation/bottom-tabs';
import { Ionicons } from '@expo/vector-icons';
import { useTheme } from '../theme/ThemeContext';
import { useLanguage } from '../i18n/LanguageContext';
import { RootTabParamList } from '../types';
import { HomeScreen } from '../screens/HomeScreen';
import { PlaceholderScreen } from '../screens/PlaceholderScreen';
import { ProfileScreen } from '../screens/ProfileScreen';

const Tab = createBottomTabNavigator<RootTabParamList>();

export const AppNavigator: React.FC = () => {
  const { colors } = useTheme();
  const { t } = useLanguage();

  return (
    <Tab.Navigator
      screenOptions={({ route }) => ({
        headerShown: false,
        tabBarActiveTintColor: colors.tabActive,
        tabBarInactiveTintColor: colors.tabInactive,
        tabBarStyle: {
          backgroundColor: colors.tabBarBg,
          borderTopColor: colors.tabBarBorder,
          height: 64,
          paddingBottom: 8,
          paddingTop: 6,
        },
        tabBarLabelStyle: {
          fontSize: 11,
          fontWeight: '600',
        },
        tabBarIcon: ({ color, size, focused }) => {
          const icons: Record<keyof RootTabParamList, [keyof typeof Ionicons.glyphMap, keyof typeof Ionicons.glyphMap]> = {
            Home: ['home', 'home-outline'],
            Services: ['grid', 'grid-outline'],
            AIAssistant: ['sparkles', 'sparkles-outline'],
            ReportIssues: ['megaphone', 'megaphone-outline'],
            MyActivity: ['time', 'time-outline'],
            Profile: ['person', 'person-outline'],
          };
          const [activeIcon, inactiveIcon] = icons[route.name];
          return <Ionicons name={focused ? activeIcon : inactiveIcon} size={size} color={color} />;
        },
      })}
    >
      <Tab.Screen name="Home" component={HomeScreen} options={{ title: t.tabs.home }} />
      <Tab.Screen
        name="Services"
        options={{ title: t.tabs.services }}
      >
        {() => (
          <PlaceholderScreen
            title={t.services.title}
            subtitle={t.services.subtitle}
            icon="grid-outline"
          />
        )}
      </Tab.Screen>
      <Tab.Screen
        name="AIAssistant"
        options={{ title: t.tabs.aiAssistant }}
      >
        {() => (
          <PlaceholderScreen
            title={t.aiAssistant.title}
            subtitle={t.aiAssistant.subtitle}
            icon="sparkles-outline"
          />
        )}
      </Tab.Screen>
      <Tab.Screen
        name="ReportIssues"
        options={{ title: t.tabs.reportIssues }}
      >
        {() => (
          <PlaceholderScreen
            title={t.reportIssues.title}
            subtitle={t.reportIssues.subtitle}
            icon="megaphone-outline"
          />
        )}
      </Tab.Screen>
      <Tab.Screen
        name="MyActivity"
        options={{ title: t.tabs.myActivity }}
      >
        {() => (
          <PlaceholderScreen
            title={t.myActivity.title}
            subtitle={t.myActivity.subtitle}
            icon="time-outline"
          />
        )}
      </Tab.Screen>
      <Tab.Screen name="Profile" component={ProfileScreen} options={{ title: t.tabs.profile }} />
    </Tab.Navigator>
  );
};
