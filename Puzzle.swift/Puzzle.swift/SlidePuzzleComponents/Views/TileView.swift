//
//  TileView.swift
//  Puzzle.swift
//
//  Created by Iara Denise Orosco on 01/02/2026.
//

import SwiftUI

struct TileView: View {

    let tile: TileModel

    var body: some View {
        ZStack {
            
            // TILE WITH NUMBER VALUE
            if let value = tile.value {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.white)

                Text("\(value)")
                    .font(.title)
                    .bold()
                    .foregroundColor(.black)
            } else {
                // WHITE SPACE TILE
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.white.opacity(0.001))
            }
        }
        .aspectRatio(1, contentMode: .fit)
    }
}
