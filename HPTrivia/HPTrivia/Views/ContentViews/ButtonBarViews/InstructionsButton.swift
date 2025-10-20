//
//  InstructionsButton.swift
//  HPTrivia
//
//  Created by nitin chandrakar on 19/10/25.
//

import SwiftUI

struct InstructionsButton: View {
    
    @State private var showInstruction = false
    
    @Binding var animateViewsIn:Bool
    
    let geo:GeometryProxy
    
    var body: some View {
        VStack{
            if animateViewsIn {
                Button{
                    showInstruction.toggle()
                } label: {
                    Image(systemName: "info.circle.fill")
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                        .shadow(radius: 5)
                }
                .transition(.offset(x:-geo.size.width/4))
            }
        }
        .animation(.easeOut(duration: 0.7).delay(2.7), value: animateViewsIn)
        .sheet(isPresented: $showInstruction){
            Instructions()
        }
    }
}

#Preview {
    GeometryReader { geo in
        InstructionsButton(animateViewsIn: .constant(true), geo: geo)
    }
}
