import Flutter
import TikTokBusinessSDK
import Foundation

struct FetchDeferredDeeplinkHandler {
    static func handle(call: FlutterMethodCall, result: @escaping FlutterResult) {
        TikTokBusiness.fetchDeferredDeeplink { url, error in
            if let error = error {
                result(FlutterError(
                    code: "FETCH_DEFERRED_DEEPLINK_ERROR",
                    message: error.localizedDescription,
                    details: nil
                ))
            } else if let url = url {
                result(url.absoluteString)
            } else {
                result(nil)
            }
        }
    }
}
