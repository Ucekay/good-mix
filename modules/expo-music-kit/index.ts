import { useReleasingSharedObject } from "expo-modules-core";
import ExpoMusicKitModule from "./src/ExpoMusicKitModule";
import type { MusicRecentlyPlayedSongRequestRef } from "./src/types/refs/structures/music-recently-played-song-request-ref";
import type { SystemMusicPlayerRef } from "./src/types/refs/system-music-player-ref";

export function useSystemMusicPlayer(): SystemMusicPlayerRef {
  return useReleasingSharedObject(
    () => new ExpoMusicKitModule.systemMusicPlayer(),
    []
  );
}

export function useMusicRecentlyPlayedSongRequest(): MusicRecentlyPlayedSongRequestRef {
  return useReleasingSharedObject(
    (setup?: (request: MusicRecentlyPlayedSongRequestRef) => void) => {
      const request = new ExpoMusicKitModule.musicRecentlyPlayedSongRequest();
      setup?.(request);
      return request;
    },
    []
  );
}
export const getAuthorizationStatus = ExpoMusicKitModule.getAuthorizationStatus;
export const requestAuthorizationAsync =
  ExpoMusicKitModule.requestAuthorizationAsync;
