
% Sistema experto para clasificar animales

% Hechos
vive_en_tierra(leon).
sangre_caliente(leon).
tiene_pelo(leon).

vive_en_agua(tiburon).
tiene_branquias(tiburon).
sangre_fria(tiburon).

tiene_caparazon(tortuga).
sangre_fria(tortuga).
vive_en_tierra(tortuga).

piel_humeda(rana).
metamorfosis(rana).
vive_en_agua(rana).
vive_en_tierra(rana).

tiene_plumas(aguila).
puede_volar(aguila).
sangre_caliente(aguila).

exoesqueleto(abeja).
tiene_patas(abeja, 6).
puede_volar(abeja).

% Reglas
mamifero(X) :- tiene_pelo(X), sangre_caliente(X).
pez(X) :- tiene_branquias(X), sangre_fria(X).
reptil(X) :- tiene_caparazon(X), sangre_fria(X).
anfibio(X) :- piel_humeda(X), metamorfosis(X).
ave(X) :- tiene_plumas(X).
insecto(X) :- exoesqueleto(X), tiene_patas(X,6).

% Identificación
identificar(X, mamifero) :- mamifero(X).
identificar(X, pez) :- pez(X).
identificar(X, reptil) :- reptil(X).
identificar(X, anfibio) :- anfibio(X).
identificar(X, ave) :- ave(X).
identificar(X, insecto) :- insecto(X).
