//
//  Task1.swift
//  SwuftUILayoutTasks
//
//  Created by Naira on 09.08.2025.
//

import SwiftUI

struct Task1: View {
    @State var toggleIsOn: Bool = true
    var body: some View {
        VStack {
            Toggle("Show greeting", isOn: $toggleIsOn)
                .padding()
            if toggleIsOn {
                Text("Hello, SwiftUI")
                    .padding()
            }
        }
        .padding()
    }
}

#Preview {
    Task1()
}
