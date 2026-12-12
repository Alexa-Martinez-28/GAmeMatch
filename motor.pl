% GAMEMATCH - RECOMENDADOR DE VIDEOJUEGOS
% Este archivo contiene los hechos y reglas del sistema experto.
% Los juegos son ejemplos de una base de conocimientos educativa.

:- encoding(utf8).
:- use_module(library(lists)).

% ---------------------------------------------------
% 1. HECHOS: información de 28 videojuegos.
% juego(ID, Nombre, Plataformas, Genero, Modo, Costo).
% Modo: solo, multi o ambos.
% Costo: gratis o pago (sin manejar precios reales).
% ---------------------------------------------------

juego(fortnite, 'Fortnite', [pc,xbox,playstation,switch], accion, multi, gratis).
juego(rocket_league, 'Rocket League', [pc,xbox,playstation,switch], deportes, multi, gratis).
juego(fall_guys, 'Fall Guys', [pc,xbox,playstation,switch], plataformas, multi, gratis).
juego(valorant, 'Valorant', [pc,xbox,playstation], accion, multi, gratis).
juego(apex_legends, 'Apex Legends', [pc,xbox,playstation,switch], accion, multi, gratis).
juego(genshin_impact, 'Genshin Impact', [pc,xbox,playstation], rol, ambos, gratis).
juego(the_sims_4, 'Los Sims 4', [pc,xbox,playstation], simulacion, solo, gratis).
juego(league_of_legends, 'League of Legends', [pc], estrategia, multi, gratis).
juego(dota_2, 'Dota 2', [pc], estrategia, multi, gratis).
juego(brawlhalla, 'Brawlhalla', [pc,xbox,playstation,switch], lucha, multi, gratis).

juego(minecraft, 'Minecraft', [pc,xbox,playstation,switch], aventura, ambos, pago).
juego(terraria, 'Terraria', [pc,xbox,playstation,switch], aventura, ambos, pago).
juego(stardew_valley, 'Stardew Valley', [pc,xbox,playstation,switch], simulacion, ambos, pago).
juego(overcooked_2, 'Overcooked! 2', [pc,xbox,playstation,switch], simulacion, multi, pago).
juego(mario_kart_8, 'Mario Kart 8 Deluxe', [switch], carreras, multi, pago).
juego(zelda_botw, 'The Legend of Zelda: Breath of the Wild', [switch], aventura, solo, pago).
juego(mario_odyssey, 'Super Mario Odyssey', [switch], plataformas, ambos, pago).
juego(hollow_knight, 'Hollow Knight', [pc,xbox,playstation,switch], plataformas, solo, pago).
juego(celeste, 'Celeste', [pc,xbox,playstation,switch], plataformas, solo, pago).
juego(hades, 'Hades', [pc,xbox,playstation,switch], accion, solo, pago).
juego(forza_horizon_5, 'Forza Horizon 5', [pc,xbox,playstation], carreras, ambos, pago).
juego(gran_turismo_7, 'Gran Turismo 7', [playstation], carreras, ambos, pago).
juego(age_of_empires_4, 'Age of Empires IV', [pc,xbox], estrategia, ambos, pago).
juego(slay_the_spire, 'Slay the Spire', [pc,xbox,playstation,switch], estrategia, solo, pago).
juego(cuphead, 'Cuphead', [pc,xbox,playstation,switch], accion, ambos, pago).
juego(portal_2, 'Portal 2', [pc,xbox,switch], puzles, ambos, pago).
juego(dead_by_daylight, 'Dead by Daylight', [pc,xbox,playstation,switch], terror, multi, pago).
juego(resident_evil_4, 'Resident Evil 4 (remake)', [pc,xbox,playstation], terror, solo, pago).

% Géneros que pueden resultar parecidos para una recomendación.
relacion(accion, aventura).
relacion(aventura, rol).
relacion(deportes, carreras).
relacion(estrategia, simulacion).
relacion(plataformas, aventura).
relacion(terror, accion).
relacion(puzles, estrategia).
relacion(lucha, accion).

% ---------------------------------------------------
% 2. REGLAS: razonamiento del sistema experto.
% ---------------------------------------------------

% Regla 1: verifica que el juego exista para esa plataforma.
plataforma_compatible(Id, Plataforma) :-
    juego(Id, _, Plataformas, _, _, _),
    memberchk(Plataforma, Plataformas).

% Regla 2: si al usuario le da igual el modo, cualquier juego sirve.
modo_compatible(Id, cualquiera) :-
    juego(Id, _, _, _, _, _).

% Regla 3: si el usuario eligió un modo, acepta también juegos de ambos modos.
modo_compatible(Id, Modo) :-
    Modo \= cualquiera,
    juego(Id, _, _, _, ModoJuego, _),
    (ModoJuego = Modo ; ModoJuego = ambos).

% Regla 4: si no importa el costo, admite juegos gratis y de pago.
costo_compatible(Id, cualquiera) :-
    juego(Id, _, _, _, _, _).

% Regla 5: si solicita gratis, el juego debe ser gratis.
costo_compatible(Id, gratis) :-
    juego(Id, _, _, _, _, gratis).

% Regla 6: verifica coincidencia exacta del género.
genero_igual(Id, Genero) :-
    juego(Id, _, _, Genero, _, _).

% Reglas 7 y 8: descubre géneros relacionados en las dos direcciones.
generos_relacionados(G1, G2) :- relacion(G1, G2).
generos_relacionados(G1, G2) :- relacion(G2, G1).

% Regla 9: detecta un género parecido, aunque no sea idéntico.
genero_parecido(Id, GeneroElegido) :-
    juego(Id, _, _, GeneroJuego, _, _),
    generos_relacionados(GeneroJuego, GeneroElegido).

% Regla 10: revisa tres requisitos obligatorios.
requisitos_basicos(Id, Plataforma, Modo, Costo) :-
    plataforma_compatible(Id, Plataforma),
    modo_compatible(Id, Modo),
    costo_compatible(Id, Costo).

% Regla 11: coincide con todos los gustos del usuario.
recomendacion_ideal(Id, P, G, M, C) :-
    requisitos_basicos(Id, P, M, C),
    genero_igual(Id, G).

% Regla 12: cumple los requisitos pero tiene un género relacionado.
recomendacion_similar(Id, P, G, M, C) :-
    requisitos_basicos(Id, P, M, C),
    \+ genero_igual(Id, G),
    genero_parecido(Id, G).

% Regla 13: cumple plataforma, modo y costo, aunque el género sea distinto.
recomendacion_otra(Id, P, G, M, C) :-
    requisitos_basicos(Id, P, M, C),
    \+ genero_igual(Id, G),
    \+ genero_parecido(Id, G).

% Regla 14: obtiene TODAS las recomendaciones ideales (backtracking).
buscar_ideales(P, G, M, C, Lista) :-
    findall(_{nombre:Nombre, tipo:'Ideal', razon:'Coincide con las cuatro preferencias.'},
            (juego(Id, Nombre, _, _, _, _), recomendacion_ideal(Id, P, G, M, C)),
            Lista).

% Regla 15: obtiene juegos de un género parecido.
buscar_similares(P, G, M, C, Lista) :-
    findall(_{nombre:Nombre, tipo:'Similar', razon:'Cumple los filtros y tiene un genero relacionado.'},
            (juego(Id, Nombre, _, _, _, _), recomendacion_similar(Id, P, G, M, C)),
            Lista).

% Regla 16: propone otras opciones compatibles con los filtros básicos.
buscar_otras(P, G, M, C, Lista) :-
    findall(_{nombre:Nombre, tipo:'Otra opcion', razon:'Cumple plataforma, modo y costo; el genero es diferente.'},
            (juego(Id, Nombre, _, _, _, _), recomendacion_otra(Id, P, G, M, C)),
            Lista).

% Regla 17: une los resultados y deja primero los ideales.
recomendar(P, G, M, C, Resultados) :-
    buscar_ideales(P, G, M, C, Ideales),
    buscar_similares(P, G, M, C, Similares),
    buscar_otras(P, G, M, C, Otras),
    append(Ideales, Similares, Parcial),
    append(Parcial, Otras, Resultados).
