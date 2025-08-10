//
//  Task3.swift
//  SwuftUILayoutTasks
//
//  Created by Naira on 09.08.2025.
//

import SwiftUI

struct Task3: View {
    var body: some View {
        HStack(alignment: .center, spacing: 16){
            Circle()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 60, height: 60)
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Petr")
                    .font(.headline)
                
                Text("IOS developer")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding(.vertical, 8)
        .padding(.horizontal)
        Spacer()
    }
}

#Preview {
    Task3()
}
