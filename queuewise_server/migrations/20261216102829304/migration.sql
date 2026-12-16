BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "campus_user" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "fullName" text NOT NULL,
    "campusId" text NOT NULL,
    "role" text NOT NULL DEFAULT 'student'::text,
    "assignedDepartmentId" bigint,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "campus_user_auth_user_idx" ON "campus_user" USING btree ("authUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "department" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "code" text NOT NULL,
    "description" text NOT NULL,
    "location" text NOT NULL,
    "iconName" text NOT NULL DEFAULT 'business'::text,
    "avgServiceMinutes" bigint NOT NULL DEFAULT 5,
    "isActive" boolean NOT NULL DEFAULT true,
    "isPaused" boolean NOT NULL DEFAULT false,
    "nextTokenNumber" bigint NOT NULL DEFAULT 1,
    "currentServingTicketId" bigint,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "department_code_idx" ON "department" USING btree ("code");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "queue_feedback" (
    "id" bigserial PRIMARY KEY,
    "ticketId" bigint NOT NULL,
    "departmentId" bigint NOT NULL,
    "studentAuthUserId" uuid NOT NULL,
    "rating" bigint NOT NULL,
    "comment" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "queue_feedback_ticket_idx" ON "queue_feedback" USING btree ("ticketId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "queue_settings" (
    "id" bigserial PRIMARY KEY,
    "departmentId" bigint NOT NULL,
    "maxQueueSize" bigint NOT NULL DEFAULT 100,
    "allowNewTokens" boolean NOT NULL DEFAULT true,
    "qrVerificationRequired" boolean NOT NULL DEFAULT false,
    "announcementBanner" text,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "queue_settings_department_idx" ON "queue_settings" USING btree ("departmentId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "queue_ticket" (
    "id" bigserial PRIMARY KEY,
    "ticketNumber" text NOT NULL,
    "sequenceNumber" bigint NOT NULL,
    "departmentId" bigint NOT NULL,
    "studentAuthUserId" uuid NOT NULL,
    "studentName" text NOT NULL,
    "studentCampusId" text NOT NULL,
    "notes" text,
    "status" text NOT NULL DEFAULT 'waiting'::text,
    "qrCodeData" text NOT NULL,
    "estimatedWaitMinutes" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "calledAt" timestamp without time zone,
    "servingStartedAt" timestamp without time zone,
    "completedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "queue_ticket_dept_status_idx" ON "queue_ticket" USING btree ("departmentId", "status");
CREATE INDEX "queue_ticket_student_status_idx" ON "queue_ticket" USING btree ("studentAuthUserId", "status");
CREATE UNIQUE INDEX "queue_ticket_qr_idx" ON "queue_ticket" USING btree ("qrCodeData");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "staff_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "departmentId" bigint NOT NULL,
    "canManageQueue" boolean NOT NULL DEFAULT true,
    "canVerifyQr" boolean NOT NULL DEFAULT true,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "staff_profile_user_dept_idx" ON "staff_profile" USING btree ("authUserId", "departmentId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "campus_user"
    ADD CONSTRAINT "campus_user_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "queue_feedback"
    ADD CONSTRAINT "queue_feedback_fk_0"
    FOREIGN KEY("ticketId")
    REFERENCES "queue_ticket"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "queue_feedback"
    ADD CONSTRAINT "queue_feedback_fk_1"
    FOREIGN KEY("departmentId")
    REFERENCES "department"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "queue_settings"
    ADD CONSTRAINT "queue_settings_fk_0"
    FOREIGN KEY("departmentId")
    REFERENCES "department"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "queue_ticket"
    ADD CONSTRAINT "queue_ticket_fk_0"
    FOREIGN KEY("departmentId")
    REFERENCES "department"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "staff_profile"
    ADD CONSTRAINT "staff_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "staff_profile"
    ADD CONSTRAINT "staff_profile_fk_1"
    FOREIGN KEY("departmentId")
    REFERENCES "department"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR queuewise
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('queuewise', '20261216102829304', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216102829304', "timestamp" = now();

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
