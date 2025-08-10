//
//  PremiumBadge.swift
//  SwuftUILayoutTasks
//
//  Created by Naira on 10.08.2025.
//

import SwiftUI

struct PremiumBadge: View {
    var body: some View {
        ZStack {
            Circle()
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [.yellow, .orange]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 60, height: 60)
                .shadow(color: Color.orange.opacity(0.3), radius: 5, x: 0, y: 5)
            
            Image(systemName: "crown.fill")
                .resizable()
                .scaledToFit()
                .frame(width:30, height: 30)
                .foregroundStyle(.white)
                .shadow(color: Color.orange.opacity(0.3), radius: 2, x: 0, y: 3)
        }
    }
}
