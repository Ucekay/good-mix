//
//  SystemMusicPlayer.swift
//  Pods
//
//  Created by Yusuke Kimura on 2025/08/14.
//

import ExpoModulesCore
import MusicKit

public class SystemMusicPlayerRef: SharedRef<SystemMusicPlayer> {
    public override var nativeRefType: String {
        "systemMusicPlayer"
    }

    var currentSong: Song? {
        guard let item = ref.queue.currentEntry?.item,
            case .song(let song) = item
        else { return nil }
        return song
    }
}
