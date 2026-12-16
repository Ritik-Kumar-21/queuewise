BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "appointment" (
    "id" bigserial PRIMARY KEY,
    "bookingCode" text NOT NULL,
    "departmentId" bigint NOT NULL,
    "studentAuthUserId" uuid NOT NULL,
    "studentName" text NOT NULL,
    "studentCampusId" text NOT NULL,
    "slotStart" timestamp without time zone NOT NULL,
    "slotEnd" timestamp without time zone NOT NULL,
    "purpose" text NOT NULL,
    "status" text NOT NULL DEFAULT 'scheduled'::text,
    "ticketId" bigint,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "appointment_dept_slot_idx" ON "appointment" USING btree ("departmentId", "slotStart");
CREATE INDEX "appointment_student_status_idx" ON "appointment" USING btree ("studentAuthUserId", "status");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "appointment"
    ADD CONSTRAINT "appointment_fk_0"
    FOREIGN KEY("departmentId")
    REFERENCES "department"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR queuewise
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('queuewise', '20261216105303342', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216105303342', "timestamp" = now();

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
