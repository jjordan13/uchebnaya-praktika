import sys
import os

sys.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(__file__), '../../python')))
from main import distribute_assets_to_sessions


class TestDistributeAssets:
    def test_basic_distribution(self, audio_assets, casting):
        """TC-2.1: Базовое распределение"""
        sessions = distribute_assets_to_sessions(audio_assets, casting, 10.0)
        assert len(sessions) == 3
        assert sessions[0]["id_actor"] == 1
        assert sessions[1]["id_actor"] == 4
        assert sessions[2]["id_actor"] == 3

    def test_small_max_duration(self, audio_assets, casting):
        """TC-2.2: Маленький лимит (4 сек) — каждый ассет в отдельной сессии, кроме тех, что помещаются"""
        sessions = distribute_assets_to_sessions(audio_assets, casting, 4.0)
        # Актёр 1: 2 сессии (2.5 + 2.0 = 4.5 > 4.0, разбиваются)
        # Актёр 4: 2 сессии (3.0 + 1.5 = 4.5 > 4.0, разбиваются)
        # Актёр 3: 1 сессия (1.8 ≤ 4.0)
        assert len(sessions) == 5

    def test_very_small_max_duration(self, audio_assets, casting):
        """TC-2.3: Лимит меньше любой реплики"""
        try:
            distribute_assets_to_sessions(audio_assets, casting, 1.0)
            assert False, "Должно было возникнуть исключение"
        except ValueError:
            pass  # Ожидаемое поведение

    def test_empty_assets(self, casting):
        """TC-2.4: Пустой список ассетов"""
        sessions = distribute_assets_to_sessions({}, casting, 10.0)
        assert len(sessions) == 0

    def test_single_actor(self, audio_assets, casting):
        """TC-2.5: Все реплики одного актёра"""
        # Оставляем только актёра 1
        filtered_assets = {k: v for k, v in audio_assets.items() if v["id_character"] == 1}
        sessions = distribute_assets_to_sessions(filtered_assets, casting, 100.0)
        assert len(sessions) == 1
        assert sessions[0]["id_actor"] == 1

    def test_unapproved_character(self, audio_assets, casting):
        """TC-2.6: Персонаж без утверждённого актёра"""
        # Персонаж 1 имеет дубля (актёр 2 не утверждён), но актёр 1 утверждён
        # Создадим ситуацию, где персонажа вообще нет в кастинге
        bad_casting = {(4, 2): {"is_approved": True}}
        sessions = distribute_assets_to_sessions(audio_assets, bad_casting, 10.0)
        # Должны попасть только ассеты персонажа 2
        all_actor_ids = [s["id_actor"] for s in sessions]
        assert 1 not in all_actor_ids
        assert 4 in all_actor_ids