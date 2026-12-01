//
//  WatchlistViewModelTests.swift
//  CineDossier
//
//  Created by Fabian Olszewski on 01/12/2026.
//

import XCTest
@testable import CineDossier

@MainActor
final class WatchlistViewModelTests: XCTestCase {
    func testLoadSetsMovies() async {
        let movies = [Movie.stub(id: 1), Movie.stub(id: 2)]
        let sut = WatchlistViewModel(watchlistRepository: MockWatchlistRepository(stored: movies))
        await sut.loadWatchlistItems()
        XCTAssertEqual(sut.movies, movies)
        XCTAssertNil(sut.errorMessage)
        XCTAssertFalse(sut.isLoading)
    }

    func testLoadFailureSetsErrorMessage() async {
        let sut = WatchlistViewModel(watchlistRepository: MockWatchlistRepository(error: TestError()))
        await sut.loadWatchlistItems()
        XCTAssertNotNil(sut.errorMessage)
        XCTAssertFalse(sut.isLoading)
    }

    func testSuccessfulReloadClearsPreviousError() async {
        let repo = MockWatchlistRepository(error: TestError())
        let sut = WatchlistViewModel(watchlistRepository: repo)
        await sut.loadWatchlistItems()
        repo.error = nil
        await sut.loadWatchlistItems()
        XCTAssertNil(sut.errorMessage)
    }
}
