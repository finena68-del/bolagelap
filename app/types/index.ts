/**
 * BolaGelap - TypeScript Types for API-Football
 * Season 2025
 */

// League Types
export interface League {
  id: number;
  name: string;
  country: string;
  country_code: string;
  logo: string;
  flag: string;
  season: number;
}

export interface LeagueResponse {
  league: League;
  country: {
    name: string;
    code: string;
    flag: string;
  };
}

// Team Types
export interface Team {
  id: number;
  name: string;
  logo: string;
  country: string;
}

// Match Types
export interface Match {
  id: number;
  utcDate: string;
  status: string;
  venue?: {
    name: string;
    city: string;
  };
  competition: {
    id: number;
    name: string;
    emblem: string;
  };
  homeTeam: Team;
  awayTeam: Team;
  score: {
    fullTime: {
      home: number | null;
      away: number | null;
    };
    halfTime: {
      home: number | null;
      away: number | null;
    };
  };
  league: {
    id: number;
    name: string;
    country: string;
  };
}

export interface MatchResponse {
  area: {
    id: number;
    name: string;
    code: string;
    flag: string;
  };
  competition: {
    id: number;
    name: string;
    emblem: string;
    country: string;
  };
  id: number;
  utcDate: string;
  status: string;
  venue: {
    id: number;
    name: string;
    city: string;
  };
  homeTeam: Team;
  awayTeam: Team;
  score: {
    fullTime: {
      home: number | null;
      away: number | null;
    };
    halfTime: {
      home: number | null;
      away: number | null;
    };
    winner: string | null;
  };
}

// Standing Types
export interface Standing {
  rank: number;
  team: Team;
  played: number;
  won: number;
  draw: number;
  lost: number;
  points: number;
  goalsFor: number;
  goalsAgainst: number;
  goalDifference: number;
  all: {
    played: number;
    won: number;
    draw: number;
    lost: number;
    goals: {
      for: number;
      against: number;
    };
  };
  home: {
    played: number;
    won: number;
    draw: number;
    lost: number;
    goals: {
      for: number;
      against: number;
    };
  };
  away: {
    played: number;
    won: number;
    draw: number;
    lost: number;
    goals: {
      for: number;
      against: number;
    };
  };
}

export interface StandingResponse {
  league: {
    id: number;
    name: string;
    country: string;
    logo: string;
    flag: string;
  };
  standings: Standing[][];
}

export interface StandingsApiResponse {
  league: {
    id: number;
    name: string;
    country: string;
    logo: string;
    flag: string;
    season: number;
  };
  standings: Standing[][];
}

// API Response Types
export interface ApiResponse<T> {
  get: string;
  parameters: Record<string, string>;
  errors: string[];
  results: number;
  response: T[];
}

// Simple API Response (for single object responses)
export interface ApiResponseSingle<T> {
  get: string;
  parameters: Record<string, string>;
  errors: string[];
  results: number;
  response: T;
}

// Fixture Types (for detailed match data)
export interface Fixture {
  id: number;
  referee: string | null;
  timezone: string;
  date: string;
  timestamp: number;
  periods: {
    first: number | null;
    second: number | null;
  };
  venue: {
    id: number;
    name: string;
    city: string;
  };
  status: {
    long: string;
    short: string;
    elapsed: number | null;
  };
}

// Head to Head
export interface H2H {
  fixtures: MatchResponse[];
  statistics: {
    played: number;
    homeWins: number;
    awayWins: number;
    draws: number;
  };
}

// Top Scorer
export interface TopScorer {
  player: {
    id: number;
    name: string;
    photo: string;
  };
  statistics: [
    {
      team: Team;
      league: {
        id: number;
        name: string;
      };
      goals: number;
      assists: number | null;
      penalties: number | null;
    }
  ];
}
