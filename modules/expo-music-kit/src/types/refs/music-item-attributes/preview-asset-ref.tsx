import { SharedRef } from "expo";
import type { ArtworkRef } from "../artwork/artwork-ref";

export declare class PreviewAssetRef extends SharedRef {
  artwork: ArtworkRef | null;
  hlsURL: string | null;
  url: string | null;
}
