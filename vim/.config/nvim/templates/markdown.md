# Checklist: Podejście do Rozwiązywania Zadań Produkcyjnych

## 1. Zrozumienie zadania

* [ ] Przeczytałem dokładnie opis zadania / ticketa
* [ ] Wypisałem, co ma się zmienić (stan "po")
* [ ] Wypisałem, co pozostaje bez zmian (stan "przed")
* [ ] Rozumiem kontekst biznesowy (jeśli nie, wypisałem pytania)
* [ ] Skonsultowałem niejasności z osobą odpowiedzialną (np. analityk, lider, inny dev)

## 2. Analiza istniejącego kodu

* [ ] Znalazłem entrypoint do funkcjonalności (np. controller, event listener, service)
* [ ] Przeanalizowałem przepływ danych (wejście -> logika -> wyjście)
* [ ] Sprawdziłem, czy podobna funkcjonalność już istnieje i czy można ją wykorzystać
* [ ] Zanotowałem klasy/metody, które prawdopodobnie trzeba będzie zmienić

## 3. Planowanie zmian

* [ ] Rozbiłem zadanie na mniejsze kroki (np. 1. zmiana modelu, 2. update serwisu, 3. testy)
* [ ] Zidentyfikowałem, co trzeba dodać, a co zmodyfikować
* [ ] Sprawdziłem zależności (czy zmiana wpływa na inne moduły?)
* [ ] Rozważyłem wpływ na wydajność, bezpieczeństwo i spójność danych

## 4. Pisanie kodu

* [ ] Koduję po kolei zgodnie z planem
* [ ] Dbam o nazwy (czytelne, precyzyjne, zgodne z konwencją)
* [ ] Dzielę kod na małe, odpowiedzialne metody / klasy
* [ ] Używam istniejących helperów / utili jeśli są dostępne

## 5. Testowanie

* [ ] Wypisałem scenariusze testowe:

  * [ ] Happy path
  * [ ] Błędy / wyjątki
  * [ ] Przypadki brzegowe (null, pusty, max itp.)
* [ ] Dodałem testy jednostkowe (Mockito, JUnit, itp.)
* [ ] Testy działają lokalnie, nie są flaky
* [ ] Przetestowałem zmianę manualnie jeśli potrzebne
* [ ] Sprawdziłem, czy nie złamałem istniejących testów

## 6. Code review / PR

* [ ] Przeczytałem swój kod samodzielnie przed wypchnięciem
* [ ] Opisałem PR:

  * [ ] Co zostało zmienione
  * [ ] Dlaczego ta zmiana
  * [ ] Jak testowałem
  * [ ] Czy są rzeczy pozostawione nietknięte i dlaczego
* [ ] Zgłosiłem PR do odpowiednich osób / teamu
* [ ] Wprowadziłem poprawki po feedbacku

## 7. Nauka z zadania (opcjonalna retrospekcja)

* [ ] Czy coś mnie zaskoczyło?
* [ ] Czego się nauczyłem?
* [ ] Czy następnym razem zrobiłbym to lepiej / inaczej?
