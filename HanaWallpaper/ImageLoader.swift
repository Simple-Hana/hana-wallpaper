import Foundation
import UIKit
import os

/// 图片加载：彼岸图直链会被 WAF 返回 JS 检查页（非图片），故优先走仓库镜像图
/// （Actions 预抓取的缩略/详情图，经 jsDelivr 多镜像分发），原图直链作最后兜底。
enum ImageLoader {
    static let log = Logger(subsystem: "HanaWallpaper", category: "ImageLoader")

    static let session: URLSession = {
        let cfg = URLSessionConfiguration.default
        cfg.httpMaximumConnectionsPerHost = 8
        cfg.timeoutIntervalForRequest = 10
        cfg.timeoutIntervalForResource = 40
        cfg.requestCachePolicy = .returnCacheDataElseLoad
        cfg.urlCache = URLCache(memoryCapacity: 32 * 1024 * 1024,
                                diskCapacity: 256 * 1024 * 1024)
        cfg.waitsForConnectivity = false
        return URLSession(configuration: cfg)
    }()

    private static var errors: [String: String] = [:]
    private static let lock = NSLock()

    static func record(_ key: String, _ message: String) {
        lock.lock(); errors[key] = message; lock.unlock()
        log.error("image load failed \(key, privacy: .public): \(message, privacy: .public)")
    }

    static func errorText(_ key: String) -> String {
        lock.lock(); defer { lock.unlock() }
        return errors[key] ?? "网络"
    }

    /// 候选源依次尝试：jsDelivr 三镜像 -> raw -> 彼岸图原图。
    /// 列表用 thumb（540px），详情用 full（1080px），避免大图全量下载/解码。
    static func candidates(_ urlString: String, maxPixel: CGFloat) -> [URL] {
        guard let original = URL(string: urlString) else { return [] }
        let name = original.deletingPathExtension().lastPathComponent + ".jpg"
        guard name.hasPrefix("wallhaven-") else {
            return [original]
        }
        let kind = maxPixel <= 700 ? "thumb" : "full"
        let path = "gh/Simple-Hana/hana-wallpaper@main/images/\(kind)/\(name)"
        var urls: [URL] = []
        for host in ["cdn.jsdmirror.com", "fastly.jsdelivr.net", "gcore.jsdelivr.net", "cdn.jsdelivr.net"] {
            if let u = URL(string: "https://\(host)/\(path)") { urls.append(u) }
        }
        if let u = URL(string: "https://raw.githubusercontent.com/Simple-Hana/hana-wallpaper/main/images/\(kind)/\(name)") {
            urls.append(u)
        }
        urls.append(original)
        return urls
    }

    static func request(_ url: URL) -> URLRequest {
        var req = URLRequest(url: url)
        req.timeoutInterval = url.host == "pic.netbian.com" ? 10 : 8
        req.setValue("Mozilla/5.0 (iPhone; CPU iPhone OS 17_4 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Mobile/15E148 Safari/604.1",
                     forHTTPHeaderField: "User-Agent")
        req.setValue("image/avif,image/webp,image/jpeg,image/png,*/*;q=0.8",
                     forHTTPHeaderField: "Accept")
        req.setValue("zh-CN,zh;q=0.9", forHTTPHeaderField: "Accept-Language")
        if url.host == "pic.netbian.com" {
            req.setValue("https://pic.netbian.com/", forHTTPHeaderField: "Referer")
        }
        return req
    }
}
