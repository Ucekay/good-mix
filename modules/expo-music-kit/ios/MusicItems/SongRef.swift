//
//  SongRef.swift
//  Pods
//
//  Created by Yusuke Kimura on 2025/08/14.
//

import ExpoModulesCore
import MusicKit

internal final class SongRef: SharedRef<Song> {
    override var nativeRefType: String {
        "song"
    }
}
