import React, { useState } from 'react';
import { NavigationContainer } from '@react-navigation/native';
import { SafeAreaProvider } from 'react-native-safe-area-context';
import { StatusBar } from 'expo-status-bar';
import { ThemeProvider } from './src/theme/ThemeContext';
import { LanguageProvider } from './src/i18n/LanguageContext';
import { UserProvider, useUser } from './src/context/UserContext';
import { AppNavigator } from './src/navigation/AppNavigator';
import { SplashScreenView } from './src/components/SplashScreenView';
import { OnboardingScreen } from './src/screens/OnboardingScreen';

const AppShell: React.FC = () => {
  const [showSplash, setShowSplash] = useState(true);
  const { hasCompletedOnboarding } = useUser();

  if (showSplash) {
    return (
      <>
        <StatusBar style="light" />
        <SplashScreenView onFinish={() => setShowSplash(false)} />
      </>
    );
  }

  if (!hasCompletedOnboarding) {
    return (
      <>
        <StatusBar style="auto" />
        <OnboardingScreen />
      </>
    );
  }

  return (
    <>
      <StatusBar style="light" />
      <NavigationContainer>
        <AppNavigator />
      </NavigationContainer>
    </>
  );
};

export default function App() {
  return (
    <SafeAreaProvider>
      <ThemeProvider>
        <LanguageProvider>
          <UserProvider>
            <AppShell />
          </UserProvider>
        </LanguageProvider>
      </ThemeProvider>
    </SafeAreaProvider>
  );
}
