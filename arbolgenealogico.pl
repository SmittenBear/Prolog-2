% arbolgenialogico_carol.pl
% Hechos parent(Parent, Child).
% male/1 y female/1 para distinguir géneros.

% Tatarabuelos paternos
parent(manuel, marcos).
parent(ana, marcos).

parent(victor, maria).
parent(rosa, maria).

% Bisabuelos paternos
parent(marcos, luis).
parent(maria, luis).

% Abuelos paternos 
parent(luis, carlos).
parent(ana, carlos).

% Tatarabuelos maternos 
parent(ernesto, pedro).
parent(elena, pedro).

parent(ramon, susa).
parent(isabel, susa).

% Bisabuelos maternos 
parent(pedro, omaira).
parent(susa, omaira).

% Abuelos maternos 
parent(marina, omaira). 

% Padres 
parent(carlos, carol).
parent(omaira, carol).

parent(carlos, laura).
parent(omaira, laura).

% Género masculino
male(manuel).
male(victor).
male(marcos).
male(luis).
male(carlos).
male(ernesto).
male(ramon).
male(pedro).

% Género femenino
female(ana).
female(rosa).
female(maria).
female(susa).
female(marina).
female(omaira).
female(laura).
female(carol).

% Reglas
hijo(Hijo, Padre) :- parent(Padre, Hijo).

hermano(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

tio(Tio, Sobrino) :-
    parent(P, Sobrino),
    hermano(Tio, P).

sobrino(Sobrino, Tio) :-
    tio(Tio, Sobrino).

primo(A, B) :-
    parent(PA, A),
    parent(PB, B),
    hermano(PA, PB),
    A \= B.

abuelo(Abuelo, Nieto) :-
    parent(Abuelo, X),
    parent(X, Nieto),
    male(Abuelo).

bisabuelo(Bis, N) :-
    parent(Bis, G),
    parent(G, P),
    parent(P, N),
    male(Bis).

tatarabuelo(Tata, N) :-
    parent(Tata, B),
    parent(B, G),
    parent(G, P),
    parent(P, N),
    male(Tata).
