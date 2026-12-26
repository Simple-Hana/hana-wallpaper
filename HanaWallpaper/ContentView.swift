import SwiftUI
import UIKit

struct Wallpaper: Identifiable {
    let id = UUID(); let title: String; let category: String; let url: String; let colors: [Color]
}
struct RemoteWallpaper: Decodable { let title: String; let category: String; let url: String }
let categories = ["全部","风景建筑","清新可爱","卡通动漫","动物萌宠","花草植物","影视精选","节日节气","文字控","美食诱惑","创意设计","聊天背景","美女车模","其他"]
func u(_ id:String)->String{"https://images.unsplash.com/\(id)?q=90&w=2160&auto=format&fit=crop"}
func colorsFor(_ category:String)->[Color]{
    switch category {
    case "风景建筑": return [.blue,.purple]
    case "清新可爱": return [.pink,.orange]
    case "卡通动漫": return [.pink,.purple]
    case "动物萌宠": return [.green,.orange]
    case "花草植物": return [.green,.pink]
    case "影视精选": return [.black,.red]
    case "节日节气": return [.red,.orange]
    case "文字控": return [.brown,.gray]
    case "美食诱惑": return [.orange,.red]
    case "创意设计": return [.purple,.cyan]
    case "聊天背景": return [.cyan,.pink]
    case "美女车模": return [.red,.black]
    default: return [.indigo,.purple]
    }
}
let rawWallpapers: [(String,String,String)] = [
 ("山间清晨","风景建筑","photo-1506905925346-21bda4d32df4"),("海边日落","风景建筑","photo-1507525428034-b723cf961d3e"),("巴黎铁塔","风景建筑","photo-1502602898657-3e91760cbb34"),("纽约天际","风景建筑","photo-1496442226666-8d4d0e62e6e9"),
 ("小猫午后","清新可爱","photo-1514888286974-6c03e2ca1dba"),("小狗微笑","清新可爱","photo-1543466835-00a7907e9de1"),("粉色花朵","清新可爱","photo-1490750967868-88aa4486c946"),("彩虹糖果","清新可爱","photo-1558961363-fa8fdf82db35"),
 ("樱花街道","卡通动漫","photo-1522383225653-ed111181a951"),("东京夜色","卡通动漫","photo-1540959733332-eab4deabeeaf"),("星空银河","卡通动漫","photo-1419242902214-272b3f66ee7a"),("云端梦境","卡通动漫","photo-1519681393784-d120267933ba"),
 ("小狐狸","动物萌宠","photo-1474511320723-9a56873867b5"),("大熊猫","动物萌宠","photo-1564349683136-77e08dba1ef7"),("大象","动物萌宠","photo-1557050543-4d5f4e07ef46"),("雄狮","动物萌宠","photo-1546182990-dffeafbe841d"),
 ("森林阳光","花草植物","photo-1447752875215-b2761acb3c5d"),("绿叶清新","花草植物","photo-1502082553048-f009c37129b9"),("雾中青山","花草植物","photo-1470071459604-3b5ec3a7fe05"),("森林小径","花草植物","photo-1441974231531-c6227db76b6e"),
 ("影院时光","影视精选","photo-1489599849927-2ee91cede3ba"),("胶片岁月","影视精选","photo-1478720568477-152d9b164e26"),("舞台灯光","影视精选","photo-1507924538820-ede94a04019d"),("摄影机","影视精选","photo-1485846234645-a62644f84728"),
 ("圣诞快乐","节日节气","photo-1512389142860-9c449e58a543"),("烟花绽放","节日节气","photo-1492684223066-81342ee5ff30"),("万圣南瓜","节日节气","photo-1509557965875-b88c97052f0e"),("秋日私语","节日节气","photo-1477414348463-c0eb7f1359b6"),
 ("图书馆","文字控","photo-1481627834876-b7833e8f5570"),("书香午后","文字控","photo-1512820790803-83ca734da794"),("咖啡与书","文字控","photo-1497633762265-9d179a990aa6"),("手写时光","文字控","photo-1455390582262-044cdead277a"),
 ("美味拼盘","美食诱惑","photo-1504674900247-0877df9cc836"),("健康沙拉碗","美食诱惑","photo-1540189549336-e6e99c629fe0"),("披萨","美食诱惑","photo-1565299624946-b28f40a0ae38"),("松饼","美食诱惑","photo-1567620905732-2d1ec7ab7445"),
 ("几何线条","创意设计","photo-1550859492-d5da9d8e45f3"),("深色渐变","创意设计","photo-1557672172-298e090bd0f1"),("抽象色彩","创意设计","photo-1541701494587-cb58502866ab"),("彩色艺术","创意设计","photo-1541961017774-22349e4a1262"),
 ("极简白","聊天背景","photo-1493397212122-2b85dda8106b"),("沙漠曲线","聊天背景","photo-1509316785289-025f5b846b35"),("粉紫渐变","聊天背景","photo-1579546929518-9e396f3cc809"),("蓝紫渐变","聊天背景","photo-1557682250-33bd709cbe85"),
 ("时尚跑车","美女车模","photo-1503376780353-7e6692767b70"),("复古跑车","美女车模","photo-1494976388531-d1058494cdd8"),("时尚女郎","美女车模","photo-1483985988355-763728e1935b"),("优雅时尚","美女车模","photo-1524504388940-b1c1722653e1"),
 ("地球","其他","photo-1451187580459-43490279c0fa"),("银河","其他","photo-1462331940025-496dfbfc7564"),("城市夜灯","其他","photo-1477959858617-67f85cf4f1df"),("极光之夜","其他","photo-1483347756197-71ef80e95f73"),
]
let builtInWallpapers: [Wallpaper] = rawWallpapers.map{ Wallpaper(title:$0.0, category:$0.1, url:u($0.2), colors:colorsFor($0.1)) }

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
