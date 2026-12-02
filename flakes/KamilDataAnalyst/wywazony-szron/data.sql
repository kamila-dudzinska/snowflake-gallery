-- Kod Śniegu: input tables for this flake (SQLite).
CREATE TABLE crystal (id INTEGER PRIMARY KEY, part TEXT, type TEXT, position REAL, length REAL, angle REAL, thickness REAL, size REAL);
INSERT INTO crystal VALUES (1, 'crystal_01', 'needle', 14, 11, 65, 1, 0),
(2, 'crystal_02', 'branch', 19, 21, 47, 2, 0),
(3, 'crystal_03', 'plate', 26, 6, 48, 1.5, 4),
(4, 'crystal_04', 'branch', 29, 35, 39, 2.5, 0),
(5, 'crystal_05', 'needle', 36, 12, 34, 1, 0),
(6, 'crystal_06', 'star', 42, 39, 57, 2, 3),
(7, 'crystal_07', 'branch', 49, 40, 41, 2.5, 0),
(8, 'crystal_08', 'plate', 57, 9, 46, 1.5, 5),
(9, 'crystal_09', 'needle', 61, 18, 26, 1, 0),
(10, 'crystal_10', 'branch', 66, 34, 43, 2, 2),
(11, 'crystal_11', 'star', 74, 20, 58, 1.5, 4),
(12, 'crystal_12', 'needle', 80, 13, 30, 1, 0),
(13, 'crystal_13', 'branch', 84, 16, 49, 1.5, 2),
(14, 'crystal_14', 'plate', 92, 6, 51, 1, 3);
CREATE TABLE branches (branch_id INTEGER PRIMARY KEY, position REAL, length REAL, angle REAL);
INSERT INTO branches VALUES (1, 14, 20, 61),
(2, 23, 33, 50),
(3, 33, 26, 53),
(4, 44, 42, 42),
(5, 56, 31, 42),
(6, 63, 21, 56),
(7, 75, 17, 36),
(8, 84, 11, 45);
CREATE TABLE crystals (branch_id INTEGER, size REAL, thickness REAL);
INSERT INTO crystals VALUES (1, 3, 1.5),
(2, 5, 2),
(4, 6, 2.5),
(5, 4, 2),
(7, 5, 1.5),
(8, 2, 1);
