//
//  Task2.swift
//  SwuftUILayoutTasks
//
//  Created by Naira on 09.08.2025.
//

import SwiftUI

struct Task2: View {
    
    let names = ["Alice", "Bob", "Julia", "Neville", "Dezdemona"]
    var body: some View {
        List(names, id: \.self) { name in
            HStack {
                Text(name)
                Spacer()
                Button("Tap") {
                    printName(name)
                }
                .buttonStyle(.plain)
            }
            .contentShape(Rectangle())
        }
    }
    
    func printName(_ name: String) {
        print(name)
    }
}

#Preview {
    Task2()
}
