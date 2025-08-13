import { NativeModule } from "expo";
import type { ArtworkRef } from "./types/refs/artwork/artwork-ref";
import type { SongRef } from "./types/refs/music-items/song-ref";
import type { MusicRecentlyPlayedSongRequestRef } from "./types/refs/structures/music-recently-played-song-request-ref";
import type { MusicRecentlyPlayedSongResponseRef } from "./types/refs/structures/music-recently-played-song-response-ref";
import type { SystemMusicPlayerRef } from "./types/refs/system-music-player-ref";

export declare class ExpoMusicKitModule extends NativeModule {
  getAuthorizationStatus(): string;
  requestAuthorizationAsync(): Promise<string>;
  readonly song: typeof SongRef;
  readonly artwork: typeof ArtworkRef;
  readonly systemMusicPlayer: typeof SystemMusicPlayerRef;
  readonly musicRecentlyPlayedSongRequest: typeof MusicRecentlyPlayedSongRequestRef;
  readonly musicRecentlyPlayedSongResponse: typeof MusicRecentlyPlayedSongResponseRef;
}
