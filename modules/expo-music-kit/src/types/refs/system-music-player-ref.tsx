import { SharedRef } from "expo";
import type { SongRef } from "./music-items/song-ref";

export declare class SystemMusicPlayerRef extends SharedRef {
  /**
   * Initializes a new system music player instance.
   * @hidden
   */
  constructor();

  /**
   * The current song being played.
   */
  currentSong: SongRef | null;
}
