% GAMEMATCH - SERVIDOR WEB
% Ejecutar desde esta carpeta con: swipl -q -s servidor.pl

:- use_module(library(http/thread_httpd)).
:- use_module(library(http/http_dispatch)).
:- use_module(library(http/http_json)).
:- use_module(library(http/http_files)).

:- consult('motor.pl').

% Abre la página principal cuando entramos a localhost:8080.
:- http_handler(root(.), mostrar_pagina, [method(get)]).

% Recibe las respuestas del formulario.
:- http_handler(root(recomendar), recibir_datos, [method(post)]).

mostrar_pagina(Peticion) :-
    http_reply_file('index.html', [], Peticion).

% Solo acepta valores que aparecen en los menús de la página.
% Así no ejecutamos código Prolog escrito por visitantes.
opcion_valida(Datos, Campo, Permitidos, Valor) :-
    get_dict(Campo, Datos, Texto),
    string(Texto),
    member(Valor, Permitidos),
    atom_string(Valor, Texto), !.

validar(Datos, Plataforma, Genero, Modo, Costo) :-
    opcion_valida(Datos, plataforma, [pc,xbox,playstation,switch], Plataforma),
    opcion_valida(Datos, genero,
        [accion,aventura,deportes,carreras,estrategia,simulacion,
         plataformas,rol,terror,puzles,lucha], Genero),
    opcion_valida(Datos, modo, [solo,multi,cualquiera], Modo),
    opcion_valida(Datos, costo, [gratis,cualquiera], Costo).

recibir_datos(Peticion) :-
    ( catch(http_read_json_dict(Peticion, Datos), _, fail),
      validar(Datos, Plataforma, Genero, Modo, Costo)
    -> recomendar(Plataforma, Genero, Modo, Costo, Juegos),
       length(Juegos, Total),
       reply_json_dict(_{total:Total, juegos:Juegos})
    ;  reply_json_dict(_{error:'Selecciona opciones validas.'}, [status(400)])
    ).

% Inicia el servidor. En la computadora usa el puerto 8080.
% El valor PORT permite subirlo a un servidor web más adelante.
iniciar :-
    ( getenv('PORT', TextoPuerto),
      catch(atom_number(TextoPuerto, Puerto), _, fail)
    -> true
    ;  Puerto = 8080
    ),
    http_server(http_dispatch, [port(Puerto)]),
    format('GameMatch funcionando en http://localhost:~w~n', [Puerto]),
    thread_get_message(cerrar).

:- initialization(iniciar, main).
