-- ============================================
-- ТЕСТ 1: Нарушение FOREIGN KEY
-- Ожидаемый результат: ОШИБКА
-- ============================================
INSERT INTO audio_asset (asset_type, original_text, adapted_text, duration_target,
                          id_project, id_character, id_status)
VALUES ('диалог', 'Test', 'Тест', 1.0, 1, 999, 1);

-- ============================================
-- ТЕСТ 2: Нарушение CHECK (даты)
-- Ожидаемый результат: ОШИБКА
-- ============================================
INSERT INTO project (title, developer, start_date, deadline, budget)
VALUES ('Test', 'Dev', '2027-01-01', '2026-01-01', 100000);

-- ============================================
-- ТЕСТ 3: Нарушение CHECK (отрицательная ставка)
-- Ожидаемый результат: ОШИБКА
-- ============================================
INSERT INTO actor (full_name, hourly_rate) VALUES ('Тестовый', -100);

-- ============================================
-- ТЕСТ 4: Нарушение UNIQUE
-- Ожидаемый результат: ОШИБКА
-- ============================================
INSERT INTO tag (tag_name, tag_category) VALUES ('мужской', 'пол');

-- ============================================
-- ТЕСТ 5: Каскадное удаление (должно пройти)
-- Ожидаемый результат: УСПЕХ
-- ============================================
INSERT INTO project (title, developer, start_date, deadline, budget)
VALUES ('TestCascade', 'Dev', '2026-01-01', '2026-12-31', 100000);
INSERT INTO character (name, description, gender, age_group, id_project)
VALUES ('TestChar', 'Test', 'мужской', 'взрослый', 
        (SELECT id_project FROM project WHERE title = 'TestCascade'));
DELETE FROM project WHERE title = 'TestCascade';

-- ============================================
-- ТЕСТ 6: RESTRICT на удаление актёра
-- Ожидаемый результат: ОШИБКА
-- ============================================
DELETE FROM actor WHERE id_actor = 1;

-- ============================================
-- ТЕСТ 7: Нарушение CHECK (loudness)
-- Ожидаемый результат: ОШИБКА
-- ============================================
INSERT INTO audio_asset (asset_type, original_text, adapted_text, duration_target,
                          id_project, id_character, id_status, loudness_lufs)
VALUES ('диалог', 'Test', 'Тест', 1.0, 1, 1, 1, 5);

-- ============================================
-- ТЕСТ 8: NULL в nullable поле (должно пройти)
-- Ожидаемый результат: УСПЕХ
-- ============================================
INSERT INTO audio_asset (asset_type, original_text, adapted_text, duration_target,
                          id_project, id_character, id_status)
VALUES ('диалог', 'Test', 'Тест', 1.0, 1, 1, 1);
