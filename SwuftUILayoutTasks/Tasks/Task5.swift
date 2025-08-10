//
//  Task5.swift
//  SwuftUILayoutTasks
//
//  Created by Naira on 09.08.2025.
//

import SwiftUI

struct Task5: View {
    var body: some View {
        VStack {
            CardView(title: "Thought of the day") {
                VStack {
                    Text("The best way to predict the future is to create it.")
                        .font(.body)
                    Text("- Peter Drucker")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
    }
}

#Preview {
    Task5()
}


struct CardView<Content:View>: View {
    let title: String
    @ViewBuilder var content: () -> Content
    
    var body: some View {
        VStack {
            Text(title)
                .font(.title2)
                .fontWeight(.bold)
                .padding(.bottom, 16)
            
            content()
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.bottom, 16)
        }
        .padding(.horizontal)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white)
                .shadow(color: .gray, radius: 5, x: 0, y: 2)
        )
        .padding(.horizontal)
    }
}
