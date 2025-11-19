import SwiftRs
import Tauri
import UIKit
import WebKit
import GoogleMobileAds

class PingArgs: Decodable {
    let value: String?
}

class AdmobPlugin: Plugin {
    @objc public func ping(_ invoke: Invoke) throws {
        let args = try invoke.parseArgs(PingArgs.self)
        invoke.resolve(["value": args.value ?? ""])
    }
    
    @objc public func adLoad(_ invoke: Invoke) throws {
        
    }
    
    override func load(webview: WKWebView) {
        MobileAds.shared.start()
        
    }
}

@_cdecl("init_plugin_admob")
func initPlugin() -> Plugin {
    return AdmobPlugin()
}
