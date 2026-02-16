% 1a
multN_i(L1,N,L2):-
    multN_i(L1,N,L2,[]).

multN_i([],_,L2,L2).
multN_i([H|T],N,L2,Ac):-
    H1 is H * N,
    append(Ac,[H1],Ac1),
    multN_i(T,N,L2,Ac1).

% 1b
multN_r([],_,[]).
multN_r([H|T],N,[H1|ResT]):-
    H1 is H * N,
    multN_r(T,N,ResT).

% 1c
multN_Elem(X, Y, Z):-
    Z is X * Y.
multN_f(L1, N, L2):-
    maplist(multN_Elem(N), L1, L2).
    
% 2a
duplicaElem_i(L1,L2):-
    duplicaElem_i(L1,L2,[]).
duplicaElem_i([],L2,L2).
duplicaElem_i([H|T],L2,Ac):-
    append(Ac,[H,H],Ac1),
    duplicaElem_i(T,L2,Ac1).

% 2b
duplicaElem_r([],[]).
duplicaElem_r([H|T],[H,H|ResT]):-
    duplicaElem_r(T,ResT).

% 3a
insereOrd(E,[],[E]).
insereOrd(E,[H|T],[H|ResT]):-
    E >= H,
    !,
    insereOrd(E, T, ResT).
insereOrd(E,[H|T],[E,H|T]):-
    E < H.

% 3b
menor_ou_igual(E, N):-
    N =< E.
maior(E, N):-
    N > E.

insereOrd_f(E, L, Res):-
    include(menor_ou_igual(E), L, L_menores),
    include(maior(E), L, L_maiores),
    append(L_menores, [E], L_menores_e_iguais),
    append(L_menores_e_iguais, L_maiores, Res).

% 4
compMaiorLista(L, C):-
    compMaiorLista(L, 0, C).
compMaiorLista([], Max, Max).
compMaiorLista([H|T], Max, C):-
    length(H, Len),
    Len > Max,
    compMaiorLista(T, Len, C).
compMaiorLista([H|T], Max, C):-
    length(H, Len),
    Len =< Max,
    compMaiorLista(T, Max, C).

% Ana Cardoso 14.3a
somalista_r([], 0).
somalista_r([H|T], S):-
    somalista_r(T, S1),
    S is S1 + H.

% Ana Cardoso 14.3b
somalista_i(L, S):-
    somalista_i(L, 0, S).

somalista_i([], S, S).
somalista_i([H|T], Acc, S):-
    Acc1 is H + Acc,
    somalista_i(T, Acc1, S).

% Ana Cardoso 14.4
remove(L, X, Res):-
    remove(L, X, [], Res).

remove([], _, Acc, Acc).
remove([H|T], X, Acc, Res):-
    (H == X ->
        Acc1 = Acc
    ;
        append(Acc, [H], Acc1)
    ),
    remove(T, X, Acc1, Res).

% 5
numOcc([], _, 0).
numOcc([H|T], E, N):-
    numOcc(T, E, N1),
    (H = E ->
        N is N1 + 1
    ;
        N = N1
    ).

% 6
substituiMaioresN(_, _, [], []).
substituiMaioresN(N, Subst, [H|T], [A|L]):-
    substituiMaioresN(N, Subst, T, L),
    (N < H ->
        A = Subst
    ;
        A = H
    ).

% 6 funcionais

sub_maior(Subst, N, El, Final):-
    (El > N ->
        Final = Subst
    ;
        Final = El
    ).

substituiMaioresN_f(N, Subst, L, Res):-
    maplist(sub_maior(Subst, N), L, Res).

% 7
naoMembro(_, []):-
    !,
    \+ fail.
naoMembro(El, [H|_]):-
    El == H,
    !,
    fail.
naoMembro(El, [_|T]):-
    naoMembro(El, T).

% 7 melhor

naoMembro_1(_, []).
naoMembro_1(El, [H|T]) :-
    El \== H,
    naoMembro_1(El, T).

% 8
repete_el(_, 0, []):-
    !.
repete_el(El, N, L):-
    N > 0,
    repete_el(El, 1, N, [], L).

repete_el(El, Min, Max, Acc, L):-
    Min =< Max,
    !,
    append(Acc, [El], Acc1),
    Min_mais_1 is Min + 1,
    repete_el(El, Min_mais_1, Max, Acc1, L).
repete_el(_, Min, Max, Acc, Acc):-
    Min > Max,
    !.

% 8 melhor
repete_el_1(El, N, L):-
    length(L, N),
    maplist(=(El), L).

%%
repete_el_2(El, N, L):-
    length(L, N),
    maplist(igual_El(El), L).

igual_El(El, X):-
    X = El.
%%

%%%%%%%%%%%%%%%%%%% Aritmetica

% 1b
somaDigitos_i(N, S):-    
    somaDigitos_i(N, 0, S).

somaDigitos_i(0, S, S):- !.
somaDigitos_i(N, Acc, S):-
    Dig is N mod 10,
    Res is N // 10,
    Acc1 is Acc + Dig,
    somaDigitos_i(Res, Acc1, S).

% 1a
somaDigitos_r(0, 0):- !.
somaDigitos_r(N, S):-
    Dig is N mod 10,
    Res is N // 10,
    somaDigitos_r(Res, S1),
    S is S1 + Dig.

% 2
inverte_i(N, Inv):-
    inverte_i(N, 0, Inv).

inverte_i(0, Inv, Inv):- !.
inverte_i(N, Acc, Inv):-
    Dig is N mod 10,
    Res is N // 10,
    Acc1 is Acc * 10 + Dig,
    inverte_i(Res, Acc1, Inv).

%%%%%%%%%%%%%%%%%%%% Functores

% 1
par(N):-
    N mod 2 =:= 0.

todos(_, []).
todos(Pred, [X|Xs]):-
    Goal =.. [Pred, X],
    call(Goal),
    todos(Pred, Xs).

todos_eu(Pred, L):-
    include(Pred, L, L_Pred),
    L == L_Pred.

% 2
algum_eu(Pred, L):-
    include(Pred, L, L_Pred),
    length(L_Pred, N_Pred),
    N_Pred > 0.

algum(Pred, [H|_]):-
    Verificacao =.. [Pred, H],
    call(Verificacao).
algum(Pred, [_|T]):-
    algum(Pred, T).

% 3
quantos_eu(Pred, L, N):-
    include(Pred, L, L_Pred),
    length(L_Pred, N).


quantos(Pred, L, N):-
    quantos(Pred, L, 0, N).

quantos(_, [], N, N).
quantos(Pred, [H|T], Acc, N):-
    Verificacao =.. [Pred, H],
    call(Verificacao),
    !,
    Acc1 is Acc + 1,
    quantos(Pred, T, Acc1, N).
quantos(Pred, [_|T], Acc, N):-
    quantos(Pred, T, Acc, N).

% 4
filtra_inc_eu(L, Pred, L_Res):-
    include(Pred, L, L_Res).


filtra_inc(L, Pred, L_Res):-
    filtra_inc(L, Pred, [], L_Res).

filtra_inc([], _, L_Res, L_Res).
filtra_inc([H|T], Pred, Acc, L_Res):-
    Verificacao =.. [Pred, H],
    (call(Verificacao) ->
        append(Acc, [H], Acc1),
        filtra_inc(T, Pred, Acc1, L_Res)
    ;
        filtra_inc(T, Pred, Acc, L_Res)
    ).

% Maria dos Remedios

% 7.3.13
triangular(N):-
    N > 0,
    triangular(1, 1, N).

triangular(N, _, N):- !.
triangular(Acc, Mult, N):-
    Acc < N,
    Mult1 is Mult + 1,
    Acc1 is Acc + Mult1,
    triangular(Acc1, Mult1, N).

% 7.3.14
digitos_pares(0):- !.
digitos_pares(N):-
    Dig is N mod 10,
    N1 is N // 10,
    Dig mod 2 =:= 0,
    digitos_pares(N1).

% 7.3.15
pares(N, Res):-
    pares(N, 0, 0, Res).

pares(0, Res, _, Res):- !.
pares(N, Acc, Mult, Res):-
    Dig is N mod 10,
    N1 is N // 10,
    (Dig mod 2 =:= 0 ->
        Acc1 is Dig * (10 ** Mult) + Acc,
        Mult1 is Mult + 1
    ;
        Acc1 = Acc,
        Mult1 = Mult
    ),
    pares(N1, Acc1, Mult1, Res).

% 7.3.16b
soma_quadrados_i(N, S):-
    soma_quadrados_i(N, 0, S).

soma_quadrados_i(0, S, S):- !.
soma_quadrados_i(N, Acc, S):-
    Acc1 is Acc + N ** 2,
    N1 is N - 1,
    soma_quadrados_i(N1, Acc1, S).

% 7.3.16a
soma_quadrados_r(0, 0):- !.
soma_quadrados_r(N, S):-
    N1 is N - 1,
    soma_quadrados_r(N1, S1),
    S is S1 + N ** 2.

% 7.4.3
escreve_digitos(0):- !.
escreve_digitos(N):-
    Dig is N mod 10,
    N1 is N // 10,
    writeln(Dig),
    escreve_digitos(N1).

% 7.4.4
escreve_N(0, _):- !.
escreve_N(N, Car):-
    write(Car),
    N1 is N - 1,
    escreve_N(N1, Car).

% 7.6.12b
produto_i(L, Prod):-
    produto_i(L, 1, Prod).

produto_i([], Prod, Prod):- !.
produto_i([H|T], Acc, Prod):-
    Acc1 is Acc * H,
    produto_i(T, Acc1, Prod).

% 7.6.12a
produto_r([], 1):- !.
produto_r([H|T], Prod):-
    produto_r(T, Prod1),
    Prod is Prod1 * H.

% sl
diferente(_, []).
diferente(X, [H|T]):-
    (X == H ->
        fail
    ;
        diferente(X, T)
    ).


diferenca_i(L, L1, L2):-
    diferenca_i(L, L1, [], L2).

diferenca_i([], _, L2, L2).
diferenca_i([H|T], L1, Acc, L2):-
    (diferente(H, L1) ->
        append(Acc, [H], Acc1)
    ;
        Acc1 = Acc
    ),
    diferenca_i(T, L1, Acc1, L2).


diferenca_r([], _, []).
diferenca_r([H|T], L1, [H|L2]):-
    diferente(H, L1),
    !,
    diferenca_r(T, L1, L2).
diferenca_r([H|T], L1, L2):-
    \+ diferente(H, L1),
    diferenca_r(T, L1, L2).

% Repescagem 24/25
% Ficha 3
% 2
conta(L, N1, N2):-
    conta(L, 0, 0, N1, N2).

conta([], Acc1, N2, N1, N2):-
    (Acc1 = 0 ->
        fail
    ;
        N1 = Acc1
    ).
conta([H|T], Acc1, Acc2, N1, N2):-
    (var(H) ->
        Acc11 is Acc1 + 1,
        Acc22 = Acc2
    ;
        (H >= 5 ->
            Acc22 is Acc2 + 1,
            Acc11 = Acc1
        ;
            Acc22 = Acc2,
            Acc11 = Acc1
        )
    ),
    conta(T, Acc11, Acc22, N1, N2).

% Ficha 4
% 2
xpto(L, S):-
    xpto(L, 0, S).

xpto([], S, S).
xpto([H|T], Acc, S):-
    (nonvar(H), H mod 3 =:= 0 ->
        Acc1 is Acc + 1
    ;
        Acc1 = Acc
    ),
    (nonvar(H), H mod 2 =:= 0 ->
        Acc2 is Acc1 + 1
    ;
        Acc2 = Acc1
    ),
    (var(H) ->
        Acc3 is Acc2 + 1
    ;
        Acc3 = Acc2
    ),
    xpto(T, Acc3, S).

% Ficha 6
% 1
paresLista(_, []).
paresLista(L, [H|T]):-
    nth1(H, L, Par),
    Par mod 2 =:= 0,
    paresLista(L, T).

% Repescagens 23/24
% Ficha 5
% 1
numPred(L, Pred, Num):-
    findall(Functor, (member(Functor, L), functor(Functor, Pred, _)), L_Preds),
    length(L_Preds, Num).

% Repescagens 21/22
% Ficha 5
% 2
posicoes_pred(L, Pred, Pos):-
    findall(Posicoes, (member(N, L), functor(N, Pred, _), nth1(Posicoes, L, N)), Pos).

% Repescagens 23/24
% Ficha 4
% 2
xpto1([], 0).
xpto1([H|T], N):-
    var(H),
    !,
    xpto1(T, N1),
    N is N1 + 1.
xpto1([H|T], N):-
    H mod 3 =:= 0,
    !,
    xpto1(T, N1),
    N is N1 + H.
xpto1([_|T], N):-
    xpto1(T, N).

xpto1_i(L, N):-
    xpto1_i(L, 0, N).

xpto1_i([], N, N).
xpto1_i([H|T], Acc, N):-
    (var(H) ->
        Acc1 is Acc + 1
    ;
        (H mod 3 =:= 0 ->
            Acc1 is Acc + H
        ;
            Acc1 = Acc
        )
    ),
    xpto1_i(T, Acc1, N).

% Map 2
intercala_r([], E, [E]):- !.
intercala_r(L, E, L2):-
    length(L, Len),
    (Len = 1 ->
        L = [H|T],
        intercala_r(T, E, L3),
        L2 = [H|L3]
    ;
        L = [H|T],
        intercala_r(T, E, L3),
        L2 = [H,E|L3]
    ).


intercala_i(L, E, L2):-
    intercala_i(L, [], E, L2).

intercala_i([], Acc, E, L2):-
    append(Acc, [E], L2),
    !.
intercala_i(L, Acc, E, L2):-
    length(L, Len),
    (Len = 1 ->
        L = [H|T],
        append(Acc, [H], Acc1)
    ;
        L = [H|T],
        append(Acc, [H,E], Acc1)
    ),
    intercala_i(T, Acc1, E, L2).


teste([],E,[E]):-!.
teste(L1,E,L2):-
    teste(L1,E,L2,0).

teste([],_,[],0):-!.
teste([H|T],E,[H|Resto],0):-
    teste(T,E,Resto,1).
teste(L2,E,[E|Resto],1):-
    teste(L2,E,Resto,0).