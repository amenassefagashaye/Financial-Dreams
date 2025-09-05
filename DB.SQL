CREATE TABLE players (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  phone TEXT,
  balance NUMERIC DEFAULT 0,
  created_at TIMESTAMP
);

CREATE TABLE games (
  id SERIAL PRIMARY KEY,
  started_at TIMESTAMP,
  stopped_at TIMESTAMP,
  status TEXT
);

CREATE TABLE claims (
  id SERIAL PRIMARY KEY,
  player_id TEXT REFERENCES players(id),
  details TEXT,
  created_at TIMESTAMP,
  status TEXT DEFAULT 'pending'
);

CREATE TABLE transactions (
  id SERIAL PRIMARY KEY,
  player_id TEXT REFERENCES players(id),
  type TEXT, -- 'withdraw'|'win'|...
  amount NUMERIC,
  status TEXT,
  created_at TIMESTAMP
);

CREATE TABLE reports (
  id SERIAL PRIMARY KEY,
  player_id TEXT REFERENCES players(id),
  message TEXT,
  created_at TIMESTAMP
);
