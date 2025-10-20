//
//  ButtonBar.swift
//  HPTrivia
//
//  Created by nitin chandrakar on 19/10/25.
//

import SwiftUI

struct ButtonBar: View {
    
    @Binding var animateViewsIn:Bool
    @Binding var playGame: Bool
    
    let geo:GeometryProxy
    
    var body: some View {
        HStack{
            Spacer()
            
            InstructionsButton(animateViewsIn: $animateViewsIn, geo: geo)
            
            Spacer()
            
            PlayButton(playGame: $playGame, animateViewsIn: $animateViewsIn, geo: geo)
            
            Spacer()
            
            SettingsButton(animateViewsIn: $animateViewsIn, geo: geo)
            
            Spacer()
                
        }
        .frame(width: geo.size.width)
    }
}

#Preview {
    GeometryReader { geo in
        ButtonBar(animateViewsIn: .constant(true), playGame:.constant(true), geo: geo)
    }
}
