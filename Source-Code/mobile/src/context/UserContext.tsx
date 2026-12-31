import React, { createContext, useContext, useMemo, useState } from 'react';
import { DEFAULT_REGION_CODE } from '../config/regions';

export interface CitizenProfile {
  name: string;
  phone: string;
  stateCode: string;
  district: string;
  panchayat: string;
}

interface UserContextValue {
  hasCompletedOnboarding: boolean;
  isGuest: boolean;
  profile: CitizenProfile;
  completeOnboarding: (profile: Partial<CitizenProfile>, asGuest: boolean) => void;
  updateProfile: (patch: Partial<CitizenProfile>) => void;
  continueAsGuest: () => void;
  resetOnboarding: () => void;
}

const DEFAULT_PROFILE: CitizenProfile = {
  name: '',
  phone: '',
  stateCode: DEFAULT_REGION_CODE,
  district: 'Madurai',
  panchayat: '',
};

const UserContext = createContext<UserContextValue | undefined>(undefined);

export const UserProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [hasCompletedOnboarding, setHasCompletedOnboarding] = useState(false);
  const [isGuest, setIsGuest] = useState(true);
  const [profile, setProfile] = useState<CitizenProfile>(DEFAULT_PROFILE);

  const value = useMemo<UserContextValue>(
    () => ({
      hasCompletedOnboarding,
      isGuest,
      profile,
      completeOnboarding: (nextProfile, asGuest) => {
        setProfile((prev) => ({ ...prev, ...nextProfile }));
        setIsGuest(asGuest);
        setHasCompletedOnboarding(true);
      },
      updateProfile: (patch) => {
        setProfile((prev) => ({ ...prev, ...patch }));
        if (patch.name && patch.name.trim().length > 0) {
          setIsGuest(false);
        }
      },
      continueAsGuest: () => {
        setIsGuest(true);
        setHasCompletedOnboarding(true);
      },
      resetOnboarding: () => {
        setHasCompletedOnboarding(false);
      },
    }),
    [hasCompletedOnboarding, isGuest, profile]
  );

  return <UserContext.Provider value={value}>{children}</UserContext.Provider>;
};

export function useUser(): UserContextValue {
  const ctx = useContext(UserContext);
  if (!ctx) {
    throw new Error('useUser must be used within a UserProvider');
  }
  return ctx;
}
