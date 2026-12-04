-- Kod Śniegu: input tables for this flake (SQLite).
CREATE TABLE crystal (id INTEGER PRIMARY KEY, part TEXT, type TEXT, position REAL, length REAL, angle REAL, thickness REAL, size REAL);
INSERT INTO crystal VALUES (1, 'crystal_01', 'needle', 11, 11, 65, 1, 0),
(2, 'crystal_02', 'branch', 17, 22, 42, 2, 0),
(3, 'crystal_03', 'plate', 24, 7, 50, 1.5, 4),
(4, 'crystal_04', 'branch', 32, 39, 39, 2.5, 0),
(5, 'crystal_05', 'needle', 38, 15, 30, 1, 0),
(6, 'crystal_06', 'star', 43, 39, 50, 2, 3),
(7, 'crystal_07', 'branch', 50, 42, 41, 2.5, 0),
(8, 'crystal_08', 'plate', 55, 7, 41, 1.5, 5),
(9, 'crystal_09', 'needle', 63, 17, 28, 1, 0),
(10, 'crystal_10', 'branch', 69, 41, 40, 2, 2),
(11, 'crystal_11', 'star', 75, 24, 60, 1.5, 4),
(12, 'crystal_12', 'needle', 78, 12, 34, 1, 0),
(13, 'crystal_13', 'branch', 87, 17, 50, 1.5, 2),
(14, 'crystal_14', 'plate', 92, 5, 51, 1, 3);
CREATE TABLE branches (branch_id INTEGER PRIMARY KEY, position REAL, length REAL, angle REAL);
INSERT INTO branches VALUES (1, 15, 18, 57),
(2, 25, 30, 40),
(3, 36, 28, 52),
(4, 46, 34, 37),
(5, 55, 30, 46),
(6, 65, 24, 54),
(7, 76, 18, 30),
(8, 84, 11, 47);
CREATE TABLE crystals (branch_id INTEGER, size REAL, thickness REAL);
INSERT INTO crystals VALUES (1, 3, 1.5),
(2, 5, 2),
(4, 6, 2.5),
(5, 4, 2),
(7, 5, 1.5),
(8, 2, 1);
