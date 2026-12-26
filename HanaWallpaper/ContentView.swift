import SwiftUI
import UIKit

struct Wallpaper: Identifiable { let id = UUID(); let title: String; let category: String; let url: String; let colors: [Color] }
struct RemoteWallpaper: Decodable { let title: String; let category: String; let url: String }
let categories = ["卡通动漫","性感美女","成人","文字控","风景建筑","清新可爱","动物萌宠","花草植物","影视精选","节日节气","美食诱惑","创意设计","聊天背景","美女车模","其他"]
func colorsFor(_ c:String)->[Color]{
    switch c {
    case "卡通动漫": return [.pink,.purple]
    case "性感美女","成人": return [.red,.pink]
    case "文字控": return [.brown,.gray]
    case "风景建筑": return [.blue,.purple]
    case "清新可爱": return [.pink,.orange]
    case "动物萌宠": return [.green,.orange]
    case "花草植物": return [.green,.pink]
    case "影视精选": return [.black,.red]
    case "节日节气": return [.red,.orange]
    case "美食诱惑": return [.orange,.red]
    case "创意设计": return [.purple,.cyan]
    case "聊天背景": return [.cyan,.pink]
    case "美女车模": return [.red,.black]
    default: return [.indigo,.purple]
    }
}
// 全部为原生手机竖版图直链（无后期裁切参数）
let rawText = """
动漫精选1|卡通动漫|https://w.wallhaven.cc/full/qr/wallhaven-qrm2zq.jpg
动漫精选2|卡通动漫|https://w.wallhaven.cc/full/w5/wallhaven-w56koq.jpg
动漫精选3|卡通动漫|https://w.wallhaven.cc/full/5y/wallhaven-5yrw55.jpg
动漫精选4|卡通动漫|https://w.wallhaven.cc/full/je/wallhaven-jevmz5.jpg
动漫精选5|卡通动漫|https://w.wallhaven.cc/full/ly/wallhaven-lygm3y.png
动漫精选6|卡通动漫|https://w.wallhaven.cc/full/3q/wallhaven-3qggv6.jpg
动漫精选7|卡通动漫|https://w.wallhaven.cc/full/og/wallhaven-ogyljl.jpg
动漫精选8|卡通动漫|https://w.wallhaven.cc/full/vp/wallhaven-vpe8q5.jpg
时尚写真1|性感美女|https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg?auto=compress&w=1290
时尚写真2|性感美女|https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg?auto=compress&w=1290
时尚写真3|性感美女|https://images.pexels.com/photos/1239291/pexels-photo-1239291.jpeg?auto=compress&w=1290
时尚写真4|性感美女|https://images.pexels.com/photos/1181690/pexels-photo-1181690.jpeg?auto=compress&w=1290
时尚写真5|性感美女|https://images.pexels.com/photos/1043474/pexels-photo-1043474.jpeg?auto=compress&w=1290
时尚写真6|性感美女|https://images.pexels.com/photos/1375736/pexels-photo-1375736.jpeg?auto=compress&w=1290
时尚写真7|性感美女|https://images.pexels.com/photos/1926769/pexels-photo-1926769.jpeg?auto=compress&w=1290
时尚写真8|性感美女|https://images.pexels.com/photos/2043590/pexels-photo-2043590.jpeg?auto=compress&w=1290
性感写真1|成人|https://w.wallhaven.cc/full/3z/wallhaven-3z7xk3.jpg
性感写真2|成人|https://w.wallhaven.cc/full/y8/wallhaven-y8d3qg.jpg
性感写真3|成人|https://w.wallhaven.cc/full/g7/wallhaven-g76yre.jpg
性感写真4|成人|https://w.wallhaven.cc/full/g7/wallhaven-g76zzl.jpg
性感写真5|成人|https://w.wallhaven.cc/full/73/wallhaven-73d26y.jpg
性感写真6|成人|https://w.wallhaven.cc/full/8o/wallhaven-8ow97j.jpg
性感写真7|成人|https://w.wallhaven.cc/full/31/wallhaven-3137rv.jpg
性感写真8|成人|https://w.wallhaven.cc/full/ex/wallhaven-ex6jp8.png
文字·坚强|文字控|https://placehold.co/1290x2796/1a1a2e/ffffff/png?text=Stay+Strong
文字·梦想|文字控|https://placehold.co/1290x2796/2d3436/fdcb6e/png?text=Dream+Big
文字·快乐|文字控|https://placehold.co/1290x2796/e84393/ffffff/png?text=Be+Happy
文字·前进|文字控|https://placehold.co/1290x2796/0984e3/ffffff/png?text=Keep+Going
文字·爱自己|文字控|https://placehold.co/1290x2796/6c5ce7/ffffff/png?text=Love+Yourself
文字·好运|文字控|https://placehold.co/1290x2796/00b894/ffffff/png?text=Good+Vibes
文字·不放弃|文字控|https://placehold.co/1290x2796/d63031/ffffff/png?text=Never+Give+Up
文字·相信|文字控|https://placehold.co/1290x2796/f39c12/ffffff/png?text=Believe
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
let builtInWallpapers: [Wallpaper] = rawText.split(separator:"\n").compactMap{ line in
    let p = line.split(separator:"|",maxSplits:2).map(String.init)
    guard p.count==3 else { return nil }
    return Wallpaper(title:p[0],category:p[1],url:p[2],colors:colorsFor(p[1]))
}

final class FavoritesStore: ObservableObject {
    @Published var titles: Set<String> = [] { didSet { UserDefaults.standard.set(Array(titles),forKey:"favoriteTitles") } }
    init(){ titles = Set(UserDefaults.standard.stringArray(forKey:"favoriteTitles") ?? []) }
    func toggle(_ w:Wallpaper){ if titles.contains(w.title){ titles.remove(w.title) } else { titles.insert(w.title) } }
    func contains(_ w:Wallpaper)->Bool{ titles.contains(w.title) }
}
struct WallpaperImage: View {
    let wallpaper: Wallpaper
    var body: some View {
        AsyncImage(url:URL(string:wallpaper.url)){ img in img.resizable().scaledToFill() }
        placeholder:{ LinearGradient(colors:wallpaper.colors,startPoint:.top,endPoint:.bottom) }
    }
}
struct CardView: View {
    let wallpaper: Wallpaper; let height: CGFloat
    @EnvironmentObject var favs: FavoritesStore
    var body: some View {
        ZStack(alignment:.bottomLeading){
            WallpaperImage(wallpaper:wallpaper).frame(height:height).clipped()
            VStack(alignment:.leading,spacing:2){
                Text(wallpaper.title).font(.headline).foregroundColor(.white)
                Text("原生手机竖版").font(.caption2).foregroundColor(.white.opacity(0.85))
            }.padding(8).background(Color.black.opacity(0.35)).cornerRadius(8).padding(6)
            if favs.contains(wallpaper){
                Image(systemName:"heart.fill").foregroundColor(.pink).padding(8)
                    .frame(maxWidth:.infinity,maxHeight:.infinity,alignment:.topTrailing)
            }
        }.cornerRadius(16)
    }
}
struct WaterfallGrid: View {
    let items: [Wallpaper]
    var body: some View {
        ScrollView{
            LazyVGrid(columns:[GridItem(.flexible(),spacing:10),GridItem(.flexible(),spacing:10)],spacing:10){
                ForEach(Array(items.enumerated()),id:\.offset){ idx,w in
                    NavigationLink{ DetailView(wallpaper:w) } label:{ CardView(wallpaper:w,height: idx % 3 == 0 ? 340 : 260) }.buttonStyle(.plain)
                }
            }.padding(10)
        }
    }
}
struct HomeView: View {
    let wallpapers: [Wallpaper]
    @State private var mode = "最新"
    @State private var shuffled: [Wallpaper] = []
    var displayed: [Wallpaper] {
        switch mode {
        case "热门": return wallpapers.sorted{ $0.title > $1.title }
        case "精选": return wallpapers.filter{ ["卡通动漫","性感美女","成人","文字控"].contains($0.category) }
        case "随机": return shuffled.isEmpty ? wallpapers : shuffled
        default: return wallpapers
        }
    }
    var body: some View {
        NavigationStack{
            VStack(spacing:0){
                HStack(spacing:8){
                    ForEach(["最新","热门","精选"],id:\.self){ m in
                        Button(m){ mode=m }.padding(.horizontal,16).padding(.vertical,7)
                            .background(mode==m ? Color.pink : Color.gray.opacity(0.18))
                            .foregroundColor(mode==m ? .white : .primary).clipShape(Capsule())
                    }
                    Spacer()
                    Button{ shuffled = wallpapers.shuffled(); mode="随机" } label:{ Label("随机刷新",systemImage:"shuffle").font(.subheadline) }.foregroundColor(.pink)
                }.padding(.horizontal,12).padding(.vertical,8)
                WaterfallGrid(items:displayed)
            }.navigationTitle("Hana 壁纸")
        }
    }
}
struct CategoryListView: View {
    let title: String; let items: [Wallpaper]
    var body: some View { WaterfallGrid(items:items).navigationTitle(title).navigationBarTitleDisplayMode(.inline) }
}
struct CategoriesView: View {
    let wallpapers: [Wallpaper]
    var body: some View {
        NavigationStack{
            ScrollView{
                LazyVStack(spacing:14){
                    ForEach(categories,id:\.self){ c in
                        let items = wallpapers.filter{ $0.category==c }
                        if let first = items.first {
                            NavigationLink{ CategoryListView(title:c,items:items) } label:{
                                ZStack(alignment:.bottomLeading){
                                    WallpaperImage(wallpaper:first).frame(height:190).clipped()
                                    HStack{
                                        Text(c).font(.title2.bold()).foregroundColor(.white)
                                        Text("\(items.count) 张").font(.subheadline).foregroundColor(.white.opacity(0.9))
                                        Spacer(); Image(systemName:"chevron.right").foregroundColor(.white)
                                    }.padding(14).background(Color.black.opacity(0.35))
                                }.cornerRadius(18)
                            }.buttonStyle(.plain)
                        }
                    }
                }.padding(12)
            }.navigationTitle("分类")
        }
    }
}
struct SearchView: View {
    let wallpapers: [Wallpaper]
    @State private var query = ""
    var results: [Wallpaper] { query.isEmpty ? wallpapers : wallpapers.filter{ $0.title.contains(query) || $0.category.contains(query) } }
    var body: some View {
        NavigationStack{
            Group{ if results.isEmpty { Text("没有找到相关壁纸").foregroundColor(.secondary) } else { WaterfallGrid(items:results) } }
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
                } else { WaterfallGrid(items:items) }
            }.navigationTitle("我的收藏")
        }
    }
}
struct ContentView: View {
    @State private var wallpapers: [Wallpaper] = builtInWallpapers
    @StateObject private var favs = FavoritesStore()
    var body: some View {
        TabView{
            HomeView(wallpapers:wallpapers).tabItem{ Label("首页",systemImage:"house.fill") }
            CategoriesView(wallpapers:wallpapers).tabItem{ Label("分类",systemImage:"square.grid.2x2.fill") }
            SearchView(wallpapers:wallpapers).tabItem{ Label("搜索",systemImage:"magnifyingglass") }
            FavoritesView(wallpapers:wallpapers).tabItem{ Label("收藏",systemImage:"heart.fill") }
        }.accentColor(.pink).environmentObject(favs).task { await loadRemote() }
    }
    func loadRemote() async {
        guard let url = URL(string:"https://raw.githubusercontent.com/Simple-Hana/hana-wallpaper/main/wallpapers.json") else { return }
        do {
            var request = URLRequest(url:url); request.cachePolicy = .reloadIgnoringLocalCacheData
            let (data, _) = try await URLSession.shared.data(for:request)
            let remote = try JSONDecoder().decode([RemoteWallpaper].self,from:data)
            if !remote.isEmpty { wallpapers = remote.map{ Wallpaper(title:$0.title,category:$0.category,url:$0.url,colors:colorsFor($0.category)) } }
        } catch { wallpapers = builtInWallpapers }
    }
}
struct DetailView: View {
    let wallpaper: Wallpaper
    @EnvironmentObject var favs: FavoritesStore
    @State private var message = ""
    @State private var preview = "锁屏"
    var body: some View {
        ZStack{
            WallpaperImage(wallpaper:wallpaper).ignoresSafeArea()
            if preview=="锁屏" {
                VStack(spacing:4){
                    Text("9:41").font(.system(size:64,weight:.bold)).foregroundColor(.white).shadow(radius:6)
                    Text("12月26日 星期六").font(.headline).foregroundColor(.white).shadow(radius:4)
                    Spacer()
                    HStack{ Image(systemName:"flashlight.off.fill"); Spacer(); Image(systemName:"camera.fill") }.foregroundColor(.white).padding(.horizontal,36).padding(.bottom,110)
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
                Picker("预览",selection:$preview){ Text("原图").tag("原图"); Text("锁屏").tag("锁屏"); Text("桌面").tag("桌面") }
                    .pickerStyle(.segmented).padding(.horizontal,50).padding(.top,6)
                Spacer()
                VStack(spacing:10){
                    Text("\(wallpaper.title) · \(wallpaper.category)").font(.headline).foregroundColor(.white)
                    Text("原生手机竖版壁纸 · 适配 1290 × 2796").font(.caption).foregroundColor(.white.opacity(0.9))
                    HStack(spacing:12){
                        Button{ favs.toggle(wallpaper) } label:{
                            Label(favs.contains(wallpaper) ? "已收藏" : "收藏",systemImage: favs.contains(wallpaper) ? "heart.fill" : "heart")
                                .font(.headline).padding(.vertical,13).frame(maxWidth:.infinity).background(Color.white.opacity(0.92)).foregroundColor(.pink).cornerRadius(14)
                        }
                        Button{ save() } label:{
                            Label("保存到相册",systemImage:"arrow.down.to.line")
                                .font(.headline).padding(.vertical,13).frame(maxWidth:.infinity).background(Color.pink).foregroundColor(.white).cornerRadius(14)
                        }
                    }
                    if !message.isEmpty { Text(message).font(.subheadline).foregroundColor(.white) }
                }.padding(16).background(Color.black.opacity(0.38)).cornerRadius(20).padding(.horizontal,12).padding(.bottom,10)
            }
        }.navigationTitle(wallpaper.title).navigationBarTitleDisplayMode(.inline)
    }
    func save(){
        guard let url=URL(string:wallpaper.url) else { return }
        message="下载原图…"
        URLSession.shared.dataTask(with:url){ data,_,_ in
            DispatchQueue.main.async{
                if let data, let img=UIImage(data:data){ UIImageWriteToSavedPhotosAlbum(img,nil,nil,nil); message="已保存到相册，去设置里设为壁纸吧" }
                else { message="下载失败，检查网络再试" }
            }
        }.resume()
    }
}
