import { SharedRef } from "expo";
import type { ArtworkRef } from "../artwork/artwork-ref";
import type { PreviewAssetRef } from "../music-item-attributes/preview-asset-ref";

export declare class SongRef extends SharedRef {
  albumTitle: string | null;
  artistName: string;
  artistURL: string | null;
  artwork: ArtworkRef | null;
  composerName: string | null;
  genreNames: string[];
  id: string;
  isrc: string | null;
  lastPlayedDate: string | null;
  libraryAddedDate: string | null;
  playCount: number | null;
  previewAssets: PreviewAssetRef[] | null;
  releaseDate: string | null;
  title: string;
  trackNumber: number | null;
  url: string | null;
  workName: string | null;
}
