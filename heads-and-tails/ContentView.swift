//
//  ContentView.swift
//  heads-and-tails
//
//  Created by Andrey Korotkow on 18.11.2025.
//

import SwiftUI

struct ContentView: View {
    // MARK: СВОЙСТВА\
    @State var selection: String = "игра"
    let game: [String] = ["орел","решка"]
    @State var randomResult: String = ""
    @State var result: [String:Int] = ["man": 0,"mac": 0]
    @State var history: [[String:Int]] = []
    @State var buttonTextStart: String = "Начать новую игру"
    @State var board:String = "Текущий счет 0:0"
    @State var message: String = ""
    @State var roundCount: Int = 0
    @State var startGame: Bool = true
    @State var button1disabled = false
    @State var buttons2disabled = false
    @State var button1Color = Color.black
    @State var buttonEagleColor = Color.gray
    @State var buttonTailsColor = Color.gray
    // MARK: BODY
    var body: some View {
        TabView(selection: $selection,
                content: {// START: TabView
            ZStack{// START: ZStack
                // Фон
                Color.yellow.ignoresSafeArea()
                // Передний пдан
                VStack{// START: ZStack
                    Text(board)
                        .font(.largeTitle)
                        .padding(4)
                        .frame(maxWidth: .infinity)
                        .background()
                        .cornerRadius(10)
                    Text("Бросок \(roundCount)")
                        .font(.largeTitle)
                    Spacer()
                    Text(message)
                        .font(.largeTitle)
                    Spacer()
                        Button(action: {// START: Button start
                            buttonBlack()
                        }, label: {
                            Text(buttonTextStart)
                                .font(.title)
                                .foregroundColor(.white)
                                .padding(10)
                                .frame(maxWidth: .infinity)
                                .background(button1Color)
                                .cornerRadius(5)
                        }).disabled(button1disabled)// END: button start
                    Spacer()
                    HStack{
                        Button(action: {
                            displayMessage()
                            score(answer: "решка")
                            buttonDisabled(answer: "решка")
                            startNewGame()
                        }, label: {
                            Text(game[0])
                                .font(.title)
                                .foregroundColor(.white)
                                .frame(width: 150, height: 50)
                                .background(buttonEagleColor)
                                .cornerRadius(50)
                        }).disabled(buttons2disabled)
                        Spacer()
                        Button(action: {
                            displayMessage()
                            score(answer: "решка")
                            buttonDisabled(answer: "решка")
                            startNewGame()
                        }, label: {
                            Text(game[1])
                                .font(.title)
                                .foregroundColor(.white)
                                .frame(width: 150, height: 50)
                                .background(buttonTailsColor)
                                .cornerRadius(50)
                        }).disabled(buttons2disabled)
                    }
                }// END: ZStack
                .padding()
            }// END: ZStack
            .tabItem{Text("Игра")
            }.tag("Игра")
            
            ZStack{// START: ZStack
                // Фон
                Color.black.ignoresSafeArea()
                // Передний пдан
                ScrollView(showsIndicators: false)
                {// START: ScrollView
                    VStack{// START: ZStack
                        ForEach(history, id: \.self) { i in
                            if i["man"]! > i["mac"]! {
                                Text("Вы победили \(i["man"]!):\(i["mac"]!)")
                                    .font(.title)
                                    .padding(2)
                                    .frame(maxWidth: .infinity)
                                    .background(.yellow)
                                    .cornerRadius(10)
                            } else {
                                Text("Вы проиграли \(i["man"]!):\(i["mac"]!)")
                                    .font(.title)
                                    .padding(2)
                                    .frame(maxWidth: .infinity)
                                    .background(.yellow)
                                    .cornerRadius(10)
                            }
                        }
                    }// END: ZStack
                }// END: ScrollView
                .padding()
            }// END: ZStack
            .tabItem{Text("Результаты")
            }.tag("Результаты")
        })// END: TabView
    }
    func displayMessage() {
        if randomResult == "орел" {
            message = "Выпала решка!"
            
        }
        if randomResult == "решка" {
            message = "Выпал орел!"
        }
    }
    
    func score(answer: String) {

        if answer == randomResult {
            result["man"]! += 1
        } else {
            result["mac"]! += 1
        }
    }
    func buttonDisabled(answer: String) {
        buttons2disabled = true
        if answer == "решка" {
            buttonEagleColor = .gray.opacity(0.1)
            buttonTailsColor = .gray
        } else {
            buttonEagleColor = .gray
            buttonTailsColor = .gray.opacity(0.1)
        }
        button1disabled = false
        button1Color = .black
    }
    
    func startNewGame() {
        if roundCount < 5 {
            buttonTextStart = "Бросить монетку"
            board = "Текущий счет \(result["man"]!):\(result["mac"]!)"
        } else {
            history.append(result)
            buttonTextStart = "Начать новую игру"
            if result["man"]! > result["mac"]! {
                board = "Вы победили \(result["man"]!):\(result["mac"]!)"
            } else {
                board = "Вы проиграли \(result["man"]!):\(result["mac"]!)"
            }
            roundCount = 0
            result = ["man": 0, "mac": 0]
        }
    }
    func buttonBlack() {
        if roundCount == 0 {
            board = "Вы проиграли \(result["man"]!):\(result["mac"]!)"
        }
        randomResult = game.randomElement()!
        button1disabled = true
        button1Color = .yellow
        buttonTextStart = ""
        roundCount += 1
        buttons2disabled = false
        buttonEagleColor = Color.blue
        buttonTailsColor = Color.red
        message = "орел или решка?"
    }
}
// MARK: ПРЕДВАРИТЕЛЬНЫЙ ПРОСМОТР
#Preview {
    ContentView()
}
