//
//  ArticleRowListView.swift
//  RUAZOSI-zad1
//
//  Created by Lovro Galiot on 16.04.2026..
//

import SwiftUI

struct ArticleRowListView: View {
    let clanci = Article.clanci
    @State private var read: Set<UUID> = []
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    ForEach(clanci) {
                        clanak in
                        NavigationLink {
                            ArticleView(clanak: clanak).onAppear{
                                read.insert(clanak.id)
                            }
                        } label: {
                            ArticleRowView(clanak: clanak, isRead: read.contains(clanak.id))
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }
}
