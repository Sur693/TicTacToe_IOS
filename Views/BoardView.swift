//
//  BoardView.swift
//  TicTacToe
//
//  Created by Admin on 24.08.2026.
//

import SwiftUI

struct BoardView: View {
    @ObservedObject var viewModel: TicTacToeViewModel
    
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                ForEach(0...2, id: \.self) { row in
                    HStack(spacing: 0) {
                        ForEach(0...2, id: \.self) { column in
                            Button(action: {
                                viewModel.makeMove(row: row, col: column)
                            }) {
                                DrawView(value: viewModel.board[row][column])
                                    .frame(width: 100, height: 100)
                            }
                            .border(Color.gray, width: 2)
                            .disabled(viewModel.isGameOver || viewModel.numberOfPlayers == 1 && viewModel.currentPlayer == 2)
                        }
                    }
                }
            }
            .overlay(
                Rectangle().stroke(Color.gray, lineWidth: 2)
                )
            if let line = viewModel.winLine {
                WinLineView(row1: line[0], col1: line[1], row2: line[2], col2: line[3])
                    .frame(width: 300, height: 300)
            }
        }
    }
}

struct DrawView: View {
    let value: String
    
    var body: some View {
        switch value {
        case "X":
            Canvas { context, size in
                var path = Path()
                path.move(to: .init(x: 10, y: 10))
                path.addLine(to: .init(x: size.width - 10, y: size.height - 10))
                path.move(to: .init(x: size.width - 10, y: 10))
                path.addLine(to: .init(x: 10, y: size.height - 10))
                context.stroke(path, with: .color(.red), lineWidth: 4)
            }
        case "O":
            Circle()
                .stroke(Color.blue, lineWidth: 4)
                .padding(10)
        default:
            Color.clear
        }
    }
}

struct WinLineView: View {
    let row1: Int
    let col1: Int
    let row2: Int
    let col2: Int
    
    var body: some View {
        
        Canvas { context, size in
            let cellWidth = size.width / 3
            let cellHeight = size.height / 3
            
            var path = Path()
            
            if row1 == row2 {
                let y = CGFloat(row1) * cellHeight + cellHeight / 2
                path.move(to: .init(x: 10, y: y))
                path.addLine(to: .init(x: size.width - 10, y: y))
            } else if col1 == col2 {
                let x = CGFloat(col1) * cellWidth + cellWidth / 2
                path.move(to: .init(x: x, y: 10))
                path.addLine(to: .init(x: x, y: size.height - 10))
            } else {
                if row1 == 0 && col1 == 0 {
                    path.move(to: .init(x: 10, y: 10))
                    path.addLine(to: .init(x: size.width - 10, y: size.height - 10))
                } else {
                    path.move(to: .init(x: size.width - 10, y: 10))
                    path.addLine(to: .init(x: 10, y: size.height - 10))
                }
            }
            
            context.stroke(path, with: .color(.green), lineWidth: 8)
        }
    }
}

#Preview {
    let vm = TicTacToeViewModel()
    vm.board[0][0] = "X"
    vm.board[1][1] = "O"
    return BoardView(viewModel: vm)
}
