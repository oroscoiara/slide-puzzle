//
//  SlidePuzzleView.swift
//  Puzzle.swift
//
//  Created by Iara Denise Orosco on 01/02/2026.
//

import SwiftUI

struct SlidePuzzleView: View {

    @StateObject private var viewModel =
        SlidePuzzleViewModel(level: .easy)

    var body: some View {
        VStack {

            Spacer()

            // MAIN VIEW
            VStack(spacing: 16) {

                // TITLE
                VStack(spacing: 4) {
                    Text("SLIDE PUZZLE")
                        .font(.title2)
                        .bold()
                    
                    // LEVEL PICKER
                    HStack {
                        Text("Level:")
                        Picker("Level", selection: $viewModel.level) {
                            Text("Easy").tag(Level.easy)
                            Text("Medium").tag(Level.medium)
                            Text("Hard").tag(Level.hard)
                        }
                        .pickerStyle(.menu)
                        
                        //If the user changes the level, so we create a new board
                        .onChange(of: viewModel.level) { _ in
                            viewModel.createBoard()
                        }
                    }
                    
                    Text("Moves Counter: \(viewModel.movesCount)")
                }

                // BOARD GRID
                let size = viewModel.level.size

                LazyVGrid(
                    columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: size),
                    spacing: 3
                ) {
                    ForEach(viewModel.tiles) { tile in
                        TileView(tile: tile)
                            .onTapGesture {
                                viewModel.tapTile(tile)
                            }
                    }
                }
                .padding(12)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.cyan.opacity(0.3))
                )

                // WIN LABEL
                if viewModel.isWinner {
                    Text("¡YOU WON!")
                        .font(.largeTitle)
                }

                Spacer()


                // RESET BUTTON
                Button("Reset Game") {
                    viewModel.createBoard()
                }
                .buttonStyle(.borderedProminent)
    
            }
            .padding()
        }
    }
}
