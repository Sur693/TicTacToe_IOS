//
//  ContentView.swift
//  TicTacToe
//
//  Created by Admin on 24.08.2026.
//

import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = TicTacToeViewModel() // создаем единственный экзмепляр vm, который передаем на оба экрана
    @State private var path = NavigationPath() // история переходов
    
    var body: some View {
        NavigationStack (path: $path) { // контейнер, следящий за path
            FirstView(viewModel: viewModel, path: $path )
                .navigationDestination(for: String.self) { route in // если в path добавили строку
                    if route == "second" {
                        SecondView(viewModel: viewModel, path: $path)
                    }
                }
        }
    }
}

#Preview {
    ContentView()
}
