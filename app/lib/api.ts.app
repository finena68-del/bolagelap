/**
 * BolaGelap - API Integration for API-Football
 * Season 2025
 */

import { 
  ApiResponse, 
  ApiResponseSingle,
  League, 
  MatchResponse, 
  Standing, 
  Team,
  TopScorer,
  Fixture,
  H2H
} from '../types';

// API Configuration
const API_KEY = process.env.API_FOOTBALL_KEY;
const API_HOST = process.env.API_FOOTBALL_HOST || 'api-football-v1.p.rapidapi.com';
const API_URL = process.env.API_FOOTBALL_URL || 'https://api-football-v1.p.rapidapi.com/v3';
const CURRENT_SEASON = process.env.CURRENT_SEASON || '2025';

/**
 * Make API request to API-Football
 */
async function fetchApi<T>(endpoint: string, params: Record<string, string> = {}): Promise<T> {
  const url = new URL(`${API_URL}${endpoint}`);
  
  // Add query parameters
  Object.entries(params).forEach(([key, value]) => {
    if (value) {
      url.searchParams.append(key, value);
    }
  });

  const options = {
    method: 'GET',
    headers: {
      'X-RapidAPI-Key': API_KEY || '',
      'X-RapidAPI-Host': API_HOST,
    },
  };

  try {
    const response = await fetch(url.toString(), options);
    
    if (!response.ok) {
      throw new Error(`API Error: ${response.status} ${response.statusText}`);
    }
    
    const data = await response.json();
    return data as T;
  } catch (error) {
    console.error('API Fetch Error:', error);
    throw error;
  }
}

/**
 * Get all available leagues
 */
export async function getLeagues(): Promise<League[]> {
  const data = await fetchApi<ApiResponse<League>>('/leagues', {
    season: CURRENT_SEASON,
  });
  
  // Filter and return unique leagues
  const leagues = data.response || [];
  const uniqueLeagues = leagues.filter((league, index, self) => 
    index === self.findIndex((l) => l.id === league.id)
  );
  
  return uniqueLeagues;
}

/**
 * Get league by ID
 */
export async function getLeagueById(leagueId: number): Promise<League | null> {
  const data = await fetchApi<ApiResponse<League>>('/leagues', {
    id: leagueId.toString(),
    season: CURRENT_SEASON,
  });
  
  return data.response?.[0] || null;
}

/**
 * Get matches by date
 */
export async function getMatchesByDate(date: string): Promise<MatchResponse[]> {
  const data = await fetchApi<ApiResponse<MatchResponse>>('/fixtures', {
    date,
    season: CURRENT_SEASON,
  });
  
  return data.response || [];
}

/**
 * Get matches by league
 */
export async function getMatchesByLeague(leagueId: number): Promise<MatchResponse[]> {
  const data = await fetchApi<ApiResponse<MatchResponse>>('/fixtures', {
    league: leagueId.toString(),
    season: CURRENT_SEASON,
  });
  
  return data.response || [];
}

/**
 * Get live matches
 */
export async function getLiveMatches(): Promise<MatchResponse[]> {
  const data = await fetchApi<ApiResponse<MatchResponse>>('/fixtures', {
    live: 'all',
    season: CURRENT_SEASON,
  });
  
  return data.response || [];
}

/**
 * Get upcoming matches
 */
export async function getUpcomingMatches(leagueId?: number): Promise<MatchResponse[]> {
  const params: Record<string, string> = {
    season: CURRENT_SEASON,
    next: '20',
  };
  
  if (leagueId) {
    params.league = leagueId.toString();
  }
  
  const data = await fetchApi<ApiResponse<MatchResponse>>('/fixtures', params);
  return data.response || [];
}

/**
 * Get match by ID
 */
export async function getMatchById(matchId: number): Promise<MatchResponse | null> {
  const data = await fetchApi<ApiResponseSingle<MatchResponse>>('/fixtures', {
    id: matchId.toString(),
  });
  
  return data.response || null;
}

/**
 * Get team by ID
 */
export async function getTeamById(teamId: number): Promise<Team | null> {
  const data = await fetchApi<ApiResponse<Team>>('/teams', {
    id: teamId.toString(),
  });
  
  return data.response?.[0] || null;
}

/**
 * Get teams by league
 */
export async function getTeamsByLeague(leagueId: number): Promise<Team[]> {
  const data = await fetchApi<ApiResponse<Team>>('/teams', {
    league: leagueId.toString(),
    season: CURRENT_SEASON,
  });
  
  return data.response || [];
}

/**
 * Get league standings
 */
export async function getStandings(leagueId: number): Promise<Standing[]> {
  const data = await fetchApi<ApiResponse<Standing>>('/standings', {
    league: leagueId.toString(),
    season: CURRENT_SEASON,
  });
  
  // Return the first standing table (usually the main one)
  if (data.response && data.response.length > 0) {
    const leagueStandings = data.response[0];
    if (leagueStandings.league?.standings) {
      // Get the first table (overall)
      return leagueStandings.league.standings[0] || [];
    }
  }
  
  return [];
}

/**
 * Get top scorers for a league
 */
export async function getTopScorers(leagueId: number): Promise<TopScorer[]> {
  const data = await fetchApi<ApiResponse<TopScorer>>('/players/topscorers', {
    league: leagueId.toString(),
    season: CURRENT_SEASON,
  });
  
  return data.response || [];
}

/**
 * Get head to head between two teams
 */
export async function getHeadToHead(team1Id: number, team2Id: number): Promise<MatchResponse[]> {
  const data = await fetchApi<ApiResponse<MatchResponse>>('/fixtures/headtohead', {
    h2h: `${team1Id}-${team2Id}`,
    season: CURRENT_SEASON,
  });
  
  return data.response || [];
}

/**
 * Get match statistics
 */
export async function getMatchStatistics(fixtureId: number): Promise<any> {
  const data = await fetchApi<ApiResponseSingle<any>>('/fixtures/statistics', {
    fixture: fixtureId.toString(),
  });
  
  return data.response || null;
}

/**
 * Get popular leagues
 * Returns common leagues that users typically follow
 */
export async function getPopularLeagues(): Promise<League[]> {
  const leagueIds = [
    39,   // Premier League (England)
    140,  // La Liga (Spain)
    135,  // Serie A (Italy)
    78,   // Bundesliga (Germany)
    61,   // Ligue 1 (France)
    2,    // UEFA Champions League
    3,    // UEFA Europa League
    771,  // MLS (USA)
    894,  // Liga 1 Indonesia
  ];
  
  const allLeagues = await getLeagues();
  
  // Filter to get only the popular leagues
  const popularLeagues = allLeagues.filter(league => 
    leagueIds.includes(league.id)
  );
  
  return popularLeagues;
}

/**
 * Get league by country
 */
export async function getLeaguesByCountry(country: string): Promise<League[]> {
  const data = await fetchApi<ApiResponse<League>>('/leagues', {
    country,
    season: CURRENT_SEASON,
  });
  
  return data.response || [];
}
