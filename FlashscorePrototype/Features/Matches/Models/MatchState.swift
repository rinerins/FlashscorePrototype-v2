import Foundation

/// Represents the current state of a match
enum MatchState {
    case live
    case scheduled
    case finished
}

/// Represents the type of participants in a match
enum ParticipantType {
    case nationalTeam
    case leagueTeam
}

/// Base participant model for matches
struct Participant: Identifiable {
    let id: UUID
    let name: String
    let logo: String
    let type: ParticipantType
    var isFavorite: Bool

    init(
        id: UUID = UUID(),
        name: String,
        logo: String,
        type: ParticipantType,
        isFavorite: Bool = false
    ) {
        self.id = id
        self.name = name
        self.logo = logo
        self.type = type
        self.isFavorite = isFavorite
    }
}
