import sys
import os

sys.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(__file__), '../../python')))
from main import search_actors_by_tags


class TestSearchActorsByTags:
    def test_basic_search(self, tags, actors, actor_tags):
        """TC-1.1: Базовый поиск по двум тегам"""
        result = search_actors_by_tags(["мужской", "низкий тембр"], tags, actors, actor_tags)
        assert len(result) == 3
        assert result[0]["full_name"] == "Иванов И.И."
        assert result[0]["rating"] == 2

    def test_specific_search(self, tags, actors, actor_tags):
        """TC-1.2: Поиск уникального сочетания"""
        result = search_actors_by_tags(["женский", "высокий тембр", "спокойный"], tags, actors, actor_tags)
        assert len(result) == 1
        assert result[0]["full_name"] == "Сидорова А.А."
        assert result[0]["rating"] == 0

    def test_nonexistent_tag(self, tags, actors, actor_tags):
        """TC-1.3: Несуществующий тег"""
        result = search_actors_by_tags(["несуществующий тег"], tags, actors, actor_tags)
        assert len(result) == 0

    def test_empty_list(self, tags, actors, actor_tags):
        """TC-1.4: Пустой список тегов"""
        result = search_actors_by_tags([], tags, actors, actor_tags)
        assert len(result) == 0

    def test_overconstrained_search(self, tags, actors, actor_tags):
        """TC-1.5: Слишком много тегов"""
        result = search_actors_by_tags(
            ["мужской", "низкий тембр", "возраст 40-50", "агрессивный", "спокойный"],
            tags, actors, actor_tags
        )
        assert len(result) == 0

    def test_duplicates_in_request(self, tags, actors, actor_tags):
        """TC-1.6: Дубликаты в запросе"""
        result = search_actors_by_tags(["мужской", "мужской"], tags, actors, actor_tags)
        assert len(result) == 3