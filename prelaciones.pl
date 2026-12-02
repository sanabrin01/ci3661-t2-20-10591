% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: Samuel Sanabria
%  Carnet: 20-10591
% =====================================================================
:- encoding(utf8).
:- dynamic prela/2.     % para que las pruebas puedan agregar un ciclo

% ------------------------------------------------- hechos (no los cambies)
% prela(A, B): la materia A prela a la materia B, es decir, hay que
% aprobar A antes de poder inscribir B.
prela(ma1111, ma1112).
prela(ma1111, ci2525).
prela(ci2525, ci2526).
prela(ci2525, ci2611).
prela(ci2526, ci2527).
prela(ci2611, ci2612).
prela(ci2612, ci2613).
prela(ci2612, ci3641).
prela(ci2613, ci3661).
prela(ci3641, ci3661).
prela(ci3641, ci3725).
prela(ci2527, ci3725).
prela(ci2613, ci3825).
prela(ci3725, ci4721).

% ------------------------------------------------- tus predicados

% prelacion_total(?A, ?B): la materia A prela a la materia B directa o indirectamente.
prelacion_total(A, B) :-
    prela(A, B).
prelacion_total(A, B) :-
    prela(A, C),
    prelacion_total(C, B).

% cadena(?A, ?B, ?Camino): Camino es una secuencia de materias desde A hasta B donde cada materia prela directamente a la siguiente.
cadena(A, B, [A, B]) :-
    prela(A, B).
cadena(A, B, [A | Resto]) :-
    prela(A, C),
    cadena(C, B, Resto).

% no_miembro(+X, +Lista): el elemento X no aparece en la lista Lista.
no_miembro(_, []).
no_miembro(X, [Y | Resto]) :-
    X \== Y,
    no_miembro(X, Resto).

% cadena_segura(+A, ?B, ?Camino): Camino es una cadena de prelaciones desde A hasta B sin repetir materias.
cadena_segura(A, B, Camino) :-
    cadena_segura_aux(A, B, [A], Camino).

% cadena_segura_aux(+Actual, ?Destino, +Visitadas, ?Camino): Camino es una cadena de prelaciones desde Actual hasta Destino sin repetir materias ya en Visitadas.
cadena_segura_aux(Actual, Destino, Visitadas, [Actual, Destino]) :-
    prela(Actual, Destino),
    no_miembro(Destino, Visitadas).
cadena_segura_aux(Actual, Destino, Visitadas, [Actual | Resto]) :-
    prela(Actual, Siguiente),
    no_miembro(Siguiente, Visitadas),
    cadena_segura_aux(Siguiente, Destino, [Siguiente | Visitadas], Resto).
