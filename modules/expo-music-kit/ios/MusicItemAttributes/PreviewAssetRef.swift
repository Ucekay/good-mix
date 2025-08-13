//
//  PreviewAsset.swift
//  Pods
//
//  Created by Yusuke Kimura on 2025/08/14.
//

import ExpoModulesCore
import MusicKit

internal final class PreviewAssetRef: SharedRef<PreviewAsset> {
    override var nativeRefType: String {
        "previewAsset"
    }
}

