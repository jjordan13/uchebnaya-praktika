package com.voicestudio.service;

import com.voicestudio.model.Actor;
import com.voicestudio.model.Tag;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.*;

class ActorSearchServiceTest {

    private ActorSearchService service;
    private Map<Integer, Actor> actors;
    private Map<Integer, Tag> tags;

    @BeforeEach
    void setUp() {
        tags = new HashMap<>();
        tags.put(1, new Tag(1, "мужской", "пол"));
        tags.put(2, new Tag(2, "женский", "пол"));
        tags.put(3, new Tag(3, "низкий тембр", "тембр"));
        tags.put(4, new Tag(4, "высокий тембр", "тембр"));
        tags.put(5, new Tag(5, "возраст 40-50", "возраст"));
        tags.put(6, new Tag(6, "агрессивный", "стиль"));
        tags.put(7, new Tag(7, "спокойный", "стиль"));

        actors = new HashMap<>();
        Actor a1 = new Actor(1, "Иванов И.И.", "ivanov@mail.ru", "demo1.mp3", 5000, true);
        a1.addTag(1); a1.addTag(3); a1.addTag(5); a1.addTag(6);
        actors.put(1, a1);

        Actor a2 = new Actor(2, "Петров П.П.", "petrov@mail.ru", "demo2.mp3", 6000, true);
        a2.addTag(1); a2.addTag(3); a2.addTag(5);
        actors.put(2, a2);

        Actor a3 = new Actor(3, "Сидорова А.А.", "sidorova@mail.ru", "demo3.mp3", 5500, true);
        a3.addTag(2); a3.addTag(4); a3.addTag(7);
        actors.put(3, a3);

        Actor a4 = new Actor(4, "Козлов К.К.", "kozlov@mail.ru", "demo4.mp3", 7000, true);
        a4.addTag(1); a4.addTag(3); a4.addTag(6);
        actors.put(4, a4);

        service = new ActorSearchService(actors, tags);
    }

    @Test
    void testBasicSearch() {
        List<Actor> result = service.searchByTags(Arrays.asList("мужской", "низкий тембр"));
        assertEquals(3, result.size());
        assertEquals("Иванов И.И.", result.get(0).getFullName());
    }

    @Test
    void testSpecificSearch() {
        List<Actor> result = service.searchByTags(
                Arrays.asList("женский", "высокий тембр", "спокойный")
        );
        assertEquals(1, result.size());
        assertEquals("Сидорова А.А.", result.get(0).getFullName());
    }

    @Test
    void testNonexistentTag() {
        List<Actor> result = service.searchByTags(Arrays.asList("несуществующий"));
        assertTrue(result.isEmpty());
    }

    @Test
    void testEmptyList() {
        List<Actor> result = service.searchByTags(Arrays.asList());
        assertTrue(result.isEmpty());
    }
}