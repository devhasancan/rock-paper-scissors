//
//  ContentView.swift
//  rockPapperScissors
//
//  Created by Can 🚀 on 29.06.2026.
//

import SwiftUI

struct StringStyle: ViewModifier {
    var textColor: Color
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: 40, weight: .black, design: .rounded))
            .foregroundStyle(textColor)
            .multilineTextAlignment(.center)
            .shadow(color: .black.opacity(0.3), radius: 3, x: 0, y: 3)
    }
}

struct ContentView: View {
    
    @State private var selectionOfSystem = Int.random(in: 0...2)
    @State private var selectionOfMatchState: Bool = true
    @State private var score: Int = 0
    @State private var question: Int = 1
    @State private var isGameOver = false
    private let options = ["📄", "🪨", "✂️"]
    private let winningMoves = ["✂️", "📄", "🪨"]
    private let losingMoves = ["🪨", "✂️", "📄"]
    
    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    Text("Score: \(score)")
                        .font(.system(.title2, weight: .bold))
                        .foregroundStyle(.white)
                        .padding()
                    Spacer()
                    Text("Question: \(question)/10")
                        .font(.system(.title2, weight: .bold))
                        .foregroundStyle(.white)
                        .padding()
                }
                Spacer()
                VStack(spacing: 40) {
                    VStack(spacing: 10) {
                        Text("App Choice")
                            .font(.title2.bold())
                            .foregroundStyle(.white)
                        
                        Text(options[selectionOfSystem])
                            .font(.system(size: 80))
                            .shadow(color: .black.opacity(0.3), radius: 4, x: 0, y: 5)
                            
                    }
                    VStack(spacing: 5) {
                        Text("Your Goal")
                            .font(.headline)
                            .foregroundStyle(.white.opacity(0.7))
                        
                        Text(selectionOfMatchState ? "WIN" : "WASTED")
                            .stringStyle(color: selectionOfMatchState ? .green : .red)
                    }
                    
                        
                }
                Spacer()
                HStack(spacing: 25) {
                    ForEach(options, id: \.self) { option in
                        Button {
                            checkMove(userSelection: option)
                            nextQuestion()
                        } label: {
                            Text(option)
                                .font(.system(size: 45))
                                .padding()
                                .background(.ultraThinMaterial)
                                .clipShape(Circle())
                                .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 5)
                        }
                    }
                }
                .padding(.bottom, 20)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.indigo.gradient)
            .alert("Game Over", isPresented: $isGameOver) {
                Button("Restart", action: restartGame)
            } message: {
                Text("Your total score is \(score)")
            }
            
        }
    }
    
    func checkMove(userSelection: String) {
        if selectionOfMatchState {
            if userSelection == winningMoves[selectionOfSystem] {
                score += 10
            } else {
                score -= 10
            }
        } else {
            if userSelection == losingMoves[selectionOfSystem] {
                score += 10
            } else {
                score -= 10
            }
        }
    }
    
    func nextQuestion() {
        if question < 10 {
            selectionOfSystem = Int.random(in: 0...2)
            selectionOfMatchState = Bool.random()
            question += 1
        } else {
            isGameOver = true
        }
    }
    
    func restartGame() {
        selectionOfSystem = Int.random(in: 0...2)
        selectionOfMatchState = Bool.random()
        question = 1
        score = 0
    }
    
}

extension View {
    func stringStyle(color: Color = Color(red: 215.0/255.0, green: 204.0/255.0, blue: 200.0/255.0)) -> some View {
        modifier(StringStyle(textColor: color))
    }
}

#Preview {
    ContentView()
}
