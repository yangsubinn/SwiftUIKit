//
//  ContentView.swift
//  SwiftUIKit
//
//  Created by 양수빈 on 2023/07/20.
//

import SwiftUI
import ComposableArchitecture

struct ContentView: View {
    
    @State var isPresented: Bool = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                ShadeView(isPresented: $isPresented)
                
                VStack(spacing: 60) {
                    
                    VStack(spacing: 30) {
                        
                        NavigationLink(destination: ButtonTestView()) {
                            Text("CustomButton")
                        }
                        
                        NavigationLink(destination: TextFieldTestView(
                            store: Store(initialState: TextFieldFeature.State(),
                                         reducer: TextFieldFeature())
                        )) {
                            Text("CustomTextField")
                        }
                        
                        NavigationLink(destination: BottomSheetTestView()) {
                            Text("BottomSheet")
                        }
                        
                        NavigationLink(destination: AlertTestView()) {
                            Text("Alert")
                        }
                        
                        NavigationLink(destination: ActionSheetTestView()) {
                            Text("Action Sheet")
                        }
                        
                        Button("ShadeView") {
                            isPresented .toggle()
                        }
                    }
                }
            }
            .padding()
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
