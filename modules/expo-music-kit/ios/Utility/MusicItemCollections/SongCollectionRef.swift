//
//  SongCollectionRef.swift
//  Pods
//
//  Created by Yusuke Kimura on 2025/08/14.
//

import ExpoModulesCore
import MusicKit

@available(iOS 16.0, *)
internal final class SongCollectionRef: SharedRef<
    MusicItemCollection<Song>
>
{
    override var nativeRefType: String {
        "songCollection"
    }
}
