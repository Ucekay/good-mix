import ExpoModulesCore
import MusicKit
import UIKit

@available(iOS 16.4, *)
public class ExpoMusicKitModule: Module {
    // Each module class must implement the definition function. The definition consists of components
    // that describes the module's functionality and behavior.
    // See https://docs.expo.dev/modules/module-api for more details about available components.
    public func definition() -> ModuleDefinition {

        Function("getAuthorizationStatus") { () -> String in
            return MusicAuthorization.currentStatus.rawValue
        }

        AsyncFunction("requestAuthorizationAsync") { () -> String in
            guard MusicAuthorization.currentStatus != .authorized else {
                return MusicAuthorization.currentStatus.rawValue
            }
            let status = await MusicAuthorization.request()
            return status.rawValue
        }

        Class("Song", SongRef.self) {
            Property("albumTitle") { (song: SongRef) -> String? in
                return song.ref.albumTitle
            }
            // albums

            Property("artistName") { (song: SongRef) -> String in
                return song.ref.artistName
            }

            Property("artistURL") { (song: SongRef) -> String? in
                song.ref.artistURL?.absoluteString
            }

            // artists

            Property("artwork") { (song: SongRef) -> ArtworkRef? in
                guard let artwork = song.ref.artwork else { return nil }
                return ArtworkRef(artwork)
            }

            // attribution
            // audioVariants

            Property("composerName") { (song: SongRef) -> String? in
                return song.ref.composerName
            }

            // composers
            // contentRating
            // duration
            // editorialNOtes

            Property("genreNames") { (song: SongRef) -> [String] in
                return song.ref.genreNames
            }

            // genres
            //hasLyrics

            Property("id") { (song: SongRef) -> String in
                return song.ref.id.rawValue
            }

            // isAppleDigitalMaster

            Property("isrc") { (song: SongRef) -> String? in
                return song.ref.isrc
            }

            Property("lastPlayedDate") { (song: SongRef) -> String? in
                return song.ref.lastPlayedDate?.formatted()
            }

            Property("libraryAddedDate") { (song: SongRef) -> String? in
                song.ref.libraryAddedDate?.formatted()
            }

            // movementCount
            // movementName
            // movementNumber
            // musicVideos

            Property("playCount") { (song: SongRef) -> Int? in
                return song.ref.playCount
            }

            Property("previewAssets") { (song: SongRef) -> [PreviewAssetRef]? in
                guard let previewAssets = song.ref.previewAssets else {
                    return nil
                }
                return previewAssets.map { previewAsset in
                    PreviewAssetRef(previewAsset)
                }
            }

            Property("releaseDate") { (song: SongRef) -> String? in
                return song.ref.releaseDate?.formatted()
            }

            // station

            Property("title") { (song: SongRef) -> String in
                return song.ref.title
            }

            Property("trackNumber") { (song: SongRef) -> Int? in
                return song.ref.trackNumber
            }

            Property("url") { (song: SongRef) -> String? in
                return song.ref.url?.absoluteString
            }

            Property("workName") { (song: SongRef) -> String? in
                return song.ref.workName
            }
        }

        Class("PreviewAsset", PreviewAssetRef.self) {
            Property("artwork") {
                (previewAsset: PreviewAssetRef) -> ArtworkRef? in
                guard let artwork = previewAsset.ref.artwork else { return nil }
                return ArtworkRef(artwork)
            }

            Property("hlsURL") { (previewAsset: PreviewAssetRef) -> String? in
                return previewAsset.ref.hlsURL?.absoluteString
            }

            Property("url") { (previewAsset: PreviewAssetRef) -> String? in
                return previewAsset.ref.url?.absoluteString
            }
        }

        Class("SystemMusicPlayer", SystemMusicPlayerRef.self) {
            Constructor { () -> SystemMusicPlayerRef in
                let systemMusicPlayer = SystemMusicPlayer.shared
                return SystemMusicPlayerRef(systemMusicPlayer)
            }
            Property("currentSong") {
                (player: SystemMusicPlayerRef) -> SongRef? in
                guard let currentSong = player.currentSong else { return nil }
                return SongRef(currentSong)
            }
        }

        Class("Artwork", ArtworkRef.self) {
            Property("alternateText") {
                (artwork: ArtworkRef) -> String? in
                return artwork.ref.alternateText
            }

            Property("backgroundColor") {
                (artwork: ArtworkRef) -> String? in
                return cgColorToHexString(artwork.ref.backgroundColor)
            }

            Property("maximumHeight") {
                (artwork: ArtworkRef) -> Int? in
                return artwork.ref.maximumHeight
            }

            Property("maximumWidth") {
                (artwork: ArtworkRef) -> Int? in
                return artwork.ref.maximumWidth
            }

            Property("primaryTextColor") {
                (artwork: ArtworkRef) -> String? in
                return cgColorToHexString(artwork.ref.primaryTextColor)
            }

            Property("secondaryTextColor") {
                (artwork: ArtworkRef) -> String? in
                return cgColorToHexString(artwork.ref.secondaryTextColor)
            }

            Property("tertiaryTextColor") {
                (artwork: ArtworkRef) -> String? in
                return cgColorToHexString(artwork.ref.tertiaryTextColor)
            }

            Property("quaternaryTextColor") {
                (artwork: ArtworkRef) -> String? in
                return cgColorToHexString(artwork.ref.quaternaryTextColor)
            }

            Function("url") {
                (artwork: ArtworkRef, width: Int, height: Int) -> String? in
                return artwork.ref.url(width: width, height: height)?
                    .absoluteString
            }
        }

        Class(
            "MusicRecentlyPlayedSongRequest",
            MusicRecentlyPlayedSongRequestRef.self
        ) {
            Constructor {
                let request = MusicRecentlyPlayedRequest<Song>()
                return MusicRecentlyPlayedSongRequestRef(request)
            }

            Property("limit") {
                (request: MusicRecentlyPlayedSongRequestRef) -> Int? in
                guard let limit = request.ref.limit else { return nil }
                return limit
            }.set {
                (request: MusicRecentlyPlayedSongRequestRef, limit: Int) in
                request.ref.limit = limit
            }

            Property("offset") {
                (request: MusicRecentlyPlayedSongRequestRef) -> Int? in
                guard let offset = request.ref.offset else { return nil }
                return offset
            }.set {
                (request: MusicRecentlyPlayedSongRequestRef, offset: Int) in
                request.ref.offset = offset
            }

            Function("setLimit") {
                (request: MusicRecentlyPlayedSongRequestRef, limit: Int) in
                request.ref.limit = limit
            }

            Function("setOffset") {
                (request: MusicRecentlyPlayedSongRequestRef, offset: Int) in
                request.ref.offset = offset
            }

            AsyncFunction("getResponseAsync") {
                (request: MusicRecentlyPlayedSongRequestRef) async throws
                    -> MusicRecentlyPlayedSongResponseRef in
                let response = try await request.ref.response()
                return MusicRecentlyPlayedSongResponseRef(response)
            }
        }

        Class(
            "MusicRecentlyPlayedSongResponse",
            MusicRecentlyPlayedSongResponseRef.self
        ) {
            Property("items") {
                (response: MusicRecentlyPlayedSongResponseRef)
                    -> SongCollectionRef in
                return SongCollectionRef(response.ref.items)
            }
        }

        Class("SongCollection", SongCollectionRef.self) {
            Property("hasNextBatch") {
                (collection: SongCollectionRef) -> Bool in
                return collection.ref.hasNextBatch
            }

            Property("title") {
                (collection: SongCollectionRef) -> String? in
                return collection.ref.title
            }

            AsyncFunction("getNextBatchAsync") {
                (collection: SongCollectionRef, limit: Int?) async throws
                    -> SongCollectionRef? in
                let ref = collection.ref
                if ref.hasNextBatch {
                    let nextBatch = try await ref.nextBatch(limit: limit)
                    if let next = nextBatch {
                        return SongCollectionRef(next)
                    } else {
                        return nil
                    }
                } else {
                    return nil
                }
            }

            Function("getSongs") {
                (collection: SongCollectionRef) -> [SongRef] in
                return collection.ref.map {
                    song in
                    return SongRef(song)
                }
            }
        }

        // Sets the name of the module that JavaScript code will use to refer to the module. Takes a string as an argument.
        // Can be inferred from module's class name, but it's recommended to set it explicitly for clarity.
        // The module will be accessible from `requireNativeModule('ExpoMusicKit')` in JavaScript.
        // Name("ExpoMusicKit")

        // Sets constant properties on the module. Can take a dictionary or a closure that returns a dictionary.
        // Constants([
        // 	"PI": Double.pi
        // ])

        // Defines event names that the module can send to JavaScript.
        // Events("onChange")

        // Defines a JavaScript synchronous function that runs the native code on the JavaScript thread.
        // Function("hello") {
        // 	return "Hello world! 👋"
        // }

        // Defines a JavaScript function that always returns a Promise and whose native code
        // is by default dispatched on the different thread than the JavaScript runtime runs on.
        // AsyncFunction("setValueAsync") { (value: String) in
        // 	// Send an event to JavaScript.
        // 	self.sendEvent(
        // 		"onChange",
        // 		[
        // 			"value": value
        // 		])
        // }

        // Enables the module to be used as a native view. Definition components that are accepted as part of the
        // view definition: Prop, Events.
        // View(ExpoMusicKitView.self) {
        //   // Defines a setter for the `url` prop.
        //   Prop("url") { (view: ExpoMusicKitView, url: URL) in
        //     if view.webView.url != url {
        //       view.webView.load(URLRequest(url: url))
        //     }
        //   }

        //   Events("onLoad")
        // }
    }
}
