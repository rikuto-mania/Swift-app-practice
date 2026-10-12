//
//  ContentView.swift
//  swift_seminarApp
//
//  Created by rikuto_mania on 2026/10/12.
//

import SwiftUI


//画像を表示する共通コンポーネント
struct ImageGridView:View{
    let imageNames:[String]
    let title:String
    
    let columns : [GridItem] = Array(repeating:GridItem(.flexible(),spacing: 8), count:2)
    
    var body:some View{
        NavigationStack{
            ScrollView{
                VStack{
                    Text(title).font(.title)
                    LazyVGrid(columns: columns,spacing: 8){
                        ForEach(imageNames ,id: \.self) {imageName in
                            NavigationLink(value:imageName){
                                Image(imageName).resizable().scaledToFit()
                            }
                        }
                    }
                }
            }
            .padding(16)
            .navigationDestination(for: String.self){selectedItem in
                PreviewWallPaperView(image: selectedItem)
            }
        }
    }
    
}

//
struct ContentView: View {
    let dummyItems = [
        "rose","my_wallpaper_app_asset01","IMG_2255_Original 2","AJISAI","IMG_2255_Original 3"
    ]
    
    let favaliteItems = [
        "rose"
    ]
    
    var body: some View {
        TabView{
            Tab("ホーム",systemImage: "house"){
                ImageGridView(imageNames: dummyItems,title:"新しい壁紙")
            }
            Tab("お気に入り",systemImage: "heart.fill"){
                ImageGridView(imageNames: favaliteItems,title: "お気に入りの壁紙")
            }
        }
        
    }
}

#Preview {
    ContentView()
}
