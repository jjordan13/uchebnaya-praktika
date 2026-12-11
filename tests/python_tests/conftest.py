import pytest

@pytest.fixture
def tags():
    return {
        1: {"tag_name": "мужской", "tag_category": "пол"},
        2: {"tag_name": "женский", "tag_category": "пол"},
        3: {"tag_name": "низкий тембр", "tag_category": "тембр"},
        4: {"tag_name": "высокий тембр", "tag_category": "тембр"},
        5: {"tag_name": "возраст 40-50", "tag_category": "возраст"},
        6: {"tag_name": "агрессивный", "tag_category": "стиль"},
        7: {"tag_name": "спокойный", "tag_category": "стиль"},
    }

@pytest.fixture
def actors():
    a1 = {"full_name": "Иванов И.И.", "demo_reel_url": "demo1.mp3", "hourly_rate": 5000}
    a2 = {"full_name": "Петров П.П.", "demo_reel_url": "demo2.mp3", "hourly_rate": 6000}
    a3 = {"full_name": "Сидорова А.А.", "demo_reel_url": "demo3.mp3", "hourly_rate": 5500}
    a4 = {"full_name": "Козлов К.К.", "demo_reel_url": "demo4.mp3", "hourly_rate": 7000}
    return {1: a1, 2: a2, 3: a3, 4: a4}

@pytest.fixture
def actor_tags():
    return {
        1: {1, 3, 5, 6},
        2: {1, 3, 5},
        3: {2, 4, 7},
        4: {1, 3, 6},
    }

@pytest.fixture
def audio_assets():
    return {
        1: {"asset_type": "диалог", "original_text": "Hello!", "adapted_text": "Привет!", "duration_target": 2.5, "id_project": 1, "id_character": 1},
        2: {"asset_type": "диалог", "original_text": "No!", "adapted_text": "Нет!", "duration_target": 3.0, "id_project": 1, "id_character": 2},
        3: {"asset_type": "диалог", "original_text": "Hi!", "adapted_text": "Здравствуй!", "duration_target": 2.0, "id_project": 1, "id_character": 1},
        4: {"asset_type": "барк", "original_text": "Take!", "adapted_text": "На!", "duration_target": 1.5, "id_project": 1, "id_character": 2},
        5: {"asset_type": "диалог", "original_text": "Thanks!", "adapted_text": "Спасибо!", "duration_target": 1.8, "id_project": 1, "id_character": 3},
    }

@pytest.fixture
def casting():
    return {
        (1, 1): {"is_approved": True},
        (2, 1): {"is_approved": False},
        (4, 2): {"is_approved": True},
        (3, 3): {"is_approved": True},
    }