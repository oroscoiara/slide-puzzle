//
//  SlidePuzzleViewModel.swift
//  Puzzle.swift
//
//  Created by Iara Denise Orosco on 01/02/2026.
//

import Foundation
import SwiftUI

final class SlidePuzzleViewModel: ObservableObject {

    @Published var level: Level
    @Published var tiles: [TileModel] = []
    @Published var movesCount: Int = 0
    @Published var isWinner: Bool = false
    private let emptyValue: Int? = nil

    init(level: Level) {
        self.level = level
        createBoard()
    }

    func createBoard() {
        let size = level.size

        let numbers =
            Array(1...(size * size - 1)).map { Optional($0) } + [emptyValue]

        var shuffled: [Int?]
        repeat {
            shuffled = numbers.shuffled()
        } while !isSolvable(shuffled, size: size)

        tiles = shuffled.enumerated().map {
            TileModel(id: $0.offset, value: $0.element)
        }

        movesCount = 0
        isWinner = false
    }

    // MARK: - Tile Movement
    func tapTile(_ tile: TileModel) {
        guard let tileIndex = tiles.firstIndex(of: tile),
              let emptyIndex = tiles.firstIndex(where: { $0.value == nil }),
              isAdjacent(tileIndex, emptyIndex)
        else { return }

        tiles.swapAt(tileIndex, emptyIndex)
        movesCount += 1
        validateWinningCondition()
    }

    internal func isAdjacent(_ a: Int, _ b: Int) -> Bool {
        let size = level.size

        let rowA = a / size
        let colA = a % size
        let rowB = b / size
        let colB = b % size

        return abs(rowA - rowB) + abs(colA - colB) == 1
    }

    private func validateWinningCondition() {
        let values = tiles.map { $0.value }
        let expected =
            Array(1...(tiles.count - 1)).map { Optional($0) } + [nil]

        isWinner = values == expected
    }

    internal func isSolvable(_ array: [Int?], size: Int) -> Bool {
        let inversions = countInversions(array)

        if size % 2 == 1 {
            return inversions % 2 == 0
        } else {
            let blankIndex = array.firstIndex(where: { $0 == nil })!
            let blankRowFromBottom = size - (blankIndex / size)

            return (blankRowFromBottom % 2 == 0) != (inversions % 2 == 0)
        }
    }

    private func countInversions(_ array: [Int?]) -> Int {
        let filtered = array.compactMap { $0 }
        var inversions = 0

        for i in 0..<filtered.count {
            for j in i + 1..<filtered.count {
                if filtered[i] > filtered[j] {
                    inversions += 1
                }
            }
        }
        return inversions
    }
}

enum Level: String, CaseIterable, Hashable {
    case easy
    case medium
    case hard

    var size: Int {
        switch self {
        case .easy: return 3
        case .medium: return 4
        case .hard: return 5
        }
    }
}
