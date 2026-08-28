//
//  TicTacToeViewModel.swift
//  TicTacToe
//
//  Created by Admin on 24.08.2026.
//

import Foundation
internal import Combine

class TicTacToeViewModel: ObservableObject {
    
    @Published var player1: Int = 0
    @Published var player2: Int = 0
    @Published var currentPlayer: Int = 1
    @Published var numberOfPlayers: Int = 0
    @Published var isGameOver: Bool = false
    @Published var winLine: [Int]? = nil
    
    @Published var board: [[String]] = Array(repeating: Array(repeating: "", count: 3), count: 3)
    
    
    func newGame() {
        board = Array(repeating: Array(repeating: "", count: 3), count: 3)
        currentPlayer = 1
        isGameOver = false
        winLine = nil
    }
    
    func resetScores() {
        player1 = 0
        player2 = 0
        newGame()
    }
    
    func makeMove(row: Int, col: Int) {
        if (isGameOver) { return }
        if (board[row][col] != "") { return }
        
        board[row][col] = (currentPlayer == 1) ? "X" : "O"
                                    
        endMove()
        
        if (numberOfPlayers == 1 && currentPlayer == 2) {
            Task { // новая асинхроная задача
                    
                await MainActor.run { // выполнение на главном потоке
                    self.makeMoveBot()
                }
            }
        }
        
    }
    
    func endMove() {
        let line = checkWin()
        
        if (line != nil) {
            winLine = line
            if (currentPlayer == 1) {
                player1 += 1
            } else {
                player2 += 1
            }
            isGameOver = true
        } else if (isDraw()) {
            currentPlayer = 0
            isGameOver = true
        } else {
            currentPlayer = (currentPlayer == 1) ? 2 : 1
        }
    }
    
    func makeMoveBot(){
        if (isGameOver) { return }
        
        // бот пытается победить
        for row in 0...2 {
            for col in 0...2 {
                if (board[row][col] == "") {
                    board[row][col] = "O"
                    let win = checkWin() != nil
                    if (win) {
                        board[row][col] = "O"
                        return endMove()
                    } else {
                        board[row][col] = ""
                    }
                }
            }
        }
        
        // бот пытается заблокировать победу игрока
        for row in 0...2 {
            for col in 0...2 {
                if (board[row][col] == "") {
                    board[row][col] = "X"
                    let win = checkWin() != nil
                    if (win) {
                        board[row][col] = "O"
                        return endMove()
                    } else {
                        board[row][col] = ""
                    }
                }
            }
        }
        
        // случайный ход
        var moveMade = false
        while (!moveMade) {
            let row = Int.random(in: 0...2)
            let col = Int.random(in: 0...2)
            if (board[row][col] == "") {
                board[row][col] = "O"
                moveMade = true
            }
        }
        
        return endMove()
    }
    
    func checkWin() -> [Int]? {
        for i in 0...2 {
            //строка
            if (board[i][0] == board[i][1] && board[i][1] == board[i][2] && board[i][0] != "") {
                return [i, 0, i, 2]
            }
            
            //столбец
            if (board[0][i] == board[1][i] && board[1][i] == board[2][i] && board[0][i] != "") {
                return [0, i, 2, i]
            }
        }
        
        if (board[0][0] == board[1][1] && board[1][1] == board[2][2] && board[0][0] != "") {
            return [0, 0, 2, 2]
        }
        
        if (board[0][2] == board[1][1] && board[1][1] == board[2][0] && board[0][2] != "") {
            return [0, 2, 2, 0]
        }
        
        return nil
    }
     
    func isDraw() -> Bool {
        for row in 0...2 {
            for col in 0...2 {
                if (board[row][col] == "") {
                    return false
                }
            }
        }
        return true
    }
}
