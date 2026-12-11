CREATE TABLE patients (
    patient_id              BIGINT IDENTITY(1,1) PRIMARY KEY,
    amka                    VARCHAR(11) UNIQUE,
    id_document_number      NVARCHAR(50),
    first_name              NVARCHAR(100) NOT NULL,
    last_name               NVARCHAR(100) NOT NULL,
    father_name             NVARCHAR(100),
    date_of_birth           DATE NOT NULL,
    gender                  NVARCHAR(20) NOT NULL,
    phone                   VARCHAR(25),
    email                   VARCHAR(150),
    address                 NVARCHAR(200),
    city                    NVARCHAR(100),
    postal_code             VARCHAR(10),
    insurance_status        NVARCHAR(80),
    blood_type              VARCHAR(5),
    emergency_contact_name  NVARCHAR(150),
    emergency_contact_phone VARCHAR(25),
    created_at              DATETIMEOFFSET NOT NULL DEFAULT SYSDATETIMEOFFSET()
);

CREATE TABLE diagnosis_codes (
    icd_code        VARCHAR(20) PRIMARY KEY,
    description     NVARCHAR(300) NOT NULL,
    category        NVARCHAR(100)
);

CREATE TABLE departments (
    department_id   INT IDENTITY(1,1) PRIMARY KEY,
    dept_code       VARCHAR(20) NOT NULL UNIQUE,
    dept_name       NVARCHAR(100) NOT NULL,
    floor_location  NVARCHAR(100),
    is_active       BIT NOT NULL DEFAULT 1
);

CREATE TABLE tep_visits (
    visit_id            BIGINT IDENTITY(1,1) PRIMARY KEY,
    patient_id          BIGINT NOT NULL FOREIGN KEY REFERENCES patients(patient_id),
    department_id       INT NOT NULL FOREIGN KEY REFERENCES departments(department_id),
    -- Timeline info --
    arrived_at          DATETIMEOFFSET NOT NULL,
    triaged_at          DATETIMEOFFSET,
    discharged_at       DATETIMEOFFSET,
    triage_level        TINYINT CHECK (triage_level BETWEEN 1 AND 5),
    -- Outcome Categories List --
    outcome_category    VARCHAR(30) NOT NULL CHECK (
        outcome_category IN (
            'DISCHARGED_HOME',      -- Patient treated and released to return home
            'OUTPATIENT_FOLLOWUP',  -- Patient discharged with scheduled follow-up at outpatient clinics
            'INPATIENT',            -- Patient admitted to a hospital ward for inpatient care
            'UNDER_OBSERVATION',    -- Patient placed in short-stay/observation unit for monitoring
            'TRANSFER',             -- Patient transferred to another specialized healthcare facility
            'DECEASED',             -- Patient died during the ED visit
            'AMA'                   -- Left Against Medical Advice
        )
    )
);

CREATE TABLE visit_diagnoses (
    visit_id        BIGINT NOT NULL FOREIGN KEY REFERENCES tep_visits(visit_id) ON DELETE CASCADE,
    icd_code        VARCHAR(20) NOT NULL FOREIGN KEY REFERENCES diagnosis_codes(icd_code),
    diag_stage      VARCHAR(10) NOT NULL CHECK (diag_stage IN ('INITIAL', 'FINAL')),
    is_primary      BIT NOT NULL DEFAULT 0,
    recorded_at     DATETIMEOFFSET NOT NULL DEFAULT SYSDATETIMEOFFSET(),
    PRIMARY KEY (visit_id, icd_code, diag_stage)
);

CREATE TABLE visit_documents (
    document_id     BIGINT IDENTITY(1,1) PRIMARY KEY,
    visit_id        BIGINT NOT NULL FOREIGN KEY REFERENCES tep_visits(visit_id) ON DELETE CASCADE,
    document_type   VARCHAR(25) NOT NULL CHECK (
        document_type IN (
            'INCIDENT_REPORT',
            'OUTCOME_SUMMARY',
            'DISCHARGE_INSTRUCTIONS'
        )
    ),
    doc_standard    VARCHAR(30) NOT NULL DEFAULT 'HL7-CDA',
    document_xml    XML NOT NULL,
    created_at      DATETIMEOFFSET NOT NULL DEFAULT SYSDATETIMEOFFSET(),
    CONSTRAINT uq_visit_doc_type UNIQUE (visit_id, document_type)
);
