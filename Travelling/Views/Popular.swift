//
//  Popular.swift
//  Travelling
//
//  Created by Pranjal Kuhikar on 01/02/26.
//

import SwiftUI

struct Popular: View {
    
    struct Country: Identifiable {
        let id = UUID()
        let name: String
        let imageUrl: String
    }
    
    let cities = [
        Country(name: "Paris", imageUrl: "https://images.unsplash.com/photo-1502602898657-3e91760cbb34?w=400"),
        Country(name: "London", imageUrl: "https://images.unsplash.com/photo-1513635269975-59663e0ac1ad?w=400"),
        Country(name: "Rome", imageUrl: "https://images.unsplash.com/photo-1552832230-c0197dd311b5?w=400"),
        Country(name: "Amsterdam", imageUrl: "https://images.unsplash.com/photo-1534351590666-13e3e96b5017?w=400"),
        Country(name: "Berlin", imageUrl: "https://images.unsplash.com/photo-1560969184-10fe8719e047?w=400")
    ]
    
    var body: some View {
        VStack(alignment: .leading){
            HStack{
                Text("Popular")
                    .font(.title)
                    .bold()
                Spacer()
                Button("View All") {
                    // Action to view all
                }
            }.padding()
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 20) {
                    ForEach(cities) { city in
                        VStack {
                            AsyncImage(url: URL(string: city.imageUrl)) { image in
                                image.resizable()
                                    .scaledToFill()
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 150, height: 200)
                            .cornerRadius(15)
                            
                            Text(city.name).font(.headline)
                        }
                    }
                }
                .padding()
            }
        }.background(.white)
            .cornerRadius(20)
    }
}

#Preview {
    Popular()
}
