import { SharedRef } from "expo";

export declare class ArtworkRef extends SharedRef {
  alternateText: string | null;
  backgroundColor: string | null;
  maximumHeight: number | null;
  maximumWidth: number | null;
  primaryTextColor: string | null;
  secondaryTextColor: string | null;
  tertiaryTextColor: string | null;
  quaternaryTextColor: string | null;
  url(width: number, height: number): string | null;
}
