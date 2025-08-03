//
//  ContentView.swift
//  LiquidIsland
//
//  Created by Hieu Dinh on 8/3/25.
//

import SwiftUI

struct ContentView: View {

  @State private var isExpand = false

  var body: some View {
    ZStack {
      Image("background")
        .resizable()
        .ignoresSafeArea()
        .rotationEffect(.degrees(180))
      VStack {
        Spacer()
        PhoneView(isExpand: $isExpand)
          .padding(.bottom, 8)
          .gesture(
            DragGesture(minimumDistance: 0)
              .onChanged({ _ in
                if !isExpand {
                  withAnimation {
                    isExpand = true
                  }
                }
              })
              .onEnded({ _ in
                withAnimation {
                  isExpand = false
                }
              })
          )
      }
    }
    .ignoresSafeArea()
  }
}

struct PhoneView: View {

  @Binding var isExpand: Bool

  var body: some View {
    Capsule()
      .overlay {
        HStack {
          Image("timcook")
            .resizable()
            .aspectRatio(contentMode: .fill)
            .frame(width: 60, height: 60)
            .clipShape(.circle)
          VStack(alignment: .leading) {
            Text("Tim Cook")
              .foregroundStyle(.white)
              .fontWeight(.semibold)
            Text("iPhone")
              .foregroundStyle(.white)
          }
          .fontDesign(.rounded)
          Spacer()
          Image(systemName: "phone.down.circle.fill")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 48, height: 48)
            .symbolRenderingMode(.multicolor)
            .glassEffect(.regular.tint(.red).interactive())
          Image(systemName: "phone.circle.fill")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 48, height: 48)
            .symbolRenderingMode(.multicolor)
            .glassEffect(.regular.tint(.green).interactive())
        }
        .padding()
        .opacity(isExpand ? 1 : 0)
        .scaleEffect(isExpand ? 1 : 0)
        .clipShape(.capsule)
      }
      .frame(width: isExpand ? 400 : 120, height: isExpand ? 100 : 40)
      .glassEffect(.clear)
      .rotationEffect(.degrees(180))
  }
}
