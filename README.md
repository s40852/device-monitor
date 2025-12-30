# Device Monitor

Prosty, ale solidny system do monitorowania urządzeń w sieci lokalnej. Napisany w Ruby on Rails 8.
Sprawdza czy serwery/routery żyją (ping), rysuje wykresy i krzyczy jak coś padnie.

## Co to robi?
-Monitoring Pinguje urządzenia w tle (używa SolidQueue, nie trzeba systemowego crona).
-Wizualizacja Wykresy dostępności, mapa sieci.
-Alerty Jak urządzenie przestanie odpowiadać, tworzy incydent w panelu.
-Organizacja Grupowanie urządzeń, kategorie (Routery, Switche itp.).
-UI Ciemny motyw (Dark Mode), responsywność, brak przeładowań (Turbo).

## Wymagania
-Ruby 3.2+
-SQLite3


## Jak odpalić? (Szybki start)

1.Instalacja zależności
   bash
   bundle install
   

2.Przygotowanie bazy
   bash
   bin/rails db:prepare
   
   *(To stworzy bazę, odpali migracje i załaduje przykładowe dane/kategorie)*

3.Start systemu
   bash
   bin/dev
   
   (To odpala serwer WWW na porcie 3000 ORAZ workera do pingowania w jednym oknie

4.Wejdź na`http://localhost:3000`

## Ważne info
-Pingowanie Żeby system sprawdzał urządzenia, proces `bin/dev` musi działać. Jak go ubijesz, monitoring staje.
-Dodawanie urządzeń Przy dodawaniu można wpisać własną kategorię "z palca", system sam ją utworzy.
-Kolory Kategorie mają swoje kolory, które widać na mapie sieci. Można je edytować w panelu.

## Technologie
-Ruby on Rails 8.1
-SQLite
-Hotwire Turbo + Stimulus
-SolidQueue (do zadań asynchronicznych)


# device-monitor
