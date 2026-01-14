//
//  MatchesTabView.swift
//  FlashscorePrototype
//
//  Feature: Matches tab - Live scores, match lists, match details
//

import SwiftUI

struct MatchesTabView: View {
    @State private var selectedSport = "Football"
    @State private var showSportPicker = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    // Date carousel (scrollable)
                    FSDateCarousel()

                    Divider()
                        .background(Color.greyA300)
                    
                    // All games header (scrollable)
                    HStack {
                        HStack(spacing: FSSpacing.xxs8) {
                            Image(systemName: "line.3.horizontal")
                                .font(.system(size: 18))
                                .foregroundColor(.brandSlateBlack500)

                            Text("All games")
                                .font(.headingM)
                                .foregroundColor(.brandSlateBlack500)
                        }

                        Spacer()

                        HStack(spacing: FSSpacing.xs16) {
                            Image(systemName: "headphones")
                                .font(.system(size: 16))
                                .foregroundColor(.greyC500)

                            Text("11")
                                .font(.bodyMBold)
                                .foregroundColor(.white)
                                .frame(minWidth: 32)
                                .padding(.vertical, FSSpacing.xxxs4)
                                .background(Color.brandRed500)
                                .cornerRadius(4)

                            Text("109")
                                .font(.bodyMBold)
                                .foregroundColor(.greyC500)
                        }
                    }
                    .padding(.horizontal, FSSpacing.xs16)
                    .padding(.vertical, FSSpacing.xxs12)
                    .background(Color.white)
                    
                    Divider()
                        .background(Color.greyA300)

                    // Today's Matches header
                    FSHeadersListSection(
                        title: "Today's Matches"
                    )

                    // Match list simulated - no real/existing MatchRowComponent called! tbd
                    VStack(spacing: 1) {
                        ForEach(MockCompetitionData.todaysMatches) { match in
                            NavigationLink(destination: MatchDetailView()) {
                                FSMatchRow(
                                    homeTeam: match.homeTeam,
                                    homeTeamLogo: match.homeTeamLogo,
                                    awayTeam: match.awayTeam,
                                    awayTeamLogo: match.awayTeamLogo,
                                    homeScore: match.homeScore,
                                    awayScore: match.awayScore,
                                    time: match.time,
                                    status: match.status,
                                    isLive: match.isLive
                                )
                            }
                            .buttonStyle(.plain)
                        }
                      
                    }

                    Divider()
                        .background(Color.greyA300)
                        .padding(.top, 8)

                    // Competitions header
                    FSHeadersListSection(
                        title: "Competitions [A-Z]"
                    )

                    // Competition list
                    VStack(spacing: 1) {
                        ForEach(MockCompetitionData.footballCompetitions) { competition in
                            FSCompetitionRow(
                                logoName: competition.logoName,
                                competitionName: competition.name,
                                country: competition.country,
                                matchCount: competition.matchCount,
                                hasAudio: competition.hasAudio
                            )
                            Divider()
                                .background(Color.greyA300)
                        }
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: { showSportPicker = true }) {
                        HStack(spacing: 8) {
                            Image("flashscore-symbol-positive")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(height: 24)
                            Text(selectedSport)
                                .font(.headingL)
                        }
                    }
                }
                
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Button(action: {}) {
                        Image(FSIconName.gift)
                            .resizable()
                            .frame(width: 20, height: 20)
                            .overlay(
                                Circle()
                                    .fill(Color.brandRed500)
                                    .frame(width: 8, height: 8)
                                    .offset(x: 6, y: -6)
                            )
                    }

                    Button(action: {}) {
                        Image(FSIconName.search)
                            .resizable()
                            .frame(width: 20, height: 20)
                    }

                    Button(action: {}) {
                        Image(FSIconName.profile)
                            .resizable()
                            .frame(width: 20, height: 20)
                    }
                }
            }
            .sheet(isPresented: $showSportPicker) {
                SportPickerView(selectedSport: $selectedSport)
            }
        }
    }
}

#Preview {
    MatchesTabView()
}
