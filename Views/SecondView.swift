//
//  SecondView.swift
//  TicTacToe
//
//  Created by Admin on 24.08.2026.
//
import SwiftUI

struct SecondView: View {
    
    @ObservedObject var viewModel: TicTacToeViewModel
    @Binding var path: NavigationPath
    
    var body: some View {
        GeometryReader { geometry in
            let isLandscape = geometry.size.width > geometry.size.height
            
            if isLandscape {
                HStack {
                    Spacer()
                    
                    BoardView(viewModel: viewModel)
                    Spacer()
                    VStack {
                        ScoreView(player1: viewModel.player1, player2: viewModel.player2)
                        Buttons(viewModel: viewModel)
                    }
                    Spacer()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            } else {
                VStack {
                    ScoreView(player1: viewModel.player1, player2: viewModel.player2)
                        .padding(.top, 20)
                    BoardView(viewModel: viewModel)
                        .padding(.top, 20)
                    Buttons(viewModel: viewModel)
                        .padding(.top, 20)
                    Spacer()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .multilineTextAlignment(.center)
            }
        }
        .alert(alertMessage, isPresented: $viewModel.isGameOver) {
            Button("OK") {}
        }
    }

    var alertMessage: String {
        switch viewModel.numberOfPlayers {
        case 1:
            switch viewModel.currentPlayer {
            case 1: return "Вы победили"
            case 2: return "Вы проиграли"
            default: return "Ничья!"
            }
        case 2:
            switch viewModel.currentPlayer {
            case 1: return "Победил игрок 1!"
            case 2: return "Победил игрок 2!"
            default: return "Ничья!"
            }
        default:
            return "Игра окончена"
        }
    }
}

struct ScoreView: View {
    let player1: Int
    let player2: Int
    
    var body: some View {
        VStack {
            Text("Счёт:")
                .padding(.bottom, 10)
            
            HStack(spacing: 20) {
                Text("Игрок 1: \(player1)")
                Text("Игрок 2: \(player2)")
            }.padding(.bottom, 20)
        }
    }
}

struct Buttons: View {
    @ObservedObject var viewModel: TicTacToeViewModel
    
    var body: some View {
        HStack(spacing: 15) {
            Button(action: {
                viewModel.resetScores()
            }) {
                Text("Сбросить счёт")
                    .foregroundStyle(.white)
                    .padding(14)
                    .frame(width: 150)
                    .background(Color.blue)
                    .clipShape(Capsule())
            }
            Button(action: {
                viewModel.newGame()
            }) {
                Text("Новая игра")
                    .foregroundStyle(.white)
                    .padding(14)
                    .frame(width: 130)
                    .background(Color.blue)
                    .clipShape(Capsule())
            }
        }
    }
}
