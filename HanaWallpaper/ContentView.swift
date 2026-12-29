import SwiftUI
import Photos
import UIKit
import ImageIO

struct Wallpaper: Identifiable { let id = UUID(); let title: String; let category: String; let url: String; let colors: [Color] }
struct RemoteWallpaper: Decodable { let title: String; let category: String; let url: String }
let categories = ["人物","动漫","文字","静物","其他"]; func normalizedCategory(_ c:String)->String{ if categories.contains(c){return c}; if c.contains("动漫")||c.contains("卡通"){return "动漫"}; if c.contains("文字"){return "文字"}; if c.contains("静物")||c.contains("美食")||c.contains("花草"){return "静物"}; if c.contains("美女")||c.contains("成人")||c.contains("车模")||c.contains("明星")||c.contains("帅哥")||c.contains("人物"){return "人物"}; return "其他" }
func colorsFor(_ c:String)->[Color]{
    switch c {
    case "人物": return [.red,.pink]
    case "动漫": return [.pink,.purple]
    case "文字": return [.indigo,.purple]
    case "静物": return [.orange,.red]
    default: return [.blue,.purple]
    }
}
let rawTextOld = """
动漫精选1|卡通动漫|https://w.wallhaven.cc/full/qr/wallhaven-qrm2zq.jpg
动漫精选2|卡通动漫|https://w.wallhaven.cc/full/w5/wallhaven-w56koq.jpg
动漫精选3|卡通动漫|https://w.wallhaven.cc/full/5y/wallhaven-5yrw55.jpg
动漫精选4|卡通动漫|https://w.wallhaven.cc/full/je/wallhaven-jevmz5.jpg
动漫精选5|卡通动漫|https://w.wallhaven.cc/full/ly/wallhaven-lygm3y.png
动漫精选6|卡通动漫|https://w.wallhaven.cc/full/3q/wallhaven-3qggv6.jpg
动漫精选7|卡通动漫|https://w.wallhaven.cc/full/og/wallhaven-ogyljl.jpg
动漫精选8|卡通动漫|https://w.wallhaven.cc/full/vp/wallhaven-vpe8q5.jpg
时尚写真1|性感美女|https://w.wallhaven.cc/full/z8/wallhaven-z87q6y.jpg
时尚写真2|性感美女|https://w.wallhaven.cc/full/1j/wallhaven-1jyzm9.jpg
时尚写真3|性感美女|https://w.wallhaven.cc/full/2e/wallhaven-2ew7ey.jpg
时尚写真4|性感美女|https://w.wallhaven.cc/full/k7/wallhaven-k7p2pm.jpg
时尚写真5|性感美女|https://w.wallhaven.cc/full/l8/wallhaven-l8m72y.jpg
时尚写真6|性感美女|https://w.wallhaven.cc/full/5y/wallhaven-5yvz7y.jpg
时尚写真7|性感美女|https://w.wallhaven.cc/full/qz/wallhaven-qzm8rr.jpg
时尚写真8|性感美女|https://w.wallhaven.cc/full/ox/wallhaven-oxl8km.jpg
性感写真1|成人|https://w.wallhaven.cc/full/3z/wallhaven-3z7xk3.jpg
性感写真2|成人|https://w.wallhaven.cc/full/y8/wallhaven-y8d3qg.jpg
性感写真3|成人|https://w.wallhaven.cc/full/g7/wallhaven-g76yre.jpg
性感写真4|成人|https://w.wallhaven.cc/full/g7/wallhaven-g76zzl.jpg
性感写真5|成人|https://w.wallhaven.cc/full/73/wallhaven-73d26y.jpg
性感写真6|成人|https://w.wallhaven.cc/full/8o/wallhaven-8ow97j.jpg
性感写真7|成人|https://w.wallhaven.cc/full/31/wallhaven-3137rv.jpg
性感写真8|成人|https://w.wallhaven.cc/full/ex/wallhaven-ex6jp8.png
心向阳光，不负时光|文字控|https://w.wallhaven.cc/full/76/wallhaven-76qkg3.png
慢慢来，比较快|文字控|https://w.wallhaven.cc/full/rd/wallhaven-rdrg6m.jpg
山高路远，独善其身|文字控|https://w.wallhaven.cc/full/45/wallhaven-45v5o1.jpg
热爱可抵岁月漫长|文字控|https://w.wallhaven.cc/full/l8/wallhaven-l8vkqq.jpg
今天也要加油呀|文字控|https://w.wallhaven.cc/full/vg/wallhaven-vg3ddp.png
万事胜意，未来可期|文字控|https://w.wallhaven.cc/full/md/wallhaven-md65j8.jpg
保持热爱，奔赴山海|文字控|https://w.wallhaven.cc/full/8g/wallhaven-8gd69k.jpg
生活明朗，万物可爱|文字控|https://w.wallhaven.cc/full/d8/wallhaven-d8z3vj.jpg
风景1|风景建筑|https://w.wallhaven.cc/full/zp/wallhaven-zp26po.png
风景2|风景建筑|https://w.wallhaven.cc/full/8g/wallhaven-8gpmgk.png
风景3|风景建筑|https://w.wallhaven.cc/full/e8/wallhaven-e8rl88.jpg
风景4|风景建筑|https://w.wallhaven.cc/full/ml/wallhaven-mlrel9.jpg
可爱1|清新可爱|https://w.wallhaven.cc/full/3z/wallhaven-3z828y.jpg
可爱2|清新可爱|https://w.wallhaven.cc/full/we/wallhaven-wedwm7.jpg
可爱3|清新可爱|https://w.wallhaven.cc/full/j3/wallhaven-j382vy.jpg
可爱4|清新可爱|https://w.wallhaven.cc/full/72/wallhaven-72mzpy.jpg
动物1|动物萌宠|https://w.wallhaven.cc/full/7p/wallhaven-7pwypo.jpg
动物2|动物萌宠|https://w.wallhaven.cc/full/m3/wallhaven-m3wx3m.jpg
动物3|动物萌宠|https://w.wallhaven.cc/full/2y/wallhaven-2yz22m.jpg
动物4|动物萌宠|https://w.wallhaven.cc/full/9d/wallhaven-9dpmgd.jpg
花草1|花草植物|https://w.wallhaven.cc/full/21/wallhaven-21kkdm.jpg
花草2|花草植物|https://w.wallhaven.cc/full/rq/wallhaven-rqoy6m.jpg
花草3|花草植物|https://w.wallhaven.cc/full/6o/wallhaven-6o85wx.jpg
花草4|花草植物|https://w.wallhaven.cc/full/6d/wallhaven-6d2qqw.jpg
影视1|影视精选|https://w.wallhaven.cc/full/2e/wallhaven-2em87y.jpg
影视2|影视精选|https://w.wallhaven.cc/full/21/wallhaven-21ddp6.jpg
影视3|影视精选|https://w.wallhaven.cc/full/13/wallhaven-13km6l.jpg
影视4|影视精选|https://w.wallhaven.cc/full/3l/wallhaven-3lsyzy.jpg
节日1|节日节气|https://w.wallhaven.cc/full/dp/wallhaven-dp3mzl.jpg
节日2|节日节气|https://w.wallhaven.cc/full/p2/wallhaven-p28j33.jpg
节日3|节日节气|https://w.wallhaven.cc/full/6q/wallhaven-6qk2jx.jpg
节日4|节日节气|https://w.wallhaven.cc/full/3z/wallhaven-3zrzdd.jpg
美食1|美食诱惑|https://w.wallhaven.cc/full/3q/wallhaven-3q5oz9.jpg
美食2|美食诱惑|https://w.wallhaven.cc/full/g7/wallhaven-g7q6we.jpg
美食3|美食诱惑|https://w.wallhaven.cc/full/v9/wallhaven-v9xlk8.jpg
美食4|美食诱惑|https://w.wallhaven.cc/full/9o/wallhaven-9oer21.jpg
创意1|创意设计|https://w.wallhaven.cc/full/vg/wallhaven-vg3ddp.png
创意2|创意设计|https://w.wallhaven.cc/full/md/wallhaven-md65j8.jpg
创意3|创意设计|https://w.wallhaven.cc/full/8g/wallhaven-8gd69k.jpg
创意4|创意设计|https://w.wallhaven.cc/full/d8/wallhaven-d8z3vj.jpg
聊天背景1|聊天背景|https://w.wallhaven.cc/full/76/wallhaven-76qkg3.png
聊天背景2|聊天背景|https://w.wallhaven.cc/full/rd/wallhaven-rdrg6m.jpg
聊天背景3|聊天背景|https://w.wallhaven.cc/full/45/wallhaven-45v5o1.jpg
聊天背景4|聊天背景|https://w.wallhaven.cc/full/l8/wallhaven-l8vkqq.jpg
车模1|美女车模|https://w.wallhaven.cc/full/13/wallhaven-137oq3.jpg
车模2|美女车模|https://w.wallhaven.cc/full/yx/wallhaven-yxrxrx.jpg
车模3|美女车模|https://w.wallhaven.cc/full/zy/wallhaven-zyjx6v.jpg
车模4|美女车模|https://w.wallhaven.cc/full/e7/wallhaven-e7o988.jpg
太空1|其他|https://w.wallhaven.cc/full/45/wallhaven-45v5o1.jpg
太空2|其他|https://w.wallhaven.cc/full/je/wallhaven-je93gy.jpg
太空3|其他|https://w.wallhaven.cc/full/rr/wallhaven-rrjevq.png
太空4|其他|https://w.wallhaven.cc/full/47/wallhaven-47dyd3.jpg
"""
let rawText = "动漫精选1|卡通动漫|https://pic.netbian.com/uploads/allimg/261224/112119-1798082479640a.jpg 动漫精选2|卡通动漫|https://pic.netbian.com/uploads/allimg/261202/222124-17962212845b67.jpg 动漫精选3|卡通动漫|https://pic.netbian.com/uploads/allimg/261202/151710-179619583087c9.jpg 动漫精选4|卡通动漫|https://pic.netbian.com/uploads/allimg/261118/233753-17950162730927.jpg 动漫精选5|卡通动漫|https://pic.netbian.com/uploads/allimg/261113/110705-1794539225a1fb.jpg 动漫精选6|卡通动漫|https://pic.netbian.com/uploads/allimg/261113/102725-1794536845c024.jpg 动漫精选7|卡通动漫|https://pic.netbian.com/uploads/allimg/261010/123946-1791607186e4d4.jpg 动漫精选8|卡通动漫|https://pic.netbian.com/uploads/allimg/260922/190900-1790075340e3d4.jpg 时尚写真1|性感美女|https://pic.netbian.com/uploads/allimg/261217/213302-179751438280fd.jpg 时尚写真2|性感美女|https://pic.netbian.com/uploads/allimg/261208/224705-1796741225c9f5.jpg 时尚写真3|性感美女|https://pic.netbian.com/uploads/allimg/261207/204932-1796647772cd7e.jpg 时尚写真4|性感美女|https://pic.netbian.com/uploads/allimg/261207/215049-1796651449e09c.jpg 时尚写真5|性感美女|https://pic.netbian.com/uploads/allimg/261110/213057-1794317457abe3.jpg 时尚写真6|性感美女|https://pic.netbian.com/uploads/allimg/261109/161826-1794212306fa81.jpg 时尚写真7|性感美女|https://pic.netbian.com/uploads/allimg/261102/101308-179358558829a7.jpg 时尚写真8|性感美女|https://pic.netbian.com/uploads/allimg/261024/203813-1792845493748c.jpg 性感写真1|成人|https://pic.netbian.com/uploads/allimg/261221/231802-179786628203ae.jpg 性感写真2|成人|https://pic.netbian.com/uploads/allimg/261206/215917-1796565557ac1a.jpg 性感写真3|成人|https://pic.netbian.com/uploads/allimg/261127/230614-1795791974fd64.jpg 性感写真4|成人|https://pic.netbian.com/uploads/allimg/261127/230230-1795791750635d.jpg 性感写真5|成人|https://pic.netbian.com/uploads/allimg/261020/215739-179250465930f5.jpg 性感写真6|成人|https://pic.netbian.com/uploads/allimg/261020/215047-1792504247c15a.jpg 性感写真7|成人|https://pic.netbian.com/uploads/allimg/261012/170327-17917958073edb.jpg 性感写真8|成人|https://pic.netbian.com/uploads/allimg/260915/225811-1789484291ef10.jpg 心向阳光，不负时光|文字控|https://pic.netbian.com/uploads/allimg/261217/213736-1797514656cf71.jpg 慢慢来，比较快|文字控|https://pic.netbian.com/uploads/allimg/261207/215441-179665168122ef.jpg 山高路远，独善其身|文字控|https://pic.netbian.com/uploads/allimg/261130/110657-1796008017cf75.jpg 热爱可抵岁月漫长|文字控|https://pic.netbian.com/uploads/allimg/261127/231529-17957925294ebb.jpg 今天也要加油呀|文字控|https://pic.netbian.com/uploads/allimg/261217/215150-179751551037c0.jpg 万事胜意，未来可期|文字控|https://pic.netbian.com/uploads/allimg/261217/215038-17975154388659.jpg 保持热爱，奔赴山海|文字控|https://pic.netbian.com/uploads/allimg/261217/214938-17975153783781.jpg 生活明朗，万物可爱|文字控|https://pic.netbian.com/uploads/allimg/261206/230224-179656934468ef.jpg 风景1|风景建筑|https://pic.netbian.com/uploads/allimg/261217/213736-1797514656cf71.jpg 风景2|风景建筑|https://pic.netbian.com/uploads/allimg/261207/215441-179665168122ef.jpg 风景3|风景建筑|https://pic.netbian.com/uploads/allimg/261130/110657-1796008017cf75.jpg 风景4|风景建筑|https://pic.netbian.com/uploads/allimg/261127/231529-17957925294ebb.jpg 可爱1|清新可爱|https://pic.netbian.com/uploads/allimg/261026/130751-1792991271c785.jpg 可爱2|清新可爱|https://pic.netbian.com/uploads/allimg/261026/130521-17929911212dce.jpg 可爱3|清新可爱|https://pic.netbian.com/uploads/allimg/261018/201458-17923256985a84.jpg 可爱4|清新可爱|https://pic.netbian.com/uploads/allimg/261018/201243-17923255638509.jpg 动物1|动物萌宠|https://pic.netbian.com/uploads/allimg/261026/130751-1792991271c785.jpg 动物2|动物萌宠|https://pic.netbian.com/uploads/allimg/261026/130521-17929911212dce.jpg 动物3|动物萌宠|https://pic.netbian.com/uploads/allimg/261018/201458-17923256985a84.jpg 动物4|动物萌宠|https://pic.netbian.com/uploads/allimg/261018/201243-17923255638509.jpg 花草1|花草植物|https://pic.netbian.com/uploads/allimg/261217/213736-1797514656cf71.jpg 花草2|花草植物|https://pic.netbian.com/uploads/allimg/261207/215441-179665168122ef.jpg 花草3|花草植物|https://pic.netbian.com/uploads/allimg/261130/110657-1796008017cf75.jpg 花草4|花草植物|https://pic.netbian.com/uploads/allimg/261127/231529-17957925294ebb.jpg 影视1|影视精选|https://pic.netbian.com/uploads/allimg/261004/221233-17911231538c7f.jpg 影视2|影视精选|https://pic.netbian.com/uploads/allimg/260928/222739-1790605659e2fc.jpg 影视3|影视精选|https://pic.netbian.com/uploads/allimg/260924/201349-179025202950d1.jpg 影视4|影视精选|https://pic.netbian.com/uploads/allimg/260924/155745-1790236665c4ce.jpg 节日1|节日节气|https://pic.netbian.com/uploads/allimg/261108/235442-1794153282a330.jpg 节日2|节日节气|https://pic.netbian.com/uploads/allimg/260924/153046-17902350464cb0.jpg 节日3|节日节气|https://pic.netbian.com/uploads/allimg/261204/200947-1796386187989f.jpg 节日4|节日节气|https://pic.netbian.com/uploads/allimg/261120/210812-17951800927bfd.jpg 美食1|美食诱惑|https://pic.netbian.com/uploads/allimg/261208/173400-1796722440ab4f.jpg 美食2|美食诱惑|https://pic.netbian.com/uploads/allimg/261206/221530-17965665307fff.jpg 美食3|美食诱惑|https://pic.netbian.com/uploads/allimg/261011/154844-1791704924f661.jpg 美食4|美食诱惑|https://pic.netbian.com/uploads/allimg/260917/225309-17896567899a4c.jpg 创意1|创意设计|https://pic.netbian.com/uploads/allimg/261217/215150-179751551037c0.jpg 创意2|创意设计|https://pic.netbian.com/uploads/allimg/261217/215038-17975154388659.jpg 创意3|创意设计|https://pic.netbian.com/uploads/allimg/261217/214938-17975153783781.jpg 创意4|创意设计|https://pic.netbian.com/uploads/allimg/261206/230224-179656934468ef.jpg 聊天1|聊天背景|https://pic.netbian.com/uploads/allimg/261120/215328-179518280884fe.jpg 聊天2|聊天背景|https://pic.netbian.com/uploads/allimg/261120/214427-1795182267b4cd.jpg 聊天3|聊天背景|https://pic.netbian.com/uploads/allimg/261120/211223-179518034364df.jpg 聊天4|聊天背景|https://pic.netbian.com/uploads/allimg/261120/210409-17951798492f39.jpg 车模1|美女车模|https://pic.netbian.com/uploads/allimg/261126/102236-17956597569b92.jpg 车模2|美女车模|https://pic.netbian.com/uploads/allimg/261018/200925-1792325365e166.jpg 车模3|美女车模|https://pic.netbian.com/uploads/allimg/260915/224753-17894836732aff.jpg 车模4|美女车模|https://pic.netbian.com/uploads/allimg/260915/175236-17894659569e3f.jpg 其他1|其他|https://pic.netbian.com/uploads/allimg/261208/173400-1796722440ab4f.jpg 其他2|其他|https://pic.netbian.com/uploads/allimg/261206/221530-17965665307fff.jpg 其他3|其他|https://pic.netbian.com/uploads/allimg/261011/154844-1791704924f661.jpg 其他4|其他|https://pic.netbian.com/uploads/allimg/260917/225309-17896567899a4c.jpg"; let builtInWallpapers: [Wallpaper] = rawTextOld.split(separator:" ").compactMap{ line in
    let p = line.split(separator:"|",maxSplits:2).map(String.init)
    guard p.count==3 else { return nil }
    return Wallpaper(title:p[0],category:normalizedCategory(p[1]),url:p[2],colors:colorsFor(normalizedCategory(p[1])))
}

final class ImageCache {
    static let shared = NSCache<NSString,UIImage>()
    static func request(_ url:URL)->URLRequest{
        var r = URLRequest(url:url); r.timeoutInterval = 60
        r.setValue("https://pic.netbian.com/",forHTTPHeaderField:"Referer")
        r.setValue("Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15",forHTTPHeaderField:"User-Agent")
        return r
    }
    static func downsample(_ data:Data,maxPixel:CGFloat)->UIImage?{
        let opts: [CFString:Any] = [kCGImageSourceCreateThumbnailFromImageAlways:true,kCGImageSourceCreateThumbnailWithTransform:true,kCGImageSourceThumbnailMaxPixelSize:maxPixel]
        guard let src = CGImageSourceCreateWithData(data as CFData,nil),
              let cg = CGImageSourceCreateThumbnailAtIndex(src,0,opts as CFDictionary) else { return UIImage(data:data) }
        return UIImage(cgImage:cg)
    }
    static func cached(_ urlString:String,maxPixel:CGFloat)->UIImage?{ shared.object(forKey:"\(urlString)#\(Int(maxPixel))" as NSString) }; static func preload(_ urls:[String]){ for u in urls{ Task(priority:.utility){ _ = await load(u,maxPixel:480); _ = await load(u,maxPixel:2796) } } }; static func load(_ urlString:String,maxPixel:CGFloat) async -> UIImage? {
        let key = "\(urlString)#\(Int(maxPixel))" as NSString
        if let hit = shared.object(forKey:key){ return hit }
        let urls = ImageLoader.candidates(urlString, maxPixel: maxPixel); guard !urls.isEmpty else { return nil }
        for url in urls {
            do {
                let (data,resp) = try await ImageLoader.session.data(for:ImageLoader.request(url))
                if let http = resp as? HTTPURLResponse, http.statusCode != 200 { ImageLoader.record(urlString, "HTTP\(http.statusCode) \(url.host ?? "")"); throw URLError(.badServerResponse) }
                if let img = downsample(data,maxPixel:maxPixel){ shared.setObject(img,forKey:key); return img } else { ImageLoader.record(urlString, "非图片\(data.count)B \(url.host ?? "")") }
            } catch {
                if Task.isCancelled { return nil }
            }
        }
        return nil
    }
}
struct WallpaperImage: View {
    let wallpaper: Wallpaper
    var maxPixel: CGFloat = 480; var fallbacks: [Wallpaper] = []
    @State private var image: UIImage? = nil
    @State private var failed = false
    @State private var retry = 0
    var body: some View {
        GeometryReader{ geo in
            ZStack{
                LinearGradient(colors:wallpaper.colors,startPoint:.top,endPoint:.bottom)
                if let image {
                Image(uiImage:image).resizable().aspectRatio(contentMode:.fill).frame(width:geo.size.width,height:geo.size.height).clipped()
                        .frame(width:geo.size.width,height:geo.size.height).clipped()
                } else if failed {
                    VStack(spacing:6){ Image(systemName:"photo").font(.title2); Text("加载失败 \(ImageLoader.errorText(wallpaper.url)) 点按重试").font(.caption2).multilineTextAlignment(.center).padding(4) }.foregroundColor(.white)
                } else {
                    ProgressView().tint(.white)
                }
                if false {
                    Color.black.opacity(0.28)
                    Text(wallpaper.title).font(.system(size:26,weight:.bold)).foregroundColor(.white)
                        .multilineTextAlignment(.center).shadow(radius:6).padding(.horizontal,14)
                }
            }.frame(width:geo.size.width,height:geo.size.height).clipped()
        }
        .clipped().contentShape(Rectangle())
         
        .task(id:"\(wallpaper.url)#\(retry)#\(fallbacks.first?.url ?? "")"){ failed=false; image=ImageCache.cached(wallpaper.url,maxPixel:maxPixel) ?? ImageCache.cached(wallpaper.url,maxPixel:480); for w in [wallpaper]+fallbacks{ if Task.isCancelled{return}; if image==nil{ image=await ImageCache.load(w.url,maxPixel:480) }; let full=await ImageCache.load(w.url,maxPixel:maxPixel); if Task.isCancelled{return}; if let full{ image=full; failed=false; return }; if image != nil{ return } }
            // 先小图后大图
            failed = (image == nil)
        }
    }
}
final class FavoritesStore: ObservableObject {
    @Published var titles: Set<String> = [] { didSet { UserDefaults.standard.set(Array(titles),forKey:"favoriteTitles") } }
    @Published var liked: Set<String> = [] { didSet { UserDefaults.standard.set(Array(liked),forKey:"likedTitles") } }
    init(){
        titles = Set(UserDefaults.standard.stringArray(forKey:"favoriteTitles") ?? [])
        liked = Set(UserDefaults.standard.stringArray(forKey:"likedTitles") ?? [])
    }
    func toggle(_ w:Wallpaper){ if titles.contains(w.title){ titles.remove(w.title) } else { titles.insert(w.title) } }
    func contains(_ w:Wallpaper)->Bool{ titles.contains(w.title) }
    func toggleLike(_ w:Wallpaper){ if liked.contains(w.title){ liked.remove(w.title) } else { liked.insert(w.title) } }
    func isLiked(_ w:Wallpaper)->Bool{ liked.contains(w.title) }
}
struct CardView: View {
    let wallpaper: Wallpaper; let height: CGFloat
    @EnvironmentObject var favs: FavoritesStore
    var body: some View {
        ZStack(alignment:.bottomLeading){
            WallpaperImage(wallpaper:wallpaper).frame(maxWidth:.infinity,maxHeight:.infinity)
            EmptyView()
                
            if favs.contains(wallpaper){
                Image(systemName:"heart.fill").foregroundColor(.pink).padding(7)
                    .frame(maxWidth:.infinity,maxHeight:.infinity,alignment:.topTrailing)
            }
        }.frame(maxWidth:.infinity).frame(height:height).cornerRadius(6).clipped().contentShape(Rectangle())
    }
}
struct WaterfallGrid: View {
    let items: [Wallpaper]
    var columns: Int = 3
    var body: some View {
        ScrollView{
            LazyVGrid(columns:Array(repeating:GridItem(.flexible(),spacing:7),count:columns),spacing:7){
                ForEach(Array(items.enumerated()),id:\.offset){ idx,w in
                    NavigationLink{ DetailPagerView(items:items, initial:w) } label:{
                        CardView(wallpaper:w,height: columns==3 ? 220 : 300)
                    }.buttonStyle(.plain)
                }
            }.padding(8)
        }
    }
}
struct HomeView: View {
    let wallpapers: [Wallpaper]
    @State private var mode = "猜你喜欢"
    var onRefresh: () async -> Void = {}; var displayed: [Wallpaper] { dedupedWallpapers(displayedRaw) }; var displayedRaw: [Wallpaper] {
        switch mode {
        case "每日推荐": return Array(wallpapers.prefix(27))
        case "热门头像": return wallpapers.filter{ ["清新可爱","动物萌宠","卡通动漫"].contains($0.category) }
        case "最新壁纸": return Array(wallpapers.reversed())
        default: return wallpapers.filter{ ["卡通动漫","美女车模","成人","文字控"].contains($0.category) } + wallpapers.filter{ !["卡通动漫","美女车模","成人","文字控"].contains($0.category) }
        }
    }
    var body: some View {
        NavigationStack{
            VStack(spacing:0){
                ScrollView(.horizontal,showsIndicators:false){
                    HStack(spacing:18){
                        ForEach(["猜你喜欢","每日推荐","热门头像","最新壁纸"],id:\.self){ m in
                            Button(m){ mode=m }
                                .font(.headline).foregroundColor(mode==m ? .pink : .primary)
                                .padding(.vertical,6)
                                .overlay(alignment:.bottom){ if mode==m { Capsule().fill(Color.pink).frame(height:3) } }
                        }
                    }.padding(.horizontal,14)
                }
                HStack{
                    Text("今日更新").font(.subheadline.bold())
                    Text("+27").font(.subheadline.bold()).foregroundColor(.pink)
                    Spacer()
                    Text("共 \(wallpapers.count) 张 · 原生手机竖版").font(.caption).foregroundColor(.secondary)
                }.padding(.horizontal,14).padding(.vertical,8)
                WaterfallGrid(items:displayed,columns:3).refreshable{ await onRefresh() }
            }.navigationTitle("Hana 壁纸")
        }
    }
}
struct CategoryListView: View {
    let title: String; let items: [Wallpaper]
    var body: some View { WaterfallGrid(items:items,columns:3).navigationTitle(title).navigationBarTitleDisplayMode(.inline) }
}
struct CategoriesView: View {
    let wallpapers: [Wallpaper]
    var body: some View {
        NavigationStack{
            List{
                ForEach(categories,id:\.self){ c in
                    let items = wallpapers.filter{ $0.category==c }
                    if let first = items.first {
                        NavigationLink{ CategoryListView(title:c,items:items) } label:{
                            ZStack(alignment:.bottomLeading){
                                WallpaperImage(wallpaper:first,fallbacks:Array(items.dropFirst().prefix(8))).id(first.url).frame(maxWidth:.infinity).frame(height:170).clipped()
                                HStack{
                                    Text(c).font(.title2.bold()).foregroundColor(.white)
                                    Text("\(items.count) 张").font(.subheadline).foregroundColor(.white.opacity(0.9))
                                    Spacer()
                                }.padding(14).frame(maxWidth:.infinity,alignment:.leading).background(Color.black.opacity(0.35))
                            }.frame(maxWidth:.infinity).frame(height:170).cornerRadius(16).clipped().contentShape(Rectangle())
                        }
                        .listRowInsets(EdgeInsets(top:6,leading:12,bottom:6,trailing:12))
                        .listRowSeparator(.hidden)
                    }
                }
            }.listStyle(.plain).navigationTitle("分类")
        }
    }
}
struct SearchView: View {
    let wallpapers: [Wallpaper]
    @State private var query = ""
    var results: [Wallpaper] { query.isEmpty ? wallpapers : wallpapers.filter{ $0.title.contains(query) || $0.category.contains(query) } }
    var body: some View {
        NavigationStack{
            Group{ if results.isEmpty { Text("没有找到相关壁纸").foregroundColor(.secondary) } else { WaterfallGrid(items:results,columns:3) } }
            .navigationTitle("搜索").searchable(text:$query,prompt:"搜动漫、美女、文字…")
        }
    }
}
struct FavoritesView: View {
    let wallpapers: [Wallpaper]
    @EnvironmentObject var favs: FavoritesStore
    var items: [Wallpaper] { wallpapers.filter{ favs.contains($0) } }
    var body: some View {
        NavigationStack{
            Group{
                if items.isEmpty {
                    VStack(spacing:10){ Image(systemName:"heart").font(.largeTitle).foregroundColor(.pink); Text("还没有收藏，去首页点开壁纸收藏吧").foregroundColor(.secondary) }
                } else { WaterfallGrid(items:items,columns:3) }
            }.navigationTitle("我的收藏")
        }
    }
}
struct ContentView: View {
    @State private var wallpapers: [Wallpaper] = builtInWallpapers
    @StateObject private var favs = FavoritesStore()
    var body: some View {
        TabView{
            HomeView(wallpapers:wallpapers, onRefresh:{ await loadRemote() }).tabItem{ Label("首页",systemImage:"house.fill") }
            CategoriesView(wallpapers:wallpapers).tabItem{ Label("分类",systemImage:"square.grid.2x2.fill") }
            SearchView(wallpapers:wallpapers).tabItem{ Label("搜索",systemImage:"magnifyingglass") }
            FavoritesView(wallpapers:wallpapers).tabItem{ Label("收藏",systemImage:"heart.fill") }
        }.accentColor(.pink).environmentObject(favs).task { await loadRemote() }
    }
    func loadRemote() async {
        guard let url = URL(string:"https://cdn.jsdmirror.com/gh/Simple-Hana/hana-wallpaper@main/wallpapers.json") else { return }
        do {
            var request = URLRequest(url:url); request.cachePolicy = .reloadIgnoringLocalCacheData; request.timeoutInterval = 10
            let (data, _) = try await URLSession.shared.data(for:request)
            let remote = try JSONDecoder().decode([RemoteWallpaper].self,from:data)
            if !remote.isEmpty { let seen = Set(builtInWallpapers.map { $0.url }); let extra = remote.filter { !seen.contains($0.url) }.map { Wallpaper(title:$0.title,category:normalizedCategory($0.category),url:$0.url,colors:colorsFor(normalizedCategory($0.category))) }; wallpapers = dedupedWallpapers(builtInWallpapers + extra) }
        } catch { wallpapers = builtInWallpapers }
    }
}
struct DetailPagerView: View { let items:[Wallpaper]; @State private var selection:String; init(items:[Wallpaper], initial:Wallpaper){ var seen=Set<String>(); self.items=items.filter{ seen.insert($0.url).inserted }; _selection=State(initialValue:initial.url) }; var body: some View { TabView(selection:$selection){ ForEach(items){ w in DetailView(wallpaper:w).tag(w.url) } }.tabViewStyle(.page(indexDisplayMode:.never)).ignoresSafeArea().task(id:selection){ if let i=items.firstIndex(where:{$0.url==selection}){ ImageCache.preload([i-1,i+1].filter{items.indices.contains($0)}.map{items[$0].url}) } } } }; struct DetailView: View {
    let wallpaper: Wallpaper
    @EnvironmentObject var favs: FavoritesStore
    @Environment(\.dismiss) private var dismiss; @State private var message = ""
    @State private var preview = "原图"
    @State private var showPreview = false
    var body: some View {
        ZStack{
            WallpaperImage(wallpaper:wallpaper,maxPixel:2796).ignoresSafeArea()
            if preview=="锁屏" {
                VStack(spacing:4){
                    Text("9:41").font(.system(size:64,weight:.bold)).foregroundColor(.white).shadow(radius:6)
                    Text("12月26日 星期六").font(.headline).foregroundColor(.white).shadow(radius:4)
                    Spacer()
                    HStack{ Image(systemName:"flashlight.off.fill"); Spacer(); Image(systemName:"camera.fill") }.foregroundColor(.white).padding(.horizontal,36).padding(.bottom,150)
                }.padding(.top,70)
            } else if preview=="桌面" {
                VStack{
                    LazyVGrid(columns:Array(repeating:GridItem(.flexible()),count:4),spacing:22){
                        ForEach(0..<24,id:\.self){ _ in RoundedRectangle(cornerRadius:14).fill(Color.white.opacity(0.55)).frame(width:56,height:56) }
                    }.padding(.horizontal,28).padding(.top,90)
                    Spacer()
                }
            }
            VStack{
                Spacer()
                if !message.isEmpty {
                    Text(message).font(.subheadline).foregroundColor(.white)
                        .padding(.horizontal,14).padding(.vertical,8).background(Color.black.opacity(0.45)).cornerRadius(16).padding(.bottom,10)
                }
                HStack(spacing:0){
                    Button{ save() } label:{
                        VStack(spacing:4){ Image(systemName:"arrow.down.to.line").font(.title3); Text("下载").font(.caption) }
                            .foregroundColor(.white).frame(maxWidth:.infinity)
                    }
                    Button{ showPreview = true } label:{
                        VStack(spacing:4){ Image(systemName:"eye").font(.title3); Text("预览").font(.caption) }
                            .foregroundColor(.white).frame(maxWidth:.infinity)
                    }
                    Button{ favs.toggle(wallpaper) } label:{
                        VStack(spacing:4){ Image(systemName: favs.contains(wallpaper) ? "star.fill" : "star").font(.title3); Text("收藏").font(.caption) }
                            .foregroundColor(favs.contains(wallpaper) ? .yellow : .white).frame(maxWidth:.infinity)
                    }
                }
                .padding(.vertical,12)
                .background(Color.black.opacity(0.45))
                .cornerRadius(20)
                .padding(.horizontal,12)
                .padding(.bottom,24)
            }
        }
        .navigationTitle("").navigationBarTitleDisplayMode(.inline)
        .toolbar(.hidden,for:.tabBar).toolbar(.hidden,for:.navigationBar).statusBarHidden(true).ignoresSafeArea().overlay(alignment:.topLeading){ Button{ dismiss() } label:{ Image(systemName:"chevron.left").font(.headline).foregroundColor(.white).padding(11).background(Color.black.opacity(0.35)).clipShape(Circle()) }.padding(.leading,14).padding(.top,52) }
        .confirmationDialog("预览",isPresented:$showPreview,titleVisibility:.hidden){
            Button("桌面预览"){ preview="桌面" }
            Button("锁屏预览"){ preview="锁屏" }
            Button("取消",role:.cancel){}
        }
    }
    func renderTextWallpaper() -> UIImage {
        let size = CGSize(width:1290,height:2796)
        return UIGraphicsImageRenderer(size:size).image{ ctx in
            let colors = [UIColor(red:0.10,green:0.10,blue:0.25,alpha:1).cgColor,UIColor(red:0.45,green:0.20,blue:0.65,alpha:1).cgColor] as CFArray
            if let grad = CGGradient(colorsSpace:CGColorSpaceCreateDeviceRGB(),colors:colors,locations:[0,1]){
                ctx.cgContext.drawLinearGradient(grad,start:.zero,end:CGPoint(x:0,y:size.height),options:[])
            }
            let para = NSMutableParagraphStyle(); para.alignment = .center; para.lineSpacing = 30
            let attrs: [NSAttributedString.Key:Any] = [.font:UIFont.boldSystemFont(ofSize:120),.foregroundColor:UIColor.white,.paragraphStyle:para]
            let rect = CGRect(x:90,y:size.height/2-320,width:size.width-180,height:640)
            (wallpaper.title as NSString).draw(in:rect,withAttributes:attrs)
        }
    }
        func save() {
        message = "正在保存到相册…"
        let urlString = wallpaper.url
        Task { @MainActor in
            var image: UIImage? = nil
            for px in [2796,2400,2000,1800,1600,1400,1290,1200,1080,900,800,720,640,540] { if let c = ImageCache.cached(urlString, maxPixel: CGFloat(px)) { image = c; break } }
            if image == nil || (image?.size.height ?? 0) < 1600 {
                if let downloaded = await Self.downloadWithRetry(urlString) { image = downloaded }
                else if image == nil { message = "下载失败：网络超时或图源不可达，请重试"; return }
                else { message = "原图下载超时，已改用缓存图保存…" }
            }
            guard let img = image else { message = "下载失败，请重试"; return }
            let sized = Self.centerCrop(img, to: CGSize(width: 1290, height: 2796))
            PHPhotoLibrary.requestAuthorization(for: .addOnly) { status in
                guard status == .authorized || status == .limited else { DispatchQueue.main.async { message = "保存失败：请在设置中允许访问相册" }; return }
                PHPhotoLibrary.shared().performChanges({ PHAssetChangeRequest.creationRequestForAsset(from: sized) }) { ok, _ in
                    DispatchQueue.main.async { message = ok ? "已保存到相册（1290×2796）" : "保存失败，请重试" }
                }
            }
        }
    }
    static func downloadWithRetry(_ s: String) async -> UIImage? {
        for attempt in 0..<2 {
            for u in ImageLoader.candidates(s, maxPixel: 2796).prefix(4) {
                var req = URLRequest(url: u); req.timeoutInterval = 12; req.setValue("Mozilla/5.0", forHTTPHeaderField: "User-Agent")
                if let (data, resp) = try? await URLSession.shared.data(for: req), (resp as? HTTPURLResponse)?.statusCode == 200, let img = UIImage(data: data) { return img }
            }
            if attempt == 0 { try? await Task.sleep(nanoseconds: 1000000000) }
        }
        return nil
    }
    static func centerCrop(_ img: UIImage, to size: CGSize) -> UIImage {
        let format = UIGraphicsImageRendererFormat(); format.scale = 1
        return UIGraphicsImageRenderer(size: size, format: format).image { _ in
            let scale = max(size.width / img.size.width, size.height / img.size.height)
            let w = img.size.width * scale; let h = img.size.height * scale
            img.draw(in: CGRect(x: (size.width - w) / 2, y: (size.height - h) / 2, width: w, height: h))
        }
    }
}

func dedupedWallpapers(_ items: [Wallpaper]) -> [Wallpaper] { var seen = Set<String>(); return items.filter { seen.insert($0.url).inserted } }

