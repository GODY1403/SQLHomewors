-- Создание таблицы жанров
CREATE TABLE IF NOT EXISTS genres (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- Создание таблицы исполнителей
CREATE TABLE IF NOT EXISTS artists (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- Создание связующей таблицы "исполнители-жанры"
CREATE TABLE IF NOT EXISTS artist_genres (
    artist_id INTEGER REFERENCES artists(id) ON DELETE CASCADE,
    genre_id INTEGER REFERENCES genres(id) ON DELETE CASCADE,
    PRIMARY KEY (artist_id, genre_id)
);

-- Создание таблицы альбомов
CREATE TABLE IF NOT EXISTS albums (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    release_year INTEGER CHECK (release_year >= 1900)
);

-- Создание связующей таблицы "исполнители-альбомы"
CREATE TABLE IF NOT EXISTS artist_albums (
    artist_id INTEGER REFERENCES artists(id) ON DELETE CASCADE,
    album_id INTEGER REFERENCES albums(id) ON DELETE CASCADE,
    PRIMARY KEY (artist_id, album_id)
);

-- Создание таблицы треков
CREATE TABLE IF NOT EXISTS tracks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    duration INTEGER CHECK (duration > 0),
    album_id INTEGER REFERENCES albums(id) ON DELETE CASCADE
);

-- Создание таблицы сборников
CREATE TABLE IF NOT EXISTS compilations (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    release_year INTEGER CHECK (release_year >= 1900)
);

-- Создание связующей таблицы "треки-сборники"
CREATE TABLE IF NOT EXISTS track_compilations (
    track_id INTEGER REFERENCES tracks(id) ON DELETE CASCADE,
    compilation_id INTEGER REFERENCES compilations(id) ON DELETE CASCADE,
    PRIMARY KEY (track_id, compilation_id)
);

-- Создание индексов для ускорения запросов
CREATE INDEX IF NOT EXISTS idx_tracks_album_id ON tracks(album_id);
CREATE INDEX IF NOT EXISTS idx_track_compilations_track_id ON track_compilations(track_id);
CREATE INDEX IF NOT EXISTS idx_track_compilations_compilation_id ON track_compilations(compilation_id);
CREATE INDEX IF NOT EXISTS idx_artist_genres_artist_id ON artist_genres(artist_id);
CREATE INDEX IF NOT EXISTS idx_artist_genres_genre_id ON artist_genres(genre_id);
CREATE INDEX IF NOT EXISTS idx_artist_albums_artist_id ON artist_albums(artist_id);
CREATE INDEX IF NOT EXISTS idx_artist_albums_album_id ON artist_albums(album_id);