CREATE TABLE IF NOT EXISTS "monsters" (
	"id" INTEGER NOT NULL,
	"name" TEXT,
	"hp" INTEGER,
	"defense" INTEGER,
	"attack" INTEGER,
	"id_dropable" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "monster_waves"("id"),
	FOREIGN KEY ("id_dropable") REFERENCES "dropable"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "characters" (
	"id" INTEGER NOT NULL,
	"name" TEXT,
	"hp" INTEGER,
	"defense" INTEGER,
	"attack" INTEGER,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "difficulty" (
	"id" INTEGER NOT NULL,
	"lap" INTEGER,
	"health_multiplier" REAL,
	"attack_multiplier" REAL,
	"defense_multiplier" REAL,
	"item_multiplier" REAL,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "items" (
	"id" INTEGER NOT NULL,
	"name" TEXT,
	"item_type" TEXT,
	"rarity" TEXT,
	"consumable" BOOLEAN,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "rarities" (
	"id" INTEGER NOT NULL,
	"name" TEXT,
	"drop_rate" REAL,
	"id_items" INTEGER,
	"id_dropable" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_dropable") REFERENCES "dropable"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY ("id_items") REFERENCES "items"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "saves" (
	"id" INTEGER NOT NULL,
	"id_waves" INTEGER,
	"player_name" TEXT,
	"score" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_waves") REFERENCES "waves"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "waves" (
	"id" INTEGER NOT NULL,
	"start_num" INTEGER,
	"end_num" INTEGER,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "scores" (
	"id" INTEGER NOT NULL,
	"player_name" TEXT,
	"score" INTEGER,
	"id_saves" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_saves") REFERENCES "saves"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "monster_waves" (
	"id" INTEGER NOT NULL,
	"id_monster" INTEGER,
	"id_vague" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "waves"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "dropable" (
	"id" INTEGER NOT NULL,
	"id_monsters" INTEGER,
	"id_object" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_monsters") REFERENCES "monsters"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "object" (
	"id" INTEGER NOT NULL,
	"id_items" INTEGER,
	"hp" INTEGER,
	"attack" INTEGER,
	"defense" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_items") REFERENCES "items"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "team" (
	"id" INTEGER NOT NULL,
	"id_characters" INTEGER,
	"id_saves" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_characters") REFERENCES "characters"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY ("id_saves") REFERENCES "saves"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "inventory" (
	"id" INTEGER NOT NULL,
	"id_items" INTEGER,
	"id_character" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_character") REFERENCES "characters"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY ("id_items") REFERENCES "items"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

INSERT INTO "characters" ("id", "name", "hp", "defense", "attack") VALUES
	(1, 'Chevalier', 120, 15, 18),
	(2, 'Mage', 80, 8, 25),
	(3, 'Archer', 95, 10, 22),
	(4, 'Voleur', 90, 9, 24),
	(5, 'Paladin', 110, 18, 16),
	(6, 'Barbare', 140, 12, 20),
	(7, 'Clerc', 100, 12, 19),
	(8, 'Chasseur', 105, 11, 23);
    
INSERT INTO "difficulty" ("id", "lap", "health_multiplier", "attack_multiplier", "defense_multiplier", "item_multiplier") VALUES
	(1, 1, 1.0, 1.0, 1.0, 1.0),
	(2, 3, 1.25, 1.2, 1.15, 1.1),
	(3, 6, 1.5, 1.4, 1.3, 1.25);

INSERT INTO "items" ("id", "name", "item_type", "rarity", "consumable") VALUES
	(1, 'Potion de soin', 'consommable', 'commun', 1),
	(2, 'Epée courte', 'arme', 'commun', 0),
	(3, 'Armure de cuir', 'armure', 'peu commun', 0),
	(4, 'Cristal ancien', 'artefact', 'rare', 0);

INSERT INTO "object" ("id", "id_items", "hp", "attack", "defense") VALUES
	(1, 1, 40, 0, 0),
	(2, 2, 0, 12, 0),
	(3, 3, 20, 0, 8),
	(4, 4, 10, 15, 5);

INSERT INTO "waves" ("id", "start_num", "end_num") VALUES
	(1, 1, 3),
	(2, 4, 6),
	(3, 7, 10);

INSERT INTO "monster_waves" ("id", "id_monster", "id_vague") VALUES
	(1, 1, 1),
	(2, 2, 1),
	(3, 3, 2),
	(4, 4, 3);

INSERT INTO "monsters" ("id", "name", "hp", "defense", "attack") VALUES
	(1, 'Gobelin', 45, 5, 8),
	(2, 'Loup sauvage', 60, 7, 11),
	(3, 'Squelette', 75, 10, 13),
	(4, 'Golem', 150, 20, 18);

INSERT INTO "dropable" ("id", "id_monsters", "id_object") VALUES
	(1, 1, 1),
	(2, 2, 2),
	(3, 3, 3),
	(4, 4, 4);

INSERT INTO "rarities" ("id", "name", "drop_rate", "id_items", "id_dropable") VALUES
	(1, 'Commun', 0.60, 1, 1),
	(2, 'Commun', 0.50, 2, 2),
	(3, 'Peu commun', 0.25, 3, 3),
	(4, 'Rare', 0.10, 4, 4);

INSERT INTO "saves" ("id", "id_waves", "player_name", "score") VALUES
	(1, 1, 'Ari', 1250),
	(2, 2, 'Nox', 3400);

INSERT INTO "scores" ("id", "player_name", "score", "id_saves") VALUES
	(1, 'Ari', 1250, 1),
	(2, 'Nox', 3400, 2);

INSERT INTO "team" ("id", "id_characters", "id_saves") VALUES
	(1, 1, 1),
	(2, 2, 1),
	(3, 1, 2),
	(4, 3, 2);

INSERT INTO "inventory" ("id", "id_items", "id_character") VALUES
	(1, 1, 1),
	(2, 2, 1),
	(3, 1, 2),
	(4, 3, 3);
