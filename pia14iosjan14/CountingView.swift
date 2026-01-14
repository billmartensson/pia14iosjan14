//
//  CountingView.swift
//  pia14iosjan14
//
//  Created by BillU on 2026-01-14.
//

import SwiftUI

struct CountingView: View {
    
    @Binding var countnumber : Int
    
    var body: some View {
        VStack {
            Text("\(countnumber)")
            
            Button("PLUS") {
                countnumber += 1
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 100)
        .background(Color.red)
    }
}

#Preview {
    CountingView(countnumber: .constant(5))
}
