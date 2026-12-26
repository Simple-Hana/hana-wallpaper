import SwiftUI
import UIKit

struct Wallpaper: Identifiable {
    let id = UUID(); let title: String; let category: String; let url: String; let colors: [Color]
}
struct RemoteWallpaper: Decodable { let title: String; let category: String; let url: String }
let categories = ["全部","风景","动漫","可爱","极简","夜景","动物","城市","太空","美食"]
func u(_ id:String)->String{"https://images.unsplash.com/\(id)?q=90&w=2160&auto=format&fit=crop"}
func colorsFor(_ category:String)->[Color]{
    switch category {
    case "风景": return [.blue,.purple]
    case "动漫": return [.pink,.purple]
    case "可爱": return [.pink,.orange]
    case "极简": return [.gray,.white]
    case "夜景": return [.black,.indigo]
    case "动物": return [.green,.orange]
    case "城市": return [.indigo,.cyan]
    case "太空": return [.black,.purple]
    case "美食": return [.orange,.red]
    default: return [.pink,.purple]
    }
}
let builtInWallpapers: [Wallpaper] = [
 .init(title:"山间清晨",category:"风景",url:u("photo-1506905925346-21bda4d32df4"),colors:[.blue,.purple]),
 .init(title:"海边日落",category:"风景",url:u("photo-1507525428034-b723cf961d3e"),colors:[.orange,.pink]),
 .init(title:"森林小径",category:"风景",url:u("photo-1441974231531-c6227db76b6e"),colors:[.green,.teal]),
 .init(title:"雪山湖泊",category:"风景",url:u("photo-1464822759023-fed622ff2c3b"),colors:[.cyan,.blue]),
 .init(title:"樱花街道",category:"动漫",url:u("photo-1522383225653-ed111181a951"),colors:[.pink,.purple]),
 .init(title:"东京夜色",category:"动漫",url:u("photo-1540959733332-eab4deabeeaf"),colors:[.indigo,.pink]),
 .init(title:"星空银河",category:"动漫",url:u("photo-1419242902214-272b3f66ee7a"),colors:[.black,.indigo]),
 .init(title:"云端少女梦",category:"动漫",url:u("photo-1519681393784-d120267933ba"),colors:[.purple,.blue]),
 .init(title:"小猫午后",category:"可爱",url:u("photo-1514888286974-6c03e2ca1dba"),colors:[.orange,.yellow]),
 .init(title:"小狗微笑",category:"可爱",url:u("photo-1543466835-00a7907e9de1"),colors:[.yellow,.green]),
 .init(title:"粉色花朵",category:"可爱",url:u("photo-1490750967868-88aa4486c946"),colors:[.pink,.red]),
 .init(title:"彩虹糖果",category:"可爱",url:u("photo-1558961363-fa8fdf82db35"),colors:[.pink,.cyan]),
 .init(title:"极简白",category:"极简",url:u("photo-1493397212122-2b85dda8106b"),colors:[.white,.gray]),
 .init(title:"几何线条",category:"极简",url:u("photo-1550859492-d5da9d8e45f3"),colors:[.purple,.cyan]),
 .init(title:"沙漠曲线",category:"极简",url:u("photo-1509316785289-025f5b846b35"),colors:[.orange,.brown]),
 .init(title:"深色渐变",category:"极简",url:u("photo-1557672172-298e090bd0f1"),colors:[.black,.purple]),
 .init(title:"城市夜灯",category:"夜景",url:u("photo-1477959858617-67f85cf4f1df"),colors:[.black,.orange]),
 .init(title:"霓虹夜街",category:"夜景",url:u("photo-1519501025264-65ba15a82390"),colors:[.indigo,.pink]),
 .init(title:"极光之夜",category:"夜景",url:u("photo-1483347756197-71ef80e95f73"),colors:[.green,.black]),
 .init(title:"星空山夜",category:"夜景",url:u("photo-1464802686167-b939a6910659"),colors:[.black,.blue]),
 .init(title:"小狐狸",category:"动物",url:u("photo-1474511320723-9a56873867b5"),colors:[.orange,.brown]),
 .init(title:"大熊猫",category:"动物",url:u("photo-1564349683136-77e08dba1ef7"),colors:[.gray,.green]),
 .init(title:"大象",category:"动物",url:u("photo-1557050543-4d5f4e07ef46"),colors:[.gray,.blue]),
 .init(title:"雄狮",category:"动物",url:u("photo-1546182990-dffeafbe841d"),colors:[.orange,.yellow]),
 .init(title:"纽约",category:"城市",url:u("photo-1496442226666-8d4d0e62e6e9"),colors:[.blue,.gray]),
 .init(title:"巴黎",category:"城市",url:u("photo-1502602898657-3e91760cbb34"),colors:[.pink,.orange]),
 .init(title:"伦敦",category:"城市",url:u("photo-1513635269975-59663e0ac1ad"),colors:[.indigo,.cyan]),
 .init(title:"香港",category:"城市",url:u("photo-1536599018102-9f803c140fc1"),colors:[.purple,.pink]),
 .init(title:"地球",category:"太空",url:u("photo-1451187580459-43490279c0fa"),colors:[.blue,.black]),
 .init(title:"银河",category:"太空",url:u("photo-1462331940025-496dfbfc7564"),colors:[.purple,.black]),
 .init(title:"太空站",category:"太空",url:u("photo-1446776877081-d282a0f896e2"),colors:[.cyan,.black]),
 .init(title:"星云",category:"太空",url:u("photo-1447433589675-4aaa569f3e05"),colors:[.indigo,.purple]),
 .init(title:"美味拼盘",category:"美食",url:u("photo-1504674900247-0877df9cc836"),colors:[.orange,.red]),
 .init(title:"健康沙拉碗",category:"美食",url:u("photo-1540189549336-e6e99c629fe0"),colors:[.green,.orange]),
 .init(title:"披萨",category:"美食",url:u("photo-1565299624946-b28f40a0ae38"),colors:[.orange,.yellow]),
 .init(title:"松饼",category:"美食",url:u("photo-1567620905732-2d1ec7ab7445"),colors:[.pink,.orange]),
]

struct ContentView: View {
    @State private var selected = "全部"
    @State private var wallpapers: [Wallpaper] = builtInWallpapers
    var filtered: [Wallpaper] { selected=="全部" ? wallpapers : wallpapers.filter{$0.category==selected} }
    var body: some View {
        NavigationStack {
            VStack {
                ScrollView(.horizontal, showsIndicators:false){
                    HStack{ ForEach(categories,id:\.self){ c in
                        Button(c){selected=c}.padding(.horizontal,14).padding(.vertical,7)
                        .background(selected==c ? Color.pink : Color.gray.opacity(0.2))
                        .foregroundColor(selected==c ? .white : .primary).clipShape(Capsule())
                    }}.padding(.horizontal)
                }
                ScrollView{
                    LazyVGrid(columns:[GridItem(.flexible()),GridItem(.flexible())],spacing:12){
                        ForEach(filtered){ w in NavigationLink{ DetailView(wallpaper:w) } label:{ CardView(wallpaper:w) } }
                    }.padding()
                }
            }.navigationTitle("Hana 壁纸")
            .task { await loadRemote() }
        }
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
struct CardView: View {
    let wallpaper: Wallpaper
    var body: some View {
        ZStack(alignment:.bottomLeading){
            AsyncImage(url:URL(string:wallpaper.url)){ img in img.resizable().scaledToFill() }
            placeholder:{ LinearGradient(colors:wallpaper.colors,startPoint:.top,endPoint:.bottom) }
            .frame(height:260).clipped()
            Text(wallpaper.title).font(.headline).foregroundColor(.white).padding(8)
                .background(Color.black.opacity(0.35)).cornerRadius(8).padding(6)
        }.cornerRadius(16)
    }
}
struct DetailView: View {
    let wallpaper: Wallpaper
    @State private var message = ""
    var body: some View {
        VStack{
            AsyncImage(url:URL(string:wallpaper.url)){ img in img.resizable().scaledToFit() }
            placeholder:{ LinearGradient(colors:wallpaper.colors,startPoint:.top,endPoint:.bottom).frame(height:500) }
            .cornerRadius(20).padding()
            Button("保存超清 4K 到相册"){ save() }
                .font(.headline).padding().frame(maxWidth:.infinity)
                .background(Color.pink).foregroundColor(.white).cornerRadius(14).padding(.horizontal)
            if !message.isEmpty { Text(message).foregroundColor(.secondary).padding(.top,8) }
            Spacer()
        }.navigationTitle(wallpaper.title).navigationBarTitleDisplayMode(.inline)
    }
    func save(){
        guard let url=URL(string:wallpaper.url) else { return }
        message="下载超清 4K 中…"
        URLSession.shared.dataTask(with:url){ data,_,_ in
            DispatchQueue.main.async{
                if let data, let img=UIImage(data:data){
                    UIImageWriteToSavedPhotosAlbum(img,nil,nil,nil); message="已保存到相册，去设置里设为壁纸吧"
                } else { message="下载失败，检查网络再试" }
            }
        }.resume()
    }
}
