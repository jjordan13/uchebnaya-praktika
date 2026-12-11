-- ============================================
-- 1. Таблица PROJECT
-- ============================================
CREATE TABLE project (
    id_project      SERIAL PRIMARY KEY,
    title           VARCHAR(255) NOT NULL,
    developer       VARCHAR(255) NOT NULL,
    start_date      DATE NOT NULL,
    deadline        DATE NOT NULL,
    budget          NUMERIC(12, 2) NOT NULL CHECK (budget >= 0),
    CONSTRAINT chk_project_dates CHECK (deadline >= start_date)
);

-- ============================================
-- 2. Таблица CHARACTER
-- ============================================
CREATE TABLE character (
    id_character    SERIAL PRIMARY KEY,
    name            VARCHAR(150) NOT NULL,
    description     TEXT,
    gender          VARCHAR(20) CHECK (gender IN ('мужской', 'женский', 'нейтральный')),
    age_group       VARCHAR(30) CHECK (age_group IN ('ребёнок', 'подросток', 'взрослый', 'пожилой')),
    id_project      INTEGER NOT NULL,
    CONSTRAINT fk_character_project
        FOREIGN KEY (id_project) REFERENCES project (id_project)
        ON DELETE CASCADE
);

CREATE INDEX idx_character_project ON character (id_project);

-- ============================================
-- 3. Таблица TAG
-- ============================================
CREATE TABLE tag (
    id_tag          SERIAL PRIMARY KEY,
    tag_name        VARCHAR(100) NOT NULL UNIQUE,
    tag_category    VARCHAR(50) NOT NULL 
        CHECK (tag_category IN ('пол', 'тембр', 'возраст', 'стиль', 'жанр'))
);

-- ============================================
-- 4. Таблица EMPLOYEE
-- ============================================
CREATE TABLE employee (
    id_employee     SERIAL PRIMARY KEY,
    full_name       VARCHAR(150) NOT NULL,
    role            VARCHAR(100) NOT NULL 
        CHECK (role IN ('LPM', 'Режиссёр дубляжа', 'Звукоинженер', 'Переводчик-адаптер', 'QA-специалист')),
    email           VARCHAR(255) NOT NULL UNIQUE
);

-- ============================================
-- 5. Таблица STATUS
-- ============================================
CREATE TABLE status (
    id_status       SERIAL PRIMARY KEY,
    status_name     VARCHAR(50) NOT NULL UNIQUE,
    description     TEXT,
    sequence_order  INTEGER NOT NULL UNIQUE CHECK (sequence_order > 0)
);

INSERT INTO status (status_name, description, sequence_order) VALUES
    ('Ожидает', 'Ассет ожидает записи', 1),
    ('Записано', 'Голос записан, ожидает обработки', 2),
    ('Брак', 'Запись отклонена, требуется переозвучка', 3),
    ('Сведено', 'Ассет обработан и сведён', 4),
    ('QA пройдено', 'Ассет прошёл контроль качества', 5),
    ('Готово', 'Ассет передан заказчику', 6);

-- ============================================
-- 6. Таблица ACTOR
-- ============================================
CREATE TABLE actor (
    id_actor        SERIAL PRIMARY KEY,
    full_name       VARCHAR(150) NOT NULL,
    contact_info    VARCHAR(255),
    demo_reel_url   VARCHAR(500),
    hourly_rate     NUMERIC(10, 2) NOT NULL CHECK (hourly_rate >= 0),
    is_available    BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE INDEX idx_actor_available ON actor (is_available) WHERE is_available = TRUE;

-- ============================================
-- 7. Таблица RECORDING_SESSION (ПЕРЕД audio_asset!)
-- ============================================
CREATE TABLE recording_session (
    id_session      SERIAL PRIMARY KEY,
    session_date    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    duration_hours  NUMERIC(4, 2) NOT NULL CHECK (duration_hours > 0),
    studio_room     VARCHAR(50),
    id_project      INTEGER NOT NULL,
    id_director     INTEGER NOT NULL,
    id_engineer     INTEGER NOT NULL,
    id_actor        INTEGER NOT NULL,
    CONSTRAINT fk_session_project
        FOREIGN KEY (id_project) REFERENCES project (id_project)
        ON DELETE CASCADE,
    CONSTRAINT fk_session_director
        FOREIGN KEY (id_director) REFERENCES employee (id_employee)
        ON DELETE RESTRICT,
    CONSTRAINT fk_session_engineer
        FOREIGN KEY (id_engineer) REFERENCES employee (id_employee)
        ON DELETE RESTRICT,
    CONSTRAINT fk_session_actor
        FOREIGN KEY (id_actor) REFERENCES actor (id_actor)
        ON DELETE RESTRICT
);

CREATE INDEX idx_session_actor ON recording_session (id_actor);
CREATE INDEX idx_session_project ON recording_session (id_project);
CREATE INDEX idx_session_date ON recording_session (session_date);

-- ============================================
-- 8. Таблица AUDIO_ASSET (ПОСЛЕ recording_session)
-- ============================================
CREATE TABLE audio_asset (
    id_asset        SERIAL PRIMARY KEY,
    asset_type      VARCHAR(30) NOT NULL 
        CHECK (asset_type IN ('диалог', 'барк', 'катсцена', 'UI')),
    original_text   TEXT NOT NULL,
    adapted_text    TEXT,
    duration_target NUMERIC(6, 2) NOT NULL CHECK (duration_target > 0),
    file_path       VARCHAR(500),
    loudness_lufs   NUMERIC(5, 2) CHECK (loudness_lufs BETWEEN -40 AND 0),
    id_project      INTEGER NOT NULL,
    id_character    INTEGER NOT NULL,
    id_session      INTEGER,
    id_status       INTEGER NOT NULL,
    CONSTRAINT fk_asset_project
        FOREIGN KEY (id_project) REFERENCES project (id_project)
        ON DELETE CASCADE,
    CONSTRAINT fk_asset_character
        FOREIGN KEY (id_character) REFERENCES character (id_character)
        ON DELETE RESTRICT,
    CONSTRAINT fk_asset_session
        FOREIGN KEY (id_session) REFERENCES recording_session (id_session)
        ON DELETE SET NULL,
    CONSTRAINT fk_asset_status
        FOREIGN KEY (id_status) REFERENCES status (id_status)
        ON DELETE RESTRICT
);

CREATE INDEX idx_asset_project ON audio_asset (id_project);
CREATE INDEX idx_asset_character ON audio_asset (id_character);
CREATE INDEX idx_asset_session ON audio_asset (id_session);
CREATE INDEX idx_asset_status ON audio_asset (id_status);

-- ============================================
-- 9. Ассоциативные таблицы
-- ============================================
-- КАСТИНГ
CREATE TABLE casting (
    id_actor        INTEGER NOT NULL,
    id_character    INTEGER NOT NULL,
    is_approved     BOOLEAN NOT NULL DEFAULT FALSE,
    audition_date   DATE,
    CONSTRAINT pk_casting PRIMARY KEY (id_actor, id_character),
    CONSTRAINT fk_casting_actor
        FOREIGN KEY (id_actor) REFERENCES actor (id_actor) ON DELETE CASCADE,
    CONSTRAINT fk_casting_character
        FOREIGN KEY (id_character) REFERENCES character (id_character) ON DELETE CASCADE
);

-- АКТЁР-ТЕГ
CREATE TABLE actor_tag (
    id_actor        INTEGER NOT NULL,
    id_tag          INTEGER NOT NULL,
    CONSTRAINT pk_actor_tag PRIMARY KEY (id_actor, id_tag),
    CONSTRAINT fk_actor_tag_actor
        FOREIGN KEY (id_actor) REFERENCES actor (id_actor) ON DELETE CASCADE,
    CONSTRAINT fk_actor_tag_tag
        FOREIGN KEY (id_tag) REFERENCES tag (id_tag) ON DELETE CASCADE
);

-- УЧАСТНИК ПРОЕКТА
CREATE TABLE project_member (
    id_employee     INTEGER NOT NULL,
    id_project      INTEGER NOT NULL,
    role_in_project VARCHAR(100) NOT NULL,
    assigned_date   DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT pk_project_member PRIMARY KEY (id_employee, id_project),
    CONSTRAINT fk_pm_employee
        FOREIGN KEY (id_employee) REFERENCES employee (id_employee) ON DELETE CASCADE,
    CONSTRAINT fk_pm_project
        FOREIGN KEY (id_project) REFERENCES project (id_project) ON DELETE CASCADE
);