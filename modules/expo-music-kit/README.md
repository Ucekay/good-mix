# expo-music-kit

> Expo 向けに Apple MusicKit (iOS) の一部機能を React Native/Expo 環境から安全に扱うためのモジュールです。システムミュージックプレイヤーの参照や、最近再生アイテムの取得リクエストをフックと型付きリファレンスで提供します。

## 目次

- 概要
- 特長
- 必要要件
- 使い方
- API リファレンス
- 型定義

## 概要

iOS の MusicKit にブリッジし、React Hooks と型安全なリファレンスオブジェクトを通じて、システムプレイヤーの現在曲や、最近再生データの取得リクエストを扱えるようにします。Android は対象外です。

## 特長

- iOS の MusicKit を Expo アプリから利用するためのブリッジ
- React フックベースの API（参照はライフサイクルと連動して自動解放）
- 型安全なリファレンス（`Song`, `Artwork`, `SongCollection` など）
- 最小限で明確な責務（再生中楽曲参照、最近再生の取得リクエストなど）
- Android は非対応（iOS 専用）

## 必要要件

- iOS 16.4 以上
- Android: 非対応

## 使い方

```ts
import { useMusicRecentlyPlayedSongRequest } from "expo-music-kit"

// リクエスト参照を生成し、setup コールバックで初期設定
const request = useMusicRecentlyPlayedSongRequest((req) => {
  req.limit = /* number */
  req.offset = /* number */
})

// レスポンス参照を取得
const response = await request.getResponseAsync()

// 結果のコレクションから楽曲一覧にアクセス
const collection = response.items
const songs = collection.getSongs()

// 追加ページがある場合は次バッチを取得
if (collection.hasNextBatch) {
  const next = await collection.getNextBatchAsync(/* optional limit */)
  // ...
}
```

- 前提: iOS の認可フローを満たしていること（MusicKit の権限獲得）。
- 生成: フックで `MusicRecentlyPlayedSongRequestRef` を生成し、`setup` で初期設定。
- 実行: `await request.getResponseAsync()` で `MusicRecentlyPlayedSongResponseRef` を取得。
- 取得(曲): `response.items` から `SongCollectionRef` を受け取り、`getSongs()` で `SongRef[]` を取得。
- ページング: `hasNextBatch` を確認し、必要に応じて `getNextBatchAsync` を利用。

## API リファレンス

公開 API の一覧と簡単な説明を記載してください（引数・戻り値の詳細は必要に応じて別途）。

- フック

  - `useSystemMusicPlayer(): SystemMusicPlayerRef`
    - システムのミュージックプレイヤーへの参照を返します。現在の楽曲情報などにアクセスできます。
  - `useMusicRecentlyPlayedSongRequest(setup?: (request: MusicRecentlyPlayedSongRequestRef) => void): MusicRecentlyPlayedSongRequestRef`
    - 最近再生した楽曲を取得するためのリクエスト参照を生成します。`setup` で `limit` や `offset` を初期設定できます。

- リファレンス（主なプロパティ/メソッド）

  - `SystemMusicPlayerRef`
    - `currentSong: SongRef | null` — 現在再生中の楽曲。
  - `MusicRecentlyPlayedSongRequestRef`
    - `limit: number | null` — 取得件数の上限。
    - `offset: number | null` — 取得の開始位置。
    - `getResponseAsync(): Promise<MusicRecentlyPlayedSongResponseRef>` — レスポンス参照を取得。
  - `MusicRecentlyPlayedSongResponseRef`
    - `items: SongCollectionRef` — 取得結果のコレクション。
  - `SongCollectionRef`
    - `hasNextBatch: boolean` — 次の取得バッチの有無。
    - `title: string | null` — コレクションのタイトル。
    - `getNextBatchAsync(limit?: number): Promise<SongCollectionRef | null>` — 次バッチを取得。
    - `getSongs(): SongRef[]` — 曲一覧を取得。
  - `SongRef`
    - 楽曲メタ情報への参照。代表的なプロパティを以下に示します。
    - `albumTitle: string | null`
    - `artistName: string`
    - `artistURL: string | null`
    - `artwork: ArtworkRef | null`
    - `composerName: string | null`
    - `genreNames: string[]`
    - `id: string`
    - `isrc: string | null`
    - `lastPlayedDate: string | null`
    - `libraryAddedDate: string | null`
    - `playCount: number | null`
    - `previewAssets: PreviewAssetRef[] | null`
    - `releaseDate: string | null`
    - `title: string`
    - `trackNumber: number | null`
    - `url: string | null`
    - `workName: string | null`
  - `ArtworkRef`
    - `alternateText: string | null`
    - `backgroundColor: string | null`
    - `maximumHeight: number | null`
    - `maximumWidth: number | null`
    - `primaryTextColor: string | null`
    - `secondaryTextColor: string | null`
    - `tertiaryTextColor: string | null`
    - `quaternaryTextColor: string | null`
    - `url(width: number, height: number): string | null` — 指定サイズの画像 URL。
  - `PreviewAssetRef`
    - `artwork: ArtworkRef | null`, `hlsURL: string | null`, `url: string | null`

- ネイティブモジュール（内部）
  - `getAuthorizationStatus(): string` — 認可ステータスの取得。
  - `requestAuthorizationAsync(): Promise<string>` — 認可の要求。

## 設定 / オプション

カスタマイズ可能な設定項目を箇条書きで整理してください（値の例は省略）。

## 型定義

実装に基づく主な型の概要です。

```ts
// Hooks
export function useSystemMusicPlayer(): SystemMusicPlayerRef;
export function useMusicRecentlyPlayedSongRequest(
  setup?: (request: MusicRecentlyPlayedSongRequestRef) => void
): MusicRecentlyPlayedSongRequestRef;

// Refs
export declare class SystemMusicPlayerRef {
  constructor(); // @hidden
  currentSong: SongRef | null;
}

export declare class MusicRecentlyPlayedSongRequestRef {
  limit: number | null;
  offset: number | null;
  getResponseAsync(): Promise<MusicRecentlyPlayedSongResponseRef>;
}

export declare class MusicRecentlyPlayedSongResponseRef {
  items: SongCollectionRef;
}

export declare class SongCollectionRef {
  hasNextBatch: boolean;
  title: string | null;
  getNextBatchAsync(limit?: number): Promise<SongCollectionRef | null>;
  getSongs(): SongRef[];
}

export declare class SongRef {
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

export declare class ArtworkRef {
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

export declare class PreviewAssetRef {
  artwork: ArtworkRef | null;
  hlsURL: string | null;
  url: string | null;
}
```
