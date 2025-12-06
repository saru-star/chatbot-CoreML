//
//  ContentView.swift
//  ChatterBot
//
//  Created by Sarubala on 26/02/24.
//

import SwiftUI

struct Message: Hashable{
    var message : String
    var isReceived : Bool
    var date: Date
    
}

struct ContentView: View {
    
    @State var msgText: String = ""
    @State var messages: [Message] = []
    
    
    var body: some View {
        VStack{
            HStack{
                Image("botimage")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 50,height:50)
                    .clipped()
                    .cornerRadius(50)
                
                Text("ChatterBot")
                    .foregroundStyle(Color("whitecustom"))
                    .font(.title)
                    .shadow(color: .black, radius: 2,x: 1, y: 1)
                Spacer()
                
            }
            .padding(.vertical)
            .padding(.horizontal)
            .background(Color("redcustom"))
            
            
            ScrollView{
                ForEach(messages, id: \.self){msg in
                    
                    VStack {
                        if !msg.isReceived{
                            Text(String(describing: msg.date.formatted()))
                                .foregroundStyle(Color.gray)
                                .opacity(0.5)
                        }
                        HStack{
                            if !msg.isReceived{
                                Spacer()
                            }
                            Text(msg.message)
                                .fixedSize(horizontal: false, vertical: true)
                                .multilineTextAlignment(msg.isReceived ? .leading : .trailing)
                                .font(.subheadline)
                                .fontWeight(.regular)
                                .frame(minWidth: 0, maxWidth: 200, alignment: msg.isReceived ? .leading : .trailing)
                                .scaledToFit()
                                .padding(.all)
                                .background(msg.isReceived ? Color("pinkcustom") : Color("greycustom"))
                                .cornerRadius(15)
                                .padding(msg.isReceived ? .leading : .trailing)
                            if msg.isReceived{
                                Spacer()
                            }
                            
                        }
                        
                    }
                }
                .rotationEffect(.degrees(180))
                
            }
            .rotationEffect(.degrees(180))
            
            HStack{
                TextField("Type your prompt here", text: $msgText)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(20)
                    .onSubmit {
                        if !msgText.isEmpty{
                            sendMessage(msg: msgText)
                        }
                    }
                
                Button.init {
                    if !msgText.isEmpty{
                        sendMessage(msg: msgText)
                    }
                } label: {
                    Image(systemName: "paperplane.fill")
                        .foregroundStyle(Color.white)
                        .font(.system(size: 26))
                }
            }
            .padding()
            .background(Color.gray)
        }
        
    }
    
    func sendMessage(msg: String){
        
        withAnimation {
            msgText = ""
            messages.append(Message(message: msg, isReceived: false, date: .now))
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1){
            withAnimation {
                messages.append(Message(message: BotResponse.shared.receiveResponse(message: msg), isReceived: true, date: .now))
            }
            
        }
    }
}

#Preview {
    ContentView()
}
