//
//  Untitled.swift
//  TicTacToe
//
//  Created by Admin on 24.08.2026.
//

import SwiftUI

struct FirstView: View {
    
    @ObservedObject var viewModel: TicTacToeViewModel // следим за изменениями vm
    @Binding var path: NavigationPath // ссылка на переменную
    
    var body: some View {
        
        VStack {
            Text("КРЕСТИКИ НОЛИКИ")
                .font(.system(size: 50, weight: .bold))
                .tracking(2)
                .multilineTextAlignment(.center)
                .padding(.bottom, 24)
            Button(action: {
                viewModel.numberOfPlayers = 1
                viewModel.resetScores()
                path.append("second")
            }) {
                Text("1 Игрок")
                    .foregroundStyle(.white)
                    .padding(14)
                    .frame(width: 100)
                    .background(Color.blue)
                    .clipShape(Capsule())
            }
            Button(action: {
                viewModel.numberOfPlayers = 2
                viewModel.resetScores()
                path.append("second")
            }){
                Text("2 Игрока")
                    .foregroundStyle(.white)
                    .padding(14)
                    .frame(width: 100)
                    .background(Color.blue)
                    .clipShape(Capsule())
            }
        }
    }
}

#Preview {
    FirstView(
        viewModel: TicTacToeViewModel(),
        path: .constant(NavigationPath())
    )
}
