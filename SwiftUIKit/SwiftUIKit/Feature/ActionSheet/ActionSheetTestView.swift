//
//  ActionSheetTestView.swift
//  SwiftUIKit
//
//  Created by 양수빈 on 2023/08/28.
//

import SwiftUI

struct ActionSheetTestView: View {
    
    @State var isPresented: Bool = false
    @State var isShowing: Bool = false
    
    var body: some View {
        ZStack {
            
            VStack(spacing: 20) {
                Button("그냥 액션시트 띄우기") {
                    isPresented.toggle()
                }
                
                Button("커스텀 액션시트") {
                    withAnimation {
                        isShowing.toggle()
                    }
                }
            }
            .confirmationDialog("",
                                isPresented: $isPresented,
                                titleVisibility: .hidden) {
                Button {
                    print("방 정보 수정하기")
                } label: {
                    Text("방 정보 수정하기")
                        .foregroundColor(.black)
                }
                
                Button {
                    print("방장 넘기고 나가기")
                } label: {
                    Text("방장 넘기고 나가기")
                        .foregroundColor(.black)
                }
                .foregroundColor(.black)
                
                Button(role: .destructive) {
                    print("방 폭파하기")
                } label: {
                    Text("방 폭파하기")
                        .foregroundColor(.black)
                }
                
                Button(role: .cancel) {
                    print("닫기")
                } label: {
                    Text("닫기")
                }
            }
            
            if isShowing {
                Color.black
                    .opacity(isShowing ? 0.7 : 0)
                    .animation(.easeInOut(duration: 0.2), value: isShowing)
                    .edgesIgnoringSafeArea(.all)
                
                ActionSheetView(isShowing: $isShowing, action: {
                    Button {
                        print("방 정보 수정하기")
                        withAnimation {
                            isShowing = false
                        }
                    } label: {
                        Text("방 정보 수정하기")
                    }
                    .underlined(spacing: 0, height: 0.5, padding: 40)
                    
                    Button {
                        print("방장 넘기고 나가기")
                        withAnimation {
                            isShowing = false
                        }
                    } label: {
                        Text("방장 넘기고 나가기")
                    }
                    .underlined(spacing: 0, height: 0.5, padding: 40)
                    
                    Button(role: .destructive) {
                        print("방 폭파하기")
                        withAnimation {
                            isShowing = false
                        }
                    } label: {
                        Text("방 폭파하기")
                    }
                })
                .transition(.move(edge: .bottom))
                .animation(.easeInOut(duration: 0.2), value: isShowing)
            }
        }
    }
}

struct ActionSheetTestView_Previews: PreviewProvider {
    static var previews: some View {
        ActionSheetTestView()
    }
}
