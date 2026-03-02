//
//  Home.swift
//  Travelling
//
//  Created by Pranjal Kuhikar on 01/02/26.
//

import SwiftUI

struct Header: View {
    let userName: String
    let profileImageUrl: String
    
    var body: some View {
        HStack {
            HStack(spacing: 12) {
                AsyncImage(url: URL(string: profileImageUrl)) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                            .frame(width: 50, height: 50)
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(width: 50, height: 50)
                            .clipShape(Circle())
                    case .failure:
                        Image(systemName: "person.circle.fill")
                            .resizable()
                            .frame(width: 50, height: 50)
                            .foregroundColor(.gray)
                    @unknown default:
                        EmptyView()
                    }
                }
                
                VStack(alignment: .leading, spacing: 2) {
                    Text("Hi \(userName)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    Text("Good Morning")
                        .font(.title2)
                        .bold()
                }
            }
            
            Spacer()
            
            Button(action: {
                // Notification action
            }) {
                Image(systemName: "bell.badge")
                    .font(.title3)
                    .foregroundColor(.black)
                    .padding(10)
                    .background(Color(.systemGray6))
                    .clipShape(Circle())
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 10)
    }
}

#Preview {
    Header(userName: "Julia", profileImageUrl: "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=900&auto=format&fit=crop&q=60")
}
