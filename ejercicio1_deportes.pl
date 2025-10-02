% experto_deportes.pl 
% deporte(Nombre, Tipo, NumJugadores, Espacio).  

% Hechos (base de conocimiento) 

deporte(futbol, equipo, 11, exterior). 
deporte(baloncesto, equipo, 5, interior). 
deporte(voleibol, equipo, 6, exterior). 
deporte(tenis, individual, 1, exterior). 
deporte(badminton, individual, 1, interior). 
deporte(natacion, individual, 1, agua). 
deporte(ciclismo, individual, 1, exterior). 
deporte(carrera, individual, 1, exterior). 
deporte(gimnasia, individual, 1, interior). 
deporte(boxeo, individual, 1, interior). 

% deporte_/1 
deporte_1(D) :- deporte(D, _). 

% Reglas  

% Buscar deportes por tipo (equipo / individual) 
deporte_tipo(Nombre, Tipo) :- 
    deporte(Nombre, Tipo, _, _). 

% Buscar deportes por número de jugadores 
deporte_jugadores(Nombre, Num) :- 
    deporte(Nombre, _, Num, _). 

% Buscar deportes por espacio (interior, exterior, agua) 
deporte_espacio(Nombre, Espacio) :- 
    deporte(Nombre, _, _, Espacio). 

% Consulta compuesta: deporte que cumpla varios criterios 
buscar(Nombre, Tipo, Num, Espacio) :- 
    deporte(Nombre, Tipo, Num, Espacio). 