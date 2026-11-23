//
//  ContentView.swift
//  swift_seminarApp
//
//  Created by rikuto_mania on 2026/10/12.
//

import SwiftUI
import PhotosUI


//画像を表示する共通コンポーネント
struct ImageGridView:View{
    @Binding var isShowingMenu :Bool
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
                    .onAppear{
                        isShowingMenu = false
                    }
                    .onDisappear {
                        isShowingMenu = true
                    }
            }
        }
    }
}

//
struct ContentView: View {
    enum AppTab{
        case home
        case favorite
    }
    
    @State private var openTab:AppTab = .home
    @State private var showPhotoPicker = false
    @State private var isShowingCamera = false
    @State private var isShowingMenu = true
    @State private var photoPickerItem: PhotosPickerItem?
    
    
    let dummyItems = [
        "rose","my_wallpaper_app_asset01","IMG_2255_Original 2","AJISAI","IMG_2255_Original 3"
    ]
    
    let favaliteItems = ["rose"]
    
    var body: some View {
        ZStack(alignment:.bottomTrailing) {
            TabView(selection: $openTab) {
                Tab("ホーム",systemImage: "house",value:AppTab.home){
                    ImageGridView(isShowingMenu: $isShowingMenu,imageNames: dummyItems,title:"新しい壁紙")
                }
                Tab("お気に入り", systemImage: "heart.fill",value:AppTab.favorite){
                    ImageGridView(isShowingMenu: $isShowingMenu, imageNames: favaliteItems,title: "お気に入りの壁紙")
                }
            }
            
            if(openTab == .home && isShowingMenu) {
                Menu{
                    Button("写真を撮る",action: {
                        isShowingCamera = true
                    })
                    Button("アルバムから選ぶ", action : {
                        showPhotoPicker = true
                    })
                } label: {
                    Image(systemName: "plus")
                        .font(.system(size: 24))
                        .foregroundStyle(.white)
                        .padding(16)
                        .background(Color.blue)
                        .clipShape(Circle())
                }
                .padding(.trailing,32)
                .padding(.bottom,64)
                .fullScreenCover(isPresented:$isShowingCamera) {
                    CameraView()
                }
                .photosPicker(isPresented:$showPhotoPicker,selection:$photoPickerItem,matching: .images)
            }
        }
    }
}

#Preview {
    ContentView()
}
