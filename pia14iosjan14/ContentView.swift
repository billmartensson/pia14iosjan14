//
//  ContentView.swift
//  pia14iosjan14
//
//  Created by BillU on 2026-01-14.
//

import SwiftUI

struct ContentView: View {
    @State private var image = Image(systemName: "photo")
    
    
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    @Environment(\.verticalSizeClass) var verticalSizeClass

    @State var thenumber = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

    let isipad = UIDevice.current.userInterfaceIdiom == .pad
    
    func resetAll() {
        thenumber = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
    }
    
    func plusAll() {
        for (index, number) in thenumber.enumerated() {
            thenumber[index] += 1
        }
    }
    func minusAll() {
        for (index, number) in thenumber.enumerated() {
            thenumber[index] -= 1
            if thenumber[index] < 0 {
                thenumber[index] = 0
            }
        }
    }

    var body: some View {
        GeometryReader { geometry in
            VStack {
                
                if isipad {
                    Text("DETTA ÄR iPad")
                }
                
                Text("WIDTH: \(geometry.size.width)")
                
                
                
                ViewThatFits(in: .horizontal) {

                    HStack {
                        Button("Reset") {
                            resetAll()
                        }
                        .keyboardShortcut("r")
                        
                        Button("Plus all") {
                            plusAll()
                        }
                        .keyboardShortcut("p")
                        
                        Button("Minus all") {
                            minusAll()
                        }
                        .keyboardShortcut("m")
                        
                        Button("More") {
                            
                        }
                    }
                    .frame(width: 600, height: 100)
                    .background(Color.green)

                    VStack {
                        HStack {
                            Button("Reset") {
                                resetAll()
                            }
                            .keyboardShortcut("r")
                            
                            Button("Plus all") {
                                plusAll()
                            }
                            .keyboardShortcut("p")
                        }
                        HStack {
                            Button("Minus all") {
                                minusAll()
                            }
                            .keyboardShortcut("m")
                            
                            Button("More") {
                                
                            }
                        }
                    }
                    .frame(width: 200, height: 100)
                    .background(Color.yellow)


                    
                }
                
                HStack {
                    ForEach(0..<( Int(geometry.size.width)/100 ), id: \.self) { index in
                        CountingView(countnumber: $thenumber[index])
                    }
                }
                
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.cyan)
        }
    }
}

#Preview {
    ContentView()
}

/*
 
 image
     .resizable()
     .scaledToFit()
     .frame(width: 300, height: 300)
     .dropDestination(for: Data.self) { items, location in
         guard let item = items.first else { return false }
         guard let uiImage = UIImage(data: item) else { return false }
         image = Image(uiImage: uiImage)
         return true
     }
 
 
 
 VStack {
     VStack {
         Button("PLUS") {
             thenumber += 1
         }
     }
     .frame(maxWidth: .infinity)
     .frame(height: 80)
     .background(Color.red)
     
     VStack {
         Text("\(thenumber)")
     }
     .frame(maxWidth: .infinity, maxHeight: .infinity)
     .background(Color.blue)
 }
 
 
 
 
 
 if horizontalSizeClass == .compact {
     Text("HORIZONTAL COMPACT")
 }
 if horizontalSizeClass == .regular {
     Text("HORIZONTAL REGULAR")
 }
 if verticalSizeClass == .compact {
     Text("VERTICAL COMPACT")
 }
 if verticalSizeClass == .regular {
     Text("VERTICAL REGULAR")
 }


 if verticalSizeClass == .compact {
     Text("LANDSCAPE")
 }
 if verticalSizeClass == .regular {
     Text("PORTRAIT")
 }
 
 
 
 */
