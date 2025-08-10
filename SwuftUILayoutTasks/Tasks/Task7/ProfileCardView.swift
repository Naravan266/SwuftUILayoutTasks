//
//  ProfileCardView.swift
//  SwuftUILayoutTasks
//
//  Created by Naira on 09.08.2025.
//

import SwiftUI

struct ProfileCardView: View {
    let user = User(name: "Tony", age: "40", location: "New York", isPremium: true)
    
    var body: some View {
        ZStack (alignment: .topTrailing) {
            VStack(spacing: 20) {
                ProfileAvatar()
                UserInfoView(user: user)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 36)
                    .fill(Color(UIColor.systemBackground))
                    .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 5)
            )
            
            if user.isPremium {
                PremiumBadge()
                    .offset(x: -10, y: -10)
            }
        }
        .padding()
    }
}

#Preview {
    ProfileCardView()
}
