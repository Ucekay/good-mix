import { requireNativeModule } from "expo";
import type { ExpoMusicKitModule } from "./ExpoMusicKitModule.types";

/**
 * @hidden
 */
export default requireNativeModule<ExpoMusicKitModule>("ExpoMusicKit");
