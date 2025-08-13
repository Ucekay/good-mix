import { SharedRef } from "expo";
import type { MusicRecentlyPlayedSongResponseRef } from "./music-recently-played-song-response-ref";

export declare class MusicRecentlyPlayedSongRequestRef extends SharedRef {
  limit: number | null;
  offset: number | null;
  setLimit(limit: number): void;
  setOffset(offset: number): void;
  getResponseAsync(): Promise<MusicRecentlyPlayedSongResponseRef>;
}
