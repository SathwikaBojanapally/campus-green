BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "action_doc" (
    "id" bigserial PRIMARY KEY,
    "userId" text NOT NULL,
    "userName" text NOT NULL,
    "actionType" text NOT NULL,
    "co2Saved" double precision NOT NULL,
    "points" bigint NOT NULL,
    "proofPhotoUrl" text NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "bin" text NOT NULL,
    "detail" text NOT NULL,
    "flaggedAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "campus_stats" (
    "id" bigserial PRIMARY KEY,
    "totalCo2" double precision NOT NULL,
    "totalActions" bigint NOT NULL,
    "carpoolCo2" double precision NOT NULL,
    "wetWastePotentialCo2" double precision NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "photo_claim" (
    "id" bigserial PRIMARY KEY,
    "photoHash" text NOT NULL,
    "userId" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "photo_claim_hash_idx" ON "photo_claim" USING btree ("photoHash");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "redemption_doc" (
    "id" bigserial PRIMARY KEY,
    "userId" text NOT NULL,
    "userName" text NOT NULL,
    "perkId" text NOT NULL,
    "perkName" text NOT NULL,
    "pointsCost" bigint NOT NULL,
    "code" text NOT NULL,
    "status" text NOT NULL,
    "hidden" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "redemption_code_idx" ON "redemption_doc" USING btree ("code");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ride_doc" (
    "id" bigserial PRIMARY KEY,
    "driverId" text NOT NULL,
    "driverName" text NOT NULL,
    "fromId" text NOT NULL,
    "toId" text NOT NULL,
    "departAt" timestamp without time zone NOT NULL,
    "seatsTotal" bigint NOT NULL,
    "seatsLeft" bigint NOT NULL,
    "ridersJson" text NOT NULL,
    "status" text NOT NULL,
    "confirmationsJson" text NOT NULL,
    "awardedJson" text NOT NULL,
    "distanceKm" double precision NOT NULL,
    "co2PerRider" double precision NOT NULL,
    "meetingPlace" text NOT NULL,
    "vehicleNumber" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_doc" (
    "id" bigserial PRIMARY KEY,
    "email" text NOT NULL,
    "name" text NOT NULL,
    "photoUrl" text NOT NULL,
    "department" text NOT NULL,
    "year" text NOT NULL,
    "lifetimePoints" bigint NOT NULL,
    "lifetimeCo2" double precision NOT NULL,
    "pointsSpent" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "onboarded" boolean NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "user_email_idx" ON "user_doc" USING btree ("email");


--
-- MIGRATION VERSION FOR green_campus
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('green_campus', '20261219123036445', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219123036445', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
