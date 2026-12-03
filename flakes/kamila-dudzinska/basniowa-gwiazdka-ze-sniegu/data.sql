-- Kod Śniegu: input tables for this flake (SQLite).
CREATE TABLE crystal (id INTEGER PRIMARY KEY, part TEXT, type TEXT, position REAL, length REAL, angle REAL, thickness REAL, size REAL);
INSERT INTO crystal VALUES (1, 'crystal_01', 'needle', 13, 11, 57, 1, 0),
(2, 'crystal_02', 'branch', 19, 23, 41, 2, 0),
(3, 'crystal_03', 'plate', 25, 6, 51, 1.5, 4),
(4, 'crystal_04', 'branch', 30, 43, 40, 2.5, 0),
(5, 'crystal_05', 'needle', 39, 13, 25, 1, 0),
(6, 'crystal_06', 'star', 44, 39, 57, 2, 3),
(7, 'crystal_07', 'branch', 49, 42, 37, 2.5, 0),
(8, 'crystal_08', 'plate', 57, 8, 43, 1.5, 5),
(9, 'crystal_09', 'needle', 63, 18, 24, 1, 0),
(10, 'crystal_10', 'branch', 67, 35, 45, 2, 2),
(11, 'crystal_11', 'star', 74, 19, 62, 1.5, 4),
(12, 'crystal_12', 'needle', 78, 13, 32, 1, 0),
(13, 'crystal_13', 'branch', 84, 16, 44, 1.5, 2),
(14, 'crystal_14', 'plate', 91, 5, 51, 1, 3);
CREATE TABLE branches (branch_id INTEGER PRIMARY KEY, position REAL, length REAL, angle REAL);
INSERT INTO branches VALUES (1, 14, 21, 60),
(2, 25, 31, 44),
(3, 34, 23, 55),
(4, 47, 35, 37),
(5, 56, 31, 43),
(6, 67, 23, 57),
(7, 74, 18, 37),
(8, 87, 11, 50);
CREATE TABLE crystals (branch_id INTEGER, size REAL, thickness REAL);
INSERT INTO crystals VALUES (1, 3, 1.5),
(2, 5, 2),
(4, 6, 2.5),
(5, 4, 2),
(7, 5, 1.5),
(8, 2, 1);
