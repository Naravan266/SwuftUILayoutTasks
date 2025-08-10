//
//  Task6.swift
//  SwuftUILayoutTasks
//
//  Created by Naira on 09.08.2025.
//

import SwiftUI

struct Task6: View {
    
    @State var itemList = [
        ListItem(id: 0, name: "bread", isBought: true),
        ListItem(id: 1, name: "milk", isBought: false),
        ListItem(id: 2, name: "sausages", isBought: true),
        ListItem(id: 3, name: "eggs", isBought: false),
        ListItem(id: 4, name: "butter", isBought: true),
    ]
    var body: some View {
        NavigationView {
            List($itemList) { $item in
                HStack {
                    Text(item.name)
                        .font(.headline)
                    
                    Spacer()
                    
                    Toggle("", isOn: $item.isBought)
                        .labelsHidden()
                }
                .padding(.vertical, 8)
            }
            .navigationTitle("Grocery List")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    Task6()
}

struct ListItem: Identifiable{
    let id: Int
    var name: String
    var isBought: Bool
}
