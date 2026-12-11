-- ============================================
-- Полезные запросы для проверки работы БД
-- ============================================

-- Запрос 1: Все актёры с их тегами
SELECT a.full_name, STRING_AGG(t.tag_name, ', ') AS tags
FROM actor a
JOIN actor_tag at ON a.id_actor = at.id_actor
JOIN tag t ON at.id_tag = t.id_tag
GROUP BY a.id_actor, a.full_name;

-- Запрос 2: Поиск актёров по тегам (аналог алгоритма кастинга)
SELECT a.full_name, a.demo_reel_url, a.hourly_rate
FROM actor a
WHERE a.id_actor IN (
    SELECT at1.id_actor FROM actor_tag at1 WHERE at1.id_tag = 1  -- "мужской"
    INTERSECT
    SELECT at2.id_actor FROM actor_tag at2 WHERE at2.id_tag = 3  -- "низкий тембр"
);

-- Запрос 3: Все ассеты проекта с их статусами
SELECT aa.id_asset, aa.asset_type, aa.original_text, aa.adapted_text,
       s.status_name, c.name AS character_name
FROM audio_asset aa
JOIN status s ON aa.id_status = s.id_status
JOIN character c ON aa.id_character = c.id_character
WHERE aa.id_project = 1
ORDER BY aa.id_asset;

-- Запрос 4: Сессии записи с актёрами и количеством реплик
SELECT rs.id_session, rs.session_date, a.full_name AS actor_name,
       rs.duration_hours, COUNT(aa.id_asset) AS asset_count
FROM recording_session rs
JOIN actor a ON rs.id_actor = a.id_actor
LEFT JOIN audio_asset aa ON aa.id_session = rs.id_session
GROUP BY rs.id_session, rs.session_date, a.full_name, rs.duration_hours;

-- Запрос 5: Статистика по проекту
SELECT 
    p.title,
    COUNT(DISTINCT c.id_character) AS characters_count,
    COUNT(aa.id_asset) AS assets_count,
    SUM(aa.duration_target) AS total_duration,
    s.status_name,
    COUNT(*) AS status_count
FROM project p
LEFT JOIN character c ON c.id_project = p.id_project
LEFT JOIN audio_asset aa ON aa.id_project = p.id_project
LEFT JOIN status s ON aa.id_status = s.id_status
WHERE p.id_project = 1
GROUP BY p.title, s.status_name;