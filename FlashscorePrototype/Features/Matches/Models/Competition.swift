//
//  Competition.swift
//  FlashscorePrototype
//
//  Model: Competition data structure
//

import Foundation

struct Competition: Identifiable {
    let id: UUID
    let logoName: String
    let name: String
    let country: String
    let matchCount: Int
    let hasAudio: Bool

    init(
        id: UUID = UUID(),
        logoName: String,
        name: String,
        country: String,
        matchCount: Int,
        hasAudio: Bool = false
    ) {
        self.id = id
        self.logoName = logoName
        self.name = name
        self.country = country
        self.matchCount = matchCount
        self.hasAudio = hasAudio
    }
}

// MARK: - Match Model

struct Match: Identifiable {
    let id: UUID
    let homeTeam: String
    let homeTeamLogo: String?
    let awayTeam: String
    let awayTeamLogo: String?
    let homeScore: Int?
    let awayScore: Int?
    let time: String
    let status: String
    let isLive: Bool

    init(
        id: UUID = UUID(),
        homeTeam: String,
        homeTeamLogo: String? = nil,
        awayTeam: String,
        awayTeamLogo: String? = nil,
        homeScore: Int? = nil,
        awayScore: Int? = nil,
        time: String,
        status: String,
        isLive: Bool = false
    ) {
        self.id = id
        self.homeTeam = homeTeam
        self.homeTeamLogo = homeTeamLogo
        self.awayTeam = awayTeam
        self.awayTeamLogo = awayTeamLogo
        self.homeScore = homeScore
        self.awayScore = awayScore
        self.time = time
        self.status = status
        self.isLive = isLive
    }
}

// MARK: - Mock Data

struct MockCompetitionData {
    static let footballCompetitions: [Competition] = [
        Competition(
            logoName: "England",
            name: "Premier League",
            country: "ENGLAND",
            matchCount: 8
        ),
        Competition(
            logoName: "Austria",
            name: "Bundesliga",
            country: "AUSTRIA",
            matchCount: 1
        ),
        Competition(
            logoName: "Argentina",
            name: "Primera Nacional",
            country: "ARGENTINA",
            matchCount: 7,
            hasAudio: true
        ),
        Competition(
            logoName: "Argentina",
            name: "Primera C",
            country: "ARGENTINA",
            matchCount: 1
        ),
        Competition(
            logoName: "Armenia",
            name: "First League",
            country: "ARMENIA",
            matchCount: 4
        ),
        Competition(
            logoName: "Belgium",
            name: "Jupiler Pro League",
            country: "BELGIUM",
            matchCount: 1
        ),
        Competition(
            logoName: "Australia",
            name: "World Championship",
            country: "AUSTRALIA & OCEANIA",
            matchCount: 1
        ),
        Competition(
            logoName: "Canada",
            name: "Canadian Premier League",
            country: "CANADA",
            matchCount: 1
        ),
        Competition(
            logoName: "Brazil",
            name: "Brasileiro Women",
            country: "BRAZIL",
            matchCount: 1
        ),
        Competition(
            logoName: "Bulgaria",
            name: "First League",
            country: "BULGARIA",
            matchCount: 7
        )
    ]

    static let todaysMatches: [Match] = [
        Match(
            homeTeam: "Liverpool",
            homeTeamLogo: "Liverpool",
            awayTeam: "Man United",
            awayTeamLogo: "Man United",
            homeScore: 2,
            awayScore: 1,
            time: "90'",
            status: "Live",
            isLive: true
        ),
        Match(
            homeTeam: "Arsenal",
            homeTeamLogo: "Arsenal",
            awayTeam: "Chelsea",
            awayTeamLogo: "Chelsea",
            homeScore: 1,
            awayScore: 1,
            time: "45'",
            status: "HT",
            isLive: true
        ),
        Match(
            homeTeam: "Barcelona",
            homeTeamLogo: "Barcelona",
            awayTeam: "Real Madrid",
            awayTeamLogo: "Real",
            homeScore: 3,
            awayScore: 2,
            time: "FT",
            status: "Finished",
            isLive: false
        ),
        Match(
            homeTeam: "Dortmund",
            homeTeamLogo: "Dortmund",
            awayTeam: "Ajax",
            awayTeamLogo: "Ajax",
            time: "20:30",
            status: "Upcoming",
            isLive: false
        ),
        Match(
            homeTeam: "PSG",
            homeTeamLogo: "PSG",
            awayTeam: "Lazio",
            awayTeamLogo: "Lazio",
            time: "21:00",
            status: "Upcoming",
            isLive: false
        ),
        Match(
            homeTeam: "Valencia",
            homeTeamLogo: "Valencia",
            awayTeam: "AC Milan",
            awayTeamLogo: "AC Milan",
            homeScore: 2,
            awayScore: 0,
            time: "FT",
            status: "Finished",
            isLive: false
        )
    ]
}
