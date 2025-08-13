import { SharedRef } from "expo";
import type { SongRef } from "./music-items/song-ref";

export declare class SongCollectionRef extends SharedRef {
  hasNextBatch: boolean;
  title: string | null;
  getNextBatchAsync(limit?: number): Promise<SongCollectionRef | null>;
  getSongs(): SongRef[];
}
