-- Заполнение таблицы жанров
INSERT INTO genres (name) VALUES
('Rock'),
('Pop'),
('Hip Hop'),
('Jazz'),
('Electronic');

-- Заполнение таблицы исполнителей
INSERT INTO artists (name) VALUES
('The Beatles'),
('Madonna'),
('Eminem'),
('Miles Davis'),
('Daft Punk'),
('Queen');

-- Заполнение таблицы связей исполнителей и жанров
INSERT INTO artist_genres (artist_id, genre_id) VALUES
(1, 1), -- The Beatles - Rock
(2, 2), -- Madonna - Pop
(3, 3), -- Eminem - Hip Hop
(4, 4), -- Miles Davis - Jazz
(5, 5), -- Daft Punk - Electronic
(6, 1), -- Queen - Rock
(2, 1), -- Madonna также может быть в Rock
(5, 2); -- Daft Punk также может быть в Pop

-- Заполнение таблицы альбомов
INSERT INTO albums (title, release_year) VALUES
('Abbey Road', 1969),
('Like a Virgin', 1984),
('The Marshall Mathers LP', 2000),
('Kind of Blue', 1959),
('Random Access Memories', 2013),
('A Night at the Opera', 1975),
('Future Nostalgia', 2020);

-- Заполнение таблицы связей исполнителей и альбомов
INSERT INTO artist_albums (artist_id, album_id) VALUES
(1, 1), -- The Beatles - Abbey Road
(2, 2), -- Madonna - Like a Virgin
(3, 3), -- Eminem - The Marshall Mathers LP
(4, 4), -- Miles Davis - Kind of Blue
(5, 5), -- Daft Punk - Random Access Memories
(6, 6), -- Queen - A Night at the Opera
(2, 7); -- Madonna - Future Nostalgia

-- Заполнение таблицы треков
INSERT INTO tracks (title, duration, album_id) VALUES
('Come Together', 259, 1),
('Something', 182, 1),
('Like a Virgin', 211, 2),
('Material Girl', 240, 2),
('The Real Slim Shady', 284, 3),
('Stan', 404, 3),
('So What', 328, 4),
('Blue in Green', 338, 4),
('Get Lucky', 248, 5),
('Instant Crush', 337, 5),
('Bohemian Rhapsody', 355, 6),
('Love of My Life', 223, 6),
('Dont Start Now', 183, 7),
('Physical', 193, 7),
('My My My!', 203, 7);

-- Заполнение таблицы сборников
INSERT INTO compilations (title, release_year) VALUES
('Greatest Hits 80s', 2018),
('Hip Hop Classics', 2019),
('Jazz Masters', 2020),
('Rock Legends', 2021),
('Pop Party', 2017);

-- Заполнение таблицы связей треков и сборников
INSERT INTO track_compilations (track_id, compilation_id) VALUES
(1, 1), (2, 1), (3, 1), (4, 1),
(5, 2), (6, 2),
(7, 3), (8, 3),
(9, 4), (10, 4), (11, 4), (12, 4),
(13, 5), (14, 5), (15, 5);