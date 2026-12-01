//
//  MockWatchlistRepository.swift
//  CineDossier
//
//  Created by Fabian Olszewski on 10/11/2026.
//

@testable import CineDossier
import Foundation

extension Movie {
    static func stub(id: Int = 1, title: String = "Stub") -> Movie {
        Movie(id: id, title: title, overview: "Overview", posterPath: nil, voteAverage: 7.5)
    }
}

final class MockWatchlistRepository: WatchlistRepository {
    var stored: [Movie]
    var error: Error?

    init(stored: [Movie] = [], error: Error? = nil) {
        self.stored = stored
        self.error = error
    }

    func items() async throws -> [Movie] {
        if let error { throw error }
        return stored
    }
    func add(_ movie: Movie) async throws {
        if let error { throw error }
        stored.append(movie)
    }
    func remove(id: Int) async throws {
        if let error { throw error }
        stored.removeAll { $0.id == id }
    }
    func contains(id: Int) async throws -> Bool {
        if let error { throw error }
        return stored.contains { $0.id == id }
    }
}

struct MockPlaybackRepository: PlaybackRepository {
    var result: Result<[PlaybackItem], Error>
    
    func items(for movie: Movie) async throws -> [PlaybackItem] {
        try result.get()
    }
}
