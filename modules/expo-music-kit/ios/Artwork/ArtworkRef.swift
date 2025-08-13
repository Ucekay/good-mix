//
//  ArtworkRef.swift
//  Pods
//
//  Created by Yusuke Kimura on 2025/08/14.
//

import ExpoModulesCore
import MusicKit
import UIKit

internal final class ArtworkRef: SharedRef<Artwork> {
    override var nativeRefType: String {
        "artwork"
    }
}

// MARK: - Internal helpers
internal func cgColorToHexString(_ color: CGColor?) -> String? {
    guard let cg = color else { return nil }
    let uiColor = UIColor(cgColor: cg)
    var r: CGFloat = 0
    var g: CGFloat = 0
    var b: CGFloat = 0
    var a: CGFloat = 0
    guard uiColor.getRed(&r, green: &g, blue: &b, alpha: &a) else {
        return nil
    }
    let ri = Int(round(r * 255))
    let gi = Int(round(g * 255))
    let bi = Int(round(b * 255))
    if a < 1.0 {
        let ai = Int(round(a * 255))
        return String(format: "#%02X%02X%02X%02X", ri, gi, bi, ai)
    } else {
        return String(format: "#%02X%02X%02X", ri, gi, bi)
    }
}
