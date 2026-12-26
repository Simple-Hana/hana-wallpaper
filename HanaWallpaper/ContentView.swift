import SwiftUI
import UIKit

struct Wallpaper: Identifiable {
    let id = UUID(); let title: String; let category: String; let url: String; let colors: [Color]
}
struct RemoteWallpaper: Decodable { let title: String; let category: String; let url: String }
let categories = ["卡通动漫","性感美女","文字控","风景建筑","清新可爱","动物萌宠","花草植物","影视精选","节日节气","美食诱惑","创意设计","聊天背景","美女车模","其他"]
func u(_ id:String)->String{"https://images.unsplash.com/\(id)?q=90&w=1290&h=2796&auto=format&fit=crop"}
func colorsFor(_ category:String)->[Color]{
    switch category {
    case "卡通动漫": return [.pink,.purple]
    case "性感美女": return [.red,.pink]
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
let rawWallpapers: [(String,String,String)] = [
 ("动漫精选1","卡通动漫","https://w.wallhaven.cc/full/qr/wallhaven-qrm2zq.jpg"),("动漫精选2","卡通动漫","https://w.wallhaven.cc/full/w5/wallhaven-w56koq.jpg"),("动漫精选3","卡通动漫","https://w.wallhaven.cc/full/5y/wallhaven-5yrw55.jpg"),("动漫精选4","卡通动漫","https://w.wallhaven.cc/full/je/wallhaven-jevmz5.jpg"),("动漫精选5","卡通动漫","https://w.wallhaven.cc/full/ly/wallhaven-lygm3y.png"),("动漫精选6","卡通动漫","https://w.wallhaven.cc/full/3q/wallhaven-3qggv6.jpg"),("动漫精选7","卡通动漫","https://w.wallhaven.cc/full/og/wallhaven-ogyljl.jpg"),("动漫精选8","卡通动漫","https://w.wallhaven.cc/full/vp/wallhaven-vpe8q5.jpg"),
 ("时尚写真1","性感美女","https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg?auto=compress&w=1290&h=2796&fit=crop"),("时尚写真2","性感美女","https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg?auto=compress&w=1290&h=2796&fit=crop"),("时尚写真3","性感美女","https://images.pexels.com/photos/1239291/pexels-photo-1239291.jpeg?auto=compress&w=1290&h=2796&fit=crop"),("时尚写真4","性感美女","https://images.pexels.com/photos/1181690/pexels-photo-1181690.jpeg?auto=compress&w=1290&h=2796&fit=crop"),("时尚写真5","性感美女","https://images.pexels.com/photos/1043474/pexels-photo-1043474.jpeg?auto=compress&w=1290&h=2796&fit=crop"),("时尚写真6","性感美女","https://images.pexels.com/photos/1375736/pexels-photo-1375736.jpeg?auto=compress&w=1290&h=2796&fit=crop"),("时尚写真7","性感美女","https://images.pexels.com/photos/1926769/pexels-photo-1926769.jpeg?auto=compress&w=1290&h=2796&fit=crop"),("时尚写真8","性感美女","https://images.pexels.com/photos/2043590/pexels-photo-2043590.jpeg?auto=compress&w=1290&h=2796&fit=crop"),
 ("文字·坚强","文字控","https://placehold.co/1290x2796/1a1a2e/ffffff/png?text=Stay+Strong"),("文字·梦想","文字控","https://placehold.co/1290x2796/2d3436/fdcb6e/png?text=Dream+Big"),("文字·快乐","文字控","https://placehold.co/1290x2796/e84393/ffffff/png?text=Be+Happy"),("文字·前进","文字控","https://placehold.co/1290x2796/0984e3/ffffff/png?text=Keep+Going"),("文字·爱自己","文字控","https://placehold.co/1290x2796/6c5ce7/ffffff/png?text=Love+Yourself"),("文字·好运","文字控","https://placehold.co/1290x2796/00b894/ffffff/png?text=Good+Vibes"),("文字·不放弃","文字控","https://placehold.co/1290x2796/d63031/ffffff/png?text=Never+Give+Up"),("文字·相信","文字控","https://placehold.co/1290x2796/f39c12/ffffff/png?text=Believe"),
 ("山间清晨","风景建筑","photo-1506905925346-21bda4d32df4"),("海边日落","风景建筑","photo-1507525428034-b723cf961d3e"),("巴黎铁塔","风景建筑","photo-1502602898657-3e91760cbb34"),("纽约天际","风景建筑","photo-1496442226666-8d4d0e62e6e9"),
 ("小猫午后","清新可爱","photo-1514888286974-6c03e2ca1dba"),("小狗微笑","清新可爱","photo-1543466835-00a7907e9de1"),("粉色花朵","清新可爱","photo-1490750967868-88aa4486c946"),("彩虹糖果","清新可爱","photo-1558961363-fa8fdf82db35"),
 ("小狐狸","动物萌宠","photo-1474511320723-9a56873867b5"),("大熊猫","动物萌宠","photo-1564349683136-77e08dba1ef7"),("大象","动物萌宠","photo-1557050543-4d5f4e07ef46"),("雄狮","动物萌宠","photo-1546182990-dffeafbe841d"),
 ("森林阳光","花草植物","photo-1447752875215-b2761acb3c5d"),("绿叶清新","花草植物","photo-1502082553048-f009c37129b9"),("雾中青山","花草植物","photo-1470071459604-3b5ec3a7fe05"),("森林小径","花草植物","photo-1441974231531-c6227db76b6e"),
 ("影院时光","影视精选","photo-1489599849927-2ee91cede3ba"),("胶片岁月","影视精选","photo-1478720568477-152d9b164e26"),("舞台灯光","影视精选","photo-1507924538820-ede94a04019d"),("摄影机","影视精选","photo-1485846234645-a62644f84728"),
 ("圣诞快乐","节日节气","photo-1512389142860-9c449e58a543"),("烟花绽放","节日节气","photo-1492684223066-81342ee5ff30"),("万圣南瓜","节日节气","photo-1509557965875-b88c97052f0e"),("秋日私语","节日节气","photo-1477414348463-c0eb7f1359b6"),
 ("美味拼盘","美食诱惑","photo-1504674900247-0877df9cc836"),("健康沙拉碗","美食诱惑","photo-1540189549336-e6e99c629fe0"),("披萨","美食诱惑","photo-1565299624946-b28f40a0ae38"),("松饼","美食诱惑","photo-1567620905732-2d1ec7ab7445"),
 ("几何线条","创意设计","photo-1550859492-d5da9d8e45f3"),("深色渐变","创意设计","photo-1557672172-298e090bd0f1"),("抽象色彩","创意设计","photo-1541701494587-cb58502866ab"),("彩色艺术","创意设计","photo-1541961017774-22349e4a1262"),
 ("极简白","聊天背景","photo-1493397212122-2b85dda8106b"),("沙漠曲线","聊天背景","photo-1509316785289-025f5b846b35"),("粉紫渐变","聊天背景","photo-1579546929518-9e396f3cc809"),("蓝紫渐变","聊天背景","photo-1557682250-33bd709cbe85"),
 ("时尚跑车","美女车模","photo-1503376780353-7e6692767b70"),("复古跑车","美女车模","photo-1494976388531-d1058494cdd8"),("时尚购物","美女车模","photo-1483985988355-763728e1935b"),("优雅车模","美女车模","photo-1524504388940-b1c1722653e1"),
 ("地球","其他","photo-1451187580459-43490279c0fa"),("银河","其他","photo-1462331940025-496dfbfc7564"),("城市夜灯","其他","photo-1477959858617-67f85cf4f1df"),("极光之夜","其他","photo-1483347756197-71ef80e95f73"),
]
let builtInWallpapers: [Wallpaper] = rawWallpapers.map{ Wallpaper(title:$0.0, category:$0.1, url: $0.2.hasPrefix("http") ? $0.2 : u($0.2), colors:colorsFor($0.1)) }

final class FavoritesStore: ObservableObject {
    @Published var titles: Set<String> = [] {
        didSet { UserDefaults.standard.set(Array(titles), forKey:"favoriteTitles") }
    }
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
                Text("手机竖版").font(.caption2).foregroundColor(.white.opacity(0.85))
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
                    NavigationLink{ DetailView(wallpaper:w) } label:{
                        CardView(wallpaper:w,height: idx % 3 == 0 ? 340 : 260)
                    }.buttonStyle(.plain)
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
        case "精选": return wallpapers.filter{ ["卡通动漫","性感美女","文字控"].contains($0.category) }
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
                    Button{ shuffled = wallpapers.shuffled(); mode="随机" } label:{
                        Label("随机刷新",systemImage:"shuffle").font(.subheadline)
                    }.foregroundColor(.pink)
                }.padding(.horizontal,12).padding(.vertical,8)
                WaterfallGrid(items:displayed)
            }.navigationTitle("Hana 壁纸")
        }
    }
}
struct CategoryListView: View {
    let title: String; let items: [Wallpaper]
    var body: some View {
        WaterfallGrid(items:items).navigationTitle(title).navigationBarTitleDisplayMode(.inline)
    }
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
                                        Spacer()
                                        Image(systemName:"chevron.right").foregroundColor(.white)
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
    var results: [Wallpaper] {
        if query.isEmpty { return wallpapers }
        return wallpapers.filter{ $0.title.contains(query) || $0.category.contains(query) }
    }
    var body: some View {
        NavigationStack{
            Group{
                if results.isEmpty { Text("没有找到相关壁纸").foregroundColor(.secondary) }
                else { WaterfallGrid(items:results) }
            }.navigationTitle("搜索")
            .searchable(text:$query,prompt:"搜动漫、美女、文字…")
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
                    VStack(spacing:10){
                        Image(systemName:"heart").font(.largeTitle).foregroundColor(.pink)
                        Text("还没有收藏，去首页点开壁纸收藏吧").foregroundColor(.secondary)
                    }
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
            HomeView(wallpapers:wallpapers)
                .tabItem{ Label("首页",systemImage:"house.fill") }
            CategoriesView(wallpapers:wallpapers)
                .tabItem{ Label("分类",systemImage:"square.grid.2x2.fill") }
            SearchView(wallpapers:wallpapers)
                .tabItem{ Label("搜索",systemImage:"magnifyingglass") }
            FavoritesView(wallpapers:wallpapers)
                .tabItem{ Label("收藏",systemImage:"heart.fill") }
        }.accentColor(.pink)
        .environmentObject(favs)
        .task { await loadRemote() }
    }
    func loadRemote() async {
        guard let url = URL(string:"https://raw.githubusercontent.com/Simple-Hana/hana-wallpaper/main/wallpapers.json") else { return }
        do {
            var request = URLRequest(url:url)
            request.cachePolicy = .reloadIgnoringLocalCacheData
            let (data, _) = try await URLSession.shared.data(for:request)
            let remote = try JSONDecoder().decode([RemoteWallpaper].self, from:data)
            if !remote.isEmpty {
                wallpapers = remote.map{ Wallpaper(title:$0.title, category:$0.category, url:$0.url, colors:colorsFor($0.category)) }
            }
        } catch {
            wallpapers = builtInWallpapers
        }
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
                    HStack{ Image(systemName:"flashlight.off.fill"); Spacer(); Image(systemName:"camera.fill") }
                        .foregroundColor(.white).padding(.horizontal,36).padding(.bottom,110)
                }.padding(.top,70)
            } else if preview=="桌面" {
                VStack{
                    LazyVGrid(columns:Array(repeating:GridItem(.flexible()),count:4),spacing:22){
                        ForEach(0..<24,id:\.self){ _ in
                            RoundedRectangle(cornerRadius:14).fill(Color.white.opacity(0.55)).frame(width:56,height:56)
                        }
                    }.padding(.horizontal,28).padding(.top,90)
                    Spacer()
                }
            }
            VStack{
                Picker("预览",selection:$preview){
                    Text("原图").tag("原图"); Text("锁屏").tag("锁屏"); Text("桌面").tag("桌面")
                }.pickerStyle(.segmented).padding(.horizontal,50).padding(.top,6)
                Spacer()
                VStack(spacing:10){
                    Text("\(wallpaper.title) · \(wallpaper.category)").font(.headline).foregroundColor(.white)
                    Text("手机竖版壁纸 · 适配 1290 × 2796 · 9:19.5").font(.caption).foregroundColor(.white.opacity(0.9))
                    HStack(spacing:12){
                        Button{ favs.toggle(wallpaper) } label:{
                            Label(favs.contains(wallpaper) ? "已收藏" : "收藏",systemImage: favs.contains(wallpaper) ? "heart.fill" : "heart")
                                .font(.headline).padding(.vertical,13).frame(maxWidth:.infinity)
                                .background(Color.white.opacity(0.92)).foregroundColor(.pink).cornerRadius(14)
                        }
                        Button{ save() } label:{
                            Label("保存到相册",systemImage:"arrow.down.to.line")
                                .font(.headline).padding(.vertical,13).frame(maxWidth:.infinity)
                                .background(Color.pink).foregroundColor(.white).cornerRadius(14)
                        }
                    }
                    if !message.isEmpty { Text(message).font(.subheadline).foregroundColor(.white) }
                }.padding(16).background(Color.black.opacity(0.38)).cornerRadius(20).padding(.horizontal,12).padding(.bottom,10)
            }
        }.navigationTitle(wallpaper.title).navigationBarTitleDisplayMode(.inline)
    }
    func save(){
        guard let url=URL(string:wallpaper.url) else { return }
        message="下载手机专用尺寸中…"
        URLSession.shared.dataTask(with:url){ data,_,_ in
            DispatchQueue.main.async{
                if let data, let img=UIImage(data:data){
                    UIImageWriteToSavedPhotosAlbum(img,nil,nil,nil); message="已保存到相册，去设置里设为壁纸吧"
                } else { message="下载失败，检查网络再试" }
            }
        }.resume()
    }
}
