//
//  PreviewWallPaperView.swift
//  swift_seminarApp
//
//  Created by rikuto_mania on 2026/10/19.
//

import SwiftUI
import UIKit
import Photos

struct PreviewWallPaperView: View {
    let image:String
      
    @State private var alertMessage = ""
    @State private var showAlert = false
    
    var body: some View {
        ZStack(alignment:.bottom){
            Image(image)
                .resizable()
                .scaledToFill()
                .ignoresSafeArea(edges: .all)
                .toolbar(.hidden,for:.tabBar)
            
            
        
            ZStack{
                Button("保存する",action : {
                    Task{ await saveImage()}
                })
                .padding(.vertical,16)
                .padding(.horizontal,32)
                .glassEffect()
            }
            
            HStack(){
                Spacer()
                Button(action : {
                    print("いいねが押されました")
                }){
                    Image(systemName: "heart.fill")
                        .font(.system(size: 24))
                        .foregroundStyle(Color.pink)
                        .padding(16)
                        .glassEffect()
                        .clipShape(Circle())
                       
                }
            }
            .padding(.horizontal,24)
            
        }
        
    }
    
    //画像保存処理
    private func saveImage() async{
        guard let uiImage = UIImage(named:image) else {
            alertMessage = "写真を読み込めませんでした"
            showAlert = true
            return
        }
        
        //アクセス権限確認
        let status = await PHPhotoLibrary.requestAuthorization(for: .addOnly)
        
        
        guard status == .authorized || status == .limited else {
            alertMessage = "写真へのアクセスが許可されていません。"
            showAlert = true
            return
        }
        
        do{
            try await PHPhotoLibrary.shared().performChanges{
                PHAssetChangeRequest.creationRequestForAsset(from: uiImage)
            }
            alertMessage = "壁紙を保存しました"
        }catch {
            alertMessage = "保存に失敗しました"
        }
        showAlert = true
        
    }
}
