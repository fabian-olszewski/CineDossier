//
//  DetailsViewModelTests.swift
//  CineDossier
//
//  Created by Fabian Olszewski on 01/12/2026.
//

import XCTest
@testable import CineDossier

@MainActor
final class DetailsViewModelTests: XCTestCase {
    private func makeSUT(playback: Result<[PlaybackItem], Error> = .success([.stub(id: "a")]),
                         watchlist: MockWatchlistRepository = MockWatchlistRepository(),
                         movie: Movie = .stub()) -> DetailsViewModel {
        DetailsViewModel(movie: movie,
                         playbackRepository: MockPlaybackRepository(result: playback),
                         watchlistRepository: watchlist)
    }

    func testDidTapPlayPresentsPlayerWhenItemsAvailable() async {
        let sut = makeSUT()
        await sut.didTapPlay()
        XCTAssertTrue(sut.isPlayerPresented)
        XCTAssertEqual(sut.playbackItems.count, 1)
        XCTAssertFalse(sut.isLoadingPlayback)
    }

    func testDidTapPlayShowsErrorForEmptyList() async {
        let sut = makeSUT(playback: .success([]))
        await sut.didTapPlay()
        XCTAssertFalse(sut.isPlayerPresented)
        XCTAssertNotNil(sut.errorMessage)
        XCTAssertFalse(sut.isLoadingPlayback)
    }

    func testDidTapPlayShowsErrorWhenRepositoryFails() async {
        let sut = makeSUT(playback: .failure(TestError()))
        await sut.didTapPlay()
        XCTAssertFalse(sut.isPlayerPresented)
        XCTAssertNotNil(sut.errorMessage)
        XCTAssertFalse(sut.isLoadingPlayback)
    }

    func testLoadWatchlistStateReflectsRepository() async {
        let movie = Movie.stub(id: 7)
        let sut = makeSUT(watchlist: MockWatchlistRepository(stored: [movie]), movie: movie)
        await sut.loadWatchListState()
        XCTAssertTrue(sut.isInWatchlist)
    }

    func testToggleAddsMovieWhenNotInWatchlist() async {
        let repo = MockWatchlistRepository()
        let movie = Movie.stub(id: 7)
        let sut = makeSUT(watchlist: repo, movie: movie)
        await sut.toggleWatchlist()
        XCTAssertTrue(sut.isInWatchlist)
        XCTAssertEqual(repo.stored, [movie])
    }

    func testToggleRemovesMovieWhenInWatchlist() async {
        let movie = Movie.stub(id: 7)
        let repo = MockWatchlistRepository(stored: [movie])
        let sut = makeSUT(watchlist: repo, movie: movie)
        await sut.loadWatchListState()
        await sut.toggleWatchlist()
        XCTAssertFalse(sut.isInWatchlist)
        XCTAssertTrue(repo.stored.isEmpty)
    }

    func testToggleKeepsStateAndShowsErrorWhenRepositoryFails() async {
        let repo = MockWatchlistRepository(error: TestError())
        let sut = makeSUT(watchlist: repo)
        await sut.toggleWatchlist()
        XCTAssertFalse(sut.isInWatchlist)
        XCTAssertNotNil(sut.errorMessage)
    }
}
