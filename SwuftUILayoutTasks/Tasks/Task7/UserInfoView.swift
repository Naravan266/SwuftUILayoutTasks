//
//  UserInfoView.swift
//  SwuftUILayoutTasks
//
//  Created by Naira on 10.08.2025.
//

import SwiftUI

struct UserInfoView: View {
    let user: User
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(user.name)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(.primary)
            
            HStack(spacing: 16) {
                Label(user.age, systemImage: "calendar")
                Label(user.location, systemImage: "location")
            }
            .font(.subheadline)
            .foregroundStyle(.secondary)
        }
    }
}
