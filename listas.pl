% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Samuel Sanabria
%  Carnet: 20-10591
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida): Comprimida es la codificación por longitud de corridas de Lista.
comprimir([], []).
comprimir([X | Xs], C) :-
    comprimir_aux(Xs, X, 1, C).

% comprimir_aux(+Resto, +Actual, +N, ?Comprimida): Comprimida resulta de continuar una corrida de N apariciones de Actual sobre Resto.
comprimir_aux([], Actual, N, [Actual-N]).
comprimir_aux([X | Xs], Actual, N, C) :-
    X == Actual,
    N1 is N + 1,
    comprimir_aux(Xs, Actual, N1, C).
comprimir_aux([X | Xs], Actual, N, [Actual-N | C]) :-
    X \== Actual,
    comprimir_aux(Xs, X, 1, C).

% expandir(+Comprimida, ?Lista): Lista es la lista expandida a partir de la codificación por longitud de corridas Comprimida, con cantidades positivas.
expandir([], []).
expandir([X-1 | Resto], [X | L]) :-
    expandir(Resto, L).
expandir([X-N | Resto], [X | L]) :-
    N > 1,
    N1 is N - 1,
    expandir([X-N1 | Resto], L).
