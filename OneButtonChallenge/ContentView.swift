//  ContentView.swift
//  OneButtonChallenge
//  ©Created by Terrance McHugh on 2/1/26

import SwiftUI

struct ContentView: View {
    
    @State private var message = ""
    @State private var imageName = ""
    @State private var wasTapped = true
    
    var body: some View {
        
        VStack {
            
            Spacer()
            
            Image(systemName: imageName)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .foregroundStyle(.orange)
                .padding(.bottom, 24)
            
            Text(message)
                .font(.largeTitle)
                .fontWeight(.thin)
            
            Spacer()
            
            Button("Press Me") {
                
                wasTapped = !wasTapped
                
                if wasTapped == false {
                    //wasTapped = true
                    message = "You Are Awesome"
                    imageName = "sun.max.fill"
                }
                
                if wasTapped == true {
                    //wasTapped = false
                    message = "You Are Great"
                    imageName = "hand.thumbsup"
                }
            }
            .font(.title2)
            .fontWeight(.semibold)
            .buttonStyle(.glassProminent)
            .tint(.orange)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
