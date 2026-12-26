BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "caption" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "seq" bigint NOT NULL,
    "at" timestamp without time zone NOT NULL,
    "source" text NOT NULL,
    "sourceLang" text NOT NULL,
    "translations" json NOT NULL,
    "lost" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "caption_room_seq_idx" ON "caption" USING btree ("roomId", "seq");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "class_room" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "title" text NOT NULL,
    "teacherKey" text NOT NULL,
    "languages" json NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "endedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "class_room_code_idx" ON "class_room" USING btree ("code");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "lost_tap" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "seq" bigint NOT NULL,
    "studentId" text NOT NULL,
    "at" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "lost_tap_room_idx" ON "lost_tap" USING btree ("roomId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "recap" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "lang" text NOT NULL,
    "points" json NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "recap_room_lang_idx" ON "recap" USING btree ("roomId", "lang");


--
-- MIGRATION VERSION FOR samjho
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('samjho', '20261226190010161', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261226190010161', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
