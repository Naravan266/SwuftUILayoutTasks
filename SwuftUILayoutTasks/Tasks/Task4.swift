//
//  Task4.swift
//  SwuftUILayoutTasks
//
//  Created by Naira on 09.08.2025.
//

import SwiftUI

struct Task4: View {
    @State var isToggleOn: Bool = true
    var body: some View {
        ZStack {
            (isToggleOn ? Color.black : Color.white)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Toggle("Change theme", isOn: $isToggleOn)
                    .toggleStyle(ColorChangingToggle())
                    .padding()
                
                Text(isToggleOn ? "Dark Mode" : "White mode")
                    .foregroundStyle(isToggleOn ? .white : .black)
                    .font(.title)
            }
        }
    }
}

#Preview {
    Task4()
}

struct ColorChangingToggle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack {
            configuration.label
                .foregroundStyle(configuration.isOn ? .white : .black)
            
            RoundedRectangle(cornerRadius: 16)
                .fill(configuration.isOn ? Color.green : Color.gray)
                .frame(width: 50, height: 30)
                .overlay(
                    Circle()
                        .fill(Color.white)
                        .padding(3)
                        .offset(x: configuration.isOn ? 10 : -10)
                        .animation(.easeOut(duration: 0.2), value: configuration.isOn)
                )
                .onTapGesture {
                    configuration.isOn.toggle()
                }
        }
    }
}
