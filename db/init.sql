CREATE TABLE users (
  id         SERIAL PRIMARY KEY,
  name       TEXT NOT NULL,
  bio        TEXT NOT NULL DEFAULT ''
);

CREATE TABLE posts (
  id         SERIAL PRIMARY KEY,
  user_id    INT NOT NULL REFERENCES users(id),
  body       TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE follows (
  follower_id INT NOT NULL REFERENCES users(id),
  followee_id INT NOT NULL REFERENCES users(id),
  PRIMARY KEY (follower_id, followee_id)
);

CREATE TABLE notifications (
  id         SERIAL PRIMARY KEY,
  user_id    INT NOT NULL REFERENCES users(id),
  post_id    INT NOT NULL REFERENCES posts(id),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Seed: 1,000 users, 50,000 posts, ~20,000 follows
INSERT INTO users (name) SELECT 'user' || g FROM generate_series(1, 1000) g;
INSERT INTO posts (user_id, body)
  SELECT (random() * 999 + 1)::int, 'post ' || g FROM generate_series(1, 50000) g;
INSERT INTO follows (follower_id, followee_id)
  SELECT DISTINCT (random() * 999 + 1)::int, (random() * 999 + 1)::int
  FROM generate_series(1, 20000)
  ON CONFLICT DO NOTHING;