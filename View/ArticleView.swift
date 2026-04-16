//
//  ArticleView.swift
//  RUAZOSI-zad1
//
//  Created by Lovro Galiot on 16.04.2026..
//

import SwiftUI

struct ArticleView: View {
    let clanak: Article
    
    var body: some View {
            ScrollView {
            
                VStack(alignment: .leading, spacing: 16) {

                    AsyncImage(url: URL(string: clanak.slika)) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                                .frame(maxWidth: .infinity)
                                .frame(height: 220)

                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(maxWidth: .infinity)
                                .frame(height: 220)
                                .clipped()

                        case .failure:
                            Image(systemName: "newspaper")
                                .resizable()
                                .scaledToFit()
                                .frame(maxWidth: .infinity)
                                .frame(height: 220)
                                .foregroundStyle(.gray)

                        @unknown default:
                            EmptyView()
                        }
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    
                    HStack(spacing: 23) {
                    
                        if let autor = clanak.autor {
                            Text(autor)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        
                        if let subcategory = clanak.kategorija.podnaziv {
                            Text(subcategory)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        
                        Text(clanak.datum, format: .dateTime.day().month(.abbreviated).year())
                            .environment(\.locale, Locale(identifier: "hr_HR"))
                            .font(.caption)
                            .bold()
                            .foregroundStyle(.secondary)
                        
                        Text(String(format: "%.1f", clanak.calcAvg))
                            .font(.caption)
                    }
                    Text(clanak.title)
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(.primary)

                    Text(clanak.content)
                        .font(.system(size: 16))
                        .foregroundStyle(.primary)
                }
                .padding()
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    HStack(spacing: 26) {
                        Text(clanak.kategorija.naziv)
                            .font(.system(.title3, weight: .bold))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(clanak.kategorija.color)
                            .clipShape(Capsule())
                    }
                }
            }
    }}
