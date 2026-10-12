//
//  PreviewWallPaperView.swift
//  swift_seminarApp
//
//  Created by rikuto_mania on 2026/10/19.
//

import SwiftUI

struct PreviewWallPaperView:View {
    let image:String
    
    var body: some View {
        Image(image)
            .resizable()
            .scaledToFill()
            .ignoresSafeArea(edges: .all)
            .toolbar(.hidden,for:.tabBar)
    }
}
