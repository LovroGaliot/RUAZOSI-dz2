//
//  ArticleSmallView.swift
//  RUAZOSI-zad1
//
//  Created by Lovro Galiot on 16.04.2026..
//

import SwiftUI

struct ArticleRowView :View {
    let clanak: Article
    let isRead: Bool
    
    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            AsyncImage(url: URL(string: clanak.slika)) { image in image.resizable()
            } placeholder: {
                ProgressView()
            }
            .frame(width: 110, height: 140)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            
            VStack(alignment: .leading, spacing: 18) {
                VStack(alignment: .leading, spacing: 8) {
                    HStack(spacing: 8) {
                        Text(clanak.kategorija.naziv)
                            .font(.caption)
                            .bold()
                            .foregroundStyle(.white)
                            .padding(.vertical, 4)
                            .padding(.horizontal, 10)
                            .background(clanak.kategorija.color)
                            .clipShape(Capsule())
                        if let subcategory = clanak.kategorija.podnaziv {
                            Text(subcategory)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        
                        if !isRead {
                            Circle().fill(Color.blue).frame(width: 8, height: 8)
                        }
                    }
                    Text(clanak.title)
                        .font(.title2)
                        .bold()
                        .lineLimit(2)
                        .foregroundStyle(clanak.kategorija.color)
                }
                Text(clanak.sazetak)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                
                VStack(alignment: .leading){
                    if let autor = clanak.autor {
                        Text(autor)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    HStack(spacing: 23) {
                        Text(clanak.datum, format: .dateTime.day().month(.abbreviated).year())
                            .environment(\.locale, Locale(identifier: "hr_HR"))
                            .font(.caption)
                            .bold()
                            .foregroundStyle(.secondary)
                        
                        Text(String(format: "%.1f", clanak.calcAvg))
                            .font(.caption)
                        
                    }
                }
                
            }.frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .shadow(radius: 2)
        .padding(.horizontal)
    }
}
