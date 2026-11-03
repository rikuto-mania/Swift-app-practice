//
//  CameraView.swift
//  swift_seminarApp
//
//  Created by rikuto_mania on 2026/10/26.
//

import Foundation
import SwiftUI
import UIKit

//カメラ機能のラッパー
struct ImagePicker:UIViewControllerRepresentable{
    @Binding var image:UIImage?
    @Environment(\.dismiss) var dismiss
    
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = .camera //カメラ起動
        picker.delegate = context.coordinator //撮影結果を受け取るための設定
        
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    // 撮影完了やキャンセルのイベントを受け取るためのクラス
    class Coordinator:NSObject,UIImagePickerControllerDelegate,UINavigationControllerDelegate {
        let parent:ImagePicker
        
        init(_ parent:ImagePicker){
            self.parent = parent
        }
        
        // 撮影が完了した時に呼ばれる処理
        func imagePickerController(_ picker: UIImagePickerController,didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
            if let image = info[.originalImage] as? UIImage {
                parent.image = image
            }
            
            parent.dismiss()
        }
        
        // キャンセルボタンが押された時に呼ばれる処理
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            parent.dismiss()
        }
    }
}

//カメラの画面
struct CameraView:View{
   
    @State private var caputureImage:UIImage?
    
    var body:some View{
        ImagePicker(image:$caputureImage).ignoresSafeArea()
    }
}
