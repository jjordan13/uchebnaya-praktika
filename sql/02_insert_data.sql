-- ============================================
-- Вставка тестовых данных
-- ============================================

-- Проект
INSERT INTO project (title, developer, start_date, deadline, budget) VALUES
    ('Fantasy Quest', 'DreamForge Studio', '2026-09-01', '2027-03-01', 2500000.00);

-- Персонажи
INSERT INTO character (name, description, gender, age_group, id_project) VALUES
    ('Главный герой', 'Мужчина 45 лет, воин', 'мужской', 'взрослый', 1),
    ('Антагонист', 'Мужчина 50 лет, злодей', 'мужской', 'взрослый', 1),
    ('Принцесса', 'Женщина 25 лет', 'женский', 'взрослый', 1);

-- Актёры
INSERT INTO actor (full_name, contact_info, demo_reel_url, hourly_rate, is_available) VALUES
    ('Иванов И.И.', 'ivanov@mail.ru', 'demo1.mp3', 5000.00, TRUE),
    ('Петров П.П.', 'petrov@mail.ru', 'demo2.mp3', 6000.00, TRUE),
    ('Сидорова А.А.', 'sidorova@mail.ru', 'demo3.mp3', 5500.00, TRUE),
    ('Козлов К.К.', 'kozlov@mail.ru', 'demo4.mp3', 7000.00, TRUE);

-- Теги
INSERT INTO tag (tag_name, tag_category) VALUES
    ('мужской', 'пол'), ('женский', 'пол'),
    ('низкий тембр', 'тембр'), ('высокий тембр', 'тембр'),
    ('возраст 40-50', 'возраст'), ('агрессивный', 'стиль'), ('спокойный', 'стиль');

-- Связи актёр-тег
INSERT INTO actor_tag (id_actor, id_tag) VALUES
    (1, 1), (1, 3), (1, 5), (1, 6),
    (2, 1), (2, 3), (2, 5),
    (3, 2), (3, 4), (3, 7),
    (4, 1), (4, 3), (4, 6);

-- Сотрудники
INSERT INTO employee (full_name, role, email) VALUES
    ('Смирнов А.В.', 'LPM', 'smirnov@studio.ru'),
    ('Кузнецова Е.И.', 'Режиссёр дубляжа', 'kuznetsova@studio.ru'),
    ('Попов Д.С.', 'Звукоинженер', 'popov@studio.ru');

-- Кастинг
INSERT INTO casting (id_actor, id_character, is_approved, audition_date) VALUES
    (1, 1, TRUE, '2026-09-15'),
    (2, 1, FALSE, '2026-09-15'),
    (4, 2, TRUE, '2026-09-16'),
    (3, 3, TRUE, '2026-09-17');

-- Сессия записи
INSERT INTO recording_session (session_date, duration_hours, studio_room,
                                id_project, id_director, id_engineer, id_actor)
VALUES ('2026-10-05 10:00:00', 4.0, 'Студия А', 1, 2, 3, 1);

-- Аудиоассеты
INSERT INTO audio_asset (asset_type, original_text, adapted_text, duration_target,
                          id_project, id_character, id_session, id_status) VALUES
    ('диалог', 'Hello, warrior!', 'Привет, воин!', 2.5, 1, 1, 1, 1),
    ('диалог', 'You shall not pass!', 'Тебе не пройти!', 3.0, 1, 2, NULL, 1),
    ('диалог', 'Welcome, hero!', 'Добро пожаловать, герой!', 2.0, 1, 1, 1, 1),
    ('барк', 'Take this!', 'Получай!', 1.5, 1, 2, NULL, 1),
    ('диалог', 'Thank you!', 'Спасибо!', 1.8, 1, 3, NULL, 1);