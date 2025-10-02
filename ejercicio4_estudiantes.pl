
% ejercicio4_estudiantes.pl
% Sistema de 10 preguntas de selección múltiple (a,b,c,d).
% Cada respuesta correcta suma 0.5 puntos. Clasificación según puntaje:
% 0 - 1.6666667 -> principiante
% >1.6666667 - 3.3333333 -> intermedio
% >3.3333333 - 5.0 -> avanzado
%
% Se proporciona:
% - mostrar_preguntas/0: muestra las 10 preguntas (para leerlas antes de responder).
% - nivel_estudiante(Respuestas, Puntaje, Nivel): calcula puntaje y nivel.
% - nivel_estudiante(Respuestas, Nivel): atajo que devuelve solo el nivel.
%
% Responder usando una lista de 10 átomos: [a,b,c,d,a,b,c,d,a,b]

% ----------------------------
% Texto de las preguntas
% ----------------------------
mostrar_preguntas :-
    nl,
    write('Responde las 10 preguntas con una lista de atomos: [a,b,c,d,...]'), nl,
    write('1) Que es una variable?'), nl,
    write('   a) una funcion    b) un espacio con nombre para guardar datos    c) un operador    d) un bucle'), nl, nl,
    write('2) Que estructura permite tomar decisiones?'), nl,
    write('   a) for    b) while    c) if/condicional    d) def'), nl, nl,
    write('3) Que bucle se usa tipicamente cuando conoces el numero de iteraciones?'), nl,
    write('   a) while    b) if    c) for    d) switch'), nl, nl,
    write('4) Cual es la finalidad de una funcion?'), nl,
    write('   a) almacenar datos    b) repetir codigo    c) encapsular codigo reutilizable    d) ejecutarse automaticamente'), nl, nl,
    write('5) Que estructura usa indices para acceder a elementos?'), nl,
    write('   a) diccionario    b) arreglo/lista    c) conjunto    d) booleano'), nl, nl,
    write('6) Que es la recursion?'), nl,
    write('   a) un error de sintaxis    b) una funcion que se llama a si misma    c) un tipo de dato    d) una condicion'), nl, nl,
    write('7) Cual es la complejidad de la busqueda lineal (linear search)?'), nl,
    write('   a) O(1)    b) O(log n)    c) O(n)    d) O(n^2)'), nl, nl,
    write('8) Que es encapsulacion en POO?'), nl,
    write('   a) ocultar datos dentro del objeto    b) heredar comportamiento    c) sobrecargar funciones    d) ejecutar metodos'), nl, nl,
    write('9) Que se usa comunmente para depurar codigo?'), nl,
    write('   a) compilador    b) depurador o print/console.log    c) interprete    d) formateador'), nl, nl,
    write('10) Cual de estos es un tipo booleano?'), nl,
    write('   a) 42    b) "hola"    c) true/false    d) 3.14'), nl, nl.

% ----------------------------
% Respuestas correctas (índice, opción)
% ----------------------------
correct_answer(1, b).
correct_answer(2, c).
correct_answer(3, c).
correct_answer(4, c).
correct_answer(5, b).
correct_answer(6, b).
correct_answer(7, c).
correct_answer(8, a).
correct_answer(9, b).
correct_answer(10, c).

% ----------------------------
% Contar aciertos
% ----------------------------
% count_correct(Respuestas, Conteo)
count_correct(Respuestas, Conteo) :-
    count_correct(Respuestas, 1, 0, Conteo).

count_correct([], _, Conteo, Conteo).
count_correct([R|Rs], I, Acc, Conteo) :-
    (   correct_answer(I, R)
    ->  Acc1 is Acc + 1
    ;   Acc1 is Acc
    ),
    I1 is I + 1,
    count_correct(Rs, I1, Acc1, Conteo).

% ----------------------------
% Convertir conteo a puntaje (cada acierto = 0.5)
% ----------------------------
score_from_count(Conteo, Puntaje) :-
    Puntaje is Conteo * 0.5.

% ----------------------------
% Clasificación según conteo entero
% Conteo: 0..10
% 0-3 -> principiante  (0 - 1.5)
% 4-6 -> intermedio    (2.0 - 3.0)
% 7-10 -> avanzado     (3.5 - 5.0)
% ----------------------------
clasificar_por_conteo(Conteo, principiante) :-
    Conteo =< 3.
clasificar_por_conteo(Conteo, intermedio) :-
    Conteo >= 4,
    Conteo =< 6.
clasificar_por_conteo(Conteo, avanzado) :-
    Conteo >= 7,
    Conteo =< 10.

% ----------------------------
% Predicado principal: nivel_estudiante/3
% nivel_estudiante(Respuestas, Puntaje, Nivel)
% - Verifica que haya exactamente 10 respuestas.
% - Calcula conteo, puntaje y nivel.
% ----------------------------
nivel_estudiante(Respuestas, Puntaje, Nivel) :-
    length(Respuestas, L),
    (   L =:= 10
    ->  count_correct(Respuestas, Conteo),
        score_from_count(Conteo, Puntaje),
        clasificar_por_conteo(Conteo, Nivel)
    ;   write('Error: la lista de respuestas debe tener exactamente 10 elementos.'), nl,
        fail
    ).

% Atajo que devuelve solo el nivel
nivel_estudiante(Respuestas, Nivel) :-
    nivel_estudiante(Respuestas-0.5, _Puntaje, Nivel).
