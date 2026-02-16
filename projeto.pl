:- encoding(utf8).
% 118345 Miguel Lobato
:- style_check(-discontiguous).
:- set_prolog_flag(answer_white_options, [max_depth(0)]).
:- ['codigoAuxiliar.pl'].
:- ['bd_estudantes.pl'].
:- ['listas_palavras.pl'].

/*
media(Lista, Media)

Media é a média aritmética dos valores da lista Lista, 
arredondada para duas casas decimais. 
*/
media(Lista, Media):-
    length(Lista, Len),
    (Len = 0 ->                     % Se a lista for vazia a média é automaticamente 0.
        Media = 0
    ;
        sum_list(Lista, Soma),
        Media1 is Soma / Len,
        arredonda(Media1, Media)    % Arredonda para 2 casas decimais.
    ).


/*
mediaNotasPorIdade(IdadeMin, IdadeMax, Media)

Media é a média aritmética das notas de exame dos estudantes com idades 
superiores a IdadeMin e iguais ou inferiores a IdadeMax.
*/
mediaNotasPorIdade(IdadeMin, IdadeMax, Media):-
    findall(Nota,           % Encontra todas as notas de exame para estudantes com
        (                   % idades maiores que IdadeMIn e menores ou iguais a IdadeMax.
            exame(Id, Nota),
            estudante(Id, Idade, _),
            Idade > IdadeMin,
            Idade =< IdadeMax
        ),
        ListaNotas),
    media(ListaNotas, Media).       % Média com as notas de exame encontradas.


/*
freqPorGenero(Genero, MediaFreq)

MediaFreq é a média aritmética dos valores da frequência das aulas
dos alunos do género Genero.
*/
freqPorGenero(Genero, MediaFreq):-
    findall(Freq,          % Encontra a frequência das aulas dos alunos do género Genero.
        (
            atividade(Id, _, _, Freq),
            estudante(Id, _, Genero)
        ),
        ListaFreq),
    media(ListaFreq, MediaFreq).


/*
alertaSaude(HorasSono, Exercicio, SaudeMental, ListaAlunos)

ListaAlunos é a lista ordenada de todos os alunos com qualidade de alimentação fraca,
que dormem menos de HorasSono horas, com uma pontuação de exercício físico abaixo de
Exercício e uma pontuação relativa à saúde mental abaixo de SaudeMental.
*/
alertaSaude(HorasSono, Exercicio, SaudeMental, ListaAlunos):-
    findall(Id,             % Encontra os Id dos alunos que respeitam todas as condições.
        (
            saude(Id, HorasSono_aluno, 'fraca', Exercicio_aluno, SaudeMental_aluno),
            HorasSono_aluno < HorasSono,
            Exercicio_aluno < Exercicio,
            SaudeMental_aluno < SaudeMental
        ),
        ListaAlunos).


/*
probEcraNotasAltas(HorasEcra, Nota, Prob)

Prob é a probabilidade de um aluno ter uma nota de exame superior a Nota,
sabendo que passa mais de HorasEcra horas à frente de um ecrã.
*/
probEcraNotasAltas(HorasEcra, Nota, Prob):-
    findall(Id,         % Encontra os Id de todos os alunos com notas de exame superiores
        (               % a Nota e horas à frente de um ecrã superiores a HorasEcra.
            exame(Id, Nota_aluno),
            atividade(Id, _, HorasEcra_aluno, _),
            Nota_aluno > Nota,
            HorasEcra_aluno > HorasEcra
        ),
        Lista_A_e_B),
    findall(Id,         % Encontra os Id de todos os alunos com notas de exame
        (               % superiores a Nota.
            atividade(Id, _, HorasEcra_aluno, _),
            HorasEcra_aluno > HorasEcra
        ),
        Lista_B),
    length(Lista_A_e_B, Len_A_e_B),
    length(Lista_B, Len_B),
    (Len_B = 0 ->
        Prob = 0
    ;
        Prob1 is Len_A_e_B / Len_B,     % Fórmula da probabilidade condicionada.
        arredonda(Prob1, Prob)
    ).


/*
subtraiValorDeLista(Lista, Valor, Resultado)

Resultado é uma lista com a subtração de todos os valores da Lista por Valor.
*/
subtraiValor(Valor, X, Resultado):-
    Resultado is X - Valor.

subtraiValorDeLista(Lista, Valor, Resultado):-
    maplist(subtraiValor(Valor), Lista, Resultado).


/*
somaQuadrados(Lista, Resultado)

Resultado é a soma dos quadrados de todos os elementos da Lista.
*/
quadrado(X, Resultado):-
    Resultado is X ** 2.

somaQuadrados(Lista, Resultado):-
    maplist(quadrado, Lista, Lista_Quadrados),
    sum_list(Lista_Quadrados, Resultado).


/*
produtoEscalar(Lista1, Lista2, Resultado)

Resultado é o produto escalar entre os valores das listas Lista1 e Lista2.
*/
multiplicacao(X, Y, Resultado):-
    Resultado is X * Y.

produtoEscalar(Lista1, Lista2, Resultado):-
    length(Lista1, Len1),
    length(Lista2, Len2),
    (Len1 = Len2 ->     % Se o tamanho das listas for diferente devolve false.
        maplist(multiplicacao, Lista1, Lista2, MultListas),
        sum_list(MultListas, Resultado)
    ).


/*
correlacao(Lista1, Lista2, Resultado)

Resultado é o coeficiente de correlação entre os valores das listas Lista1 e
Lista2, de acordo com a fórmula do Coeficiente de Correlação de Pearson.
*/
correlacao(Lista1, Lista2, Resultado):-
    media(Lista1, MediaX),
    media(Lista2, MediaY),
    subtraiValorDeLista(Lista1, MediaX, Lista1_MediaX),   % Subtrai a MediaX da Lista1.
    subtraiValorDeLista(Lista2, MediaY, Lista2_MediaY),   % Subtrai a MediaY da Lista2.
    produtoEscalar(Lista1_MediaX, Lista2_MediaY, Numerador),
    somaQuadrados(Lista1_MediaX, DenomimadorX),
    somaQuadrados(Lista2_MediaY, DenominadorY),
    Denominador is sqrt(DenomimadorX) * sqrt(DenominadorY),
    Resultado1 is Numerador / Denominador,  % Coeficiente de Correlação de Pearson.
    arredonda(Resultado1, Resultado).


/*
tamanho(Palav, Len)

Len é o tamanho (número de letras) da palavra Palav.
*/
tamanho(Palav, Len):-
    string_chars(Palav, Palav_L),
    length(Palav_L, Len).


/*
verificaECalcula(Palav1, Palav2, Carac1, Carac2)

A função verifica se as palavras Palav1 e Palav2 têm o mesmo tamanho e, se sim,
devolve duas listas, Carac1 e Carac2, com os caracteres das palavras como elementos.
*/
verificaECalcula(Palav1, Palav2, Carac1, Carac2):-
    tamanho(Palav1, Len1),
    tamanho(Palav2, Len2),
    (Len1 = Len2 ->         % Se o tamanho das palavras for diferente devolve false.
        string_chars(Palav1, Carac1),
        string_chars(Palav2, Carac2)
    ).


/*
quantasN(Id, N, N_Palav)

N_Palav é o número de palavras de tamanho N da lista identificada por Id.
*/
quantasN(Id, N, N_Palav):-
    findall(Palav,          % Encontra todas as palavras na lista de tamanho N.
        (
            lista_palavras(Id, PalavId_L),
            member(Palav, PalavId_L),
            tamanho(Palav, N)
        ),
        PalavN_L),
    length(PalavN_L, N_Palav).


/*
quantasC(Id, C, N_Palav)

C_Palav o número de palavras começadas pela letra C da
lista identificada por Id.
*/
quantasC(Id, C, C_Palav):-
    findall(Palav,          % Encontra todas as palavras na lista começadas pela letra C.
        (
            lista_palavras(Id, PalavId_L),
            member(Palav, PalavId_L),
            string_chars(Palav, [C|_])
        ),
        PalavC_L),
    length(PalavC_L, C_Palav).


/*
apagaElemento(Elemento, Lista1, Lista2)

Lista2 é a lista que resulta de eliminar a primeira ocurrência do
elemento Elemento da lista Lista1.
*/
apagaElemento(_, [], []).
apagaElemento(N, [N|T], T):- !.     % Acaba se o elemento da lista for igual a Elemento.
apagaElemento(N, [H|T1], [H|T2]):-
    apagaElemento(N, T1, T2).


/*
posicoesPalavra(Palav, Pos)

Pos é a lista ordenada de pares dos caracteres da palavra Palav e
a sua posição na palavra.
*/
posicoesPalavra(Palav, Pos):-
    string_chars(Palav, Palav_L),
    posicoesPalavra(Palav_L, 1, [], Pos).

posicoesPalavra([H|T], Ord, Acc, Pos):-
    append(Acc, [(H, Ord)], Acc1),
    Ord1 is Ord + 1,        % Incrementa o acumulador para seguir a ordem do carácter.
    posicoesPalavra(T, Ord1, Acc1, Pos).
posicoesPalavra([], _, Acc, Pos):-
    sort(Acc, Pos).         % Ordena a lista.


/*
pista1(Palav1, Palav2, Pista)

Pista é uma lista composta por 2 ou 0. Se as palavras Palav1 e Palav2 tiverem
o mesmo carácter em posições iguais, o valor nessa posição é 2, caso contrário, o valor
é 0. A função falha se as palavras não tiverem o mesmo tamanho.
*/
pista1_aux(H1, H2, Res):-
    (H1 = H2 ->         % Se os caracteres forem iguais o valor é 2.
        Res = 2
    ;
        Res = 0         % Se os caracteres forem diferentes o valor é 0.
    ).

pista1(Palav1, Palav2, Pista):-
    verificaECalcula(Palav1, Palav2, Palav1_L, Palav2_L),
    maplist(pista1_aux, Palav1_L, Palav2_L, Pista).


/*
pista2(Palavra1, Palavra2, Pista)

Pista é uma lista composta por 2, 1 ou 0. Se as palavras Palav1 e Palav2 tiverem
o mesmo carácter em posições iguais, o valor nessa posição é 2. Se, na mesma posição,
os caracteres forem diferentes mas o carácter da Palav2 existir algures na Palav1,
o valor nessa posição é 1. No caso de nenhum dos casos anteriores se aplicar, o valor
nessa posição é 0. A função falha se as palavras não tiverem o mesmo tamanho.
*/
pista2_aux(Palav1_L, H1, H2, Res):-
    (H1 = H2 ->                     % Se os caracteres forem iguais o valor é 2.
        Res = 2
    ;                               % Se os caracteres forem diferentes verifica se
        (member(H2, Palav1_L) ->    % o carácter pertence à Palav1.
            Res = 1
        ;
            Res = 0
        )
    ).

pista2(Palav1, Palav2, Pista):-
    verificaECalcula(Palav1, Palav2, Palav1_L, Palav2_L),
    maplist(pista2_aux(Palav1_L), Palav1_L, Palav2_L, Pista).


/*
Função auxiliar para a pista3:

letras_nao_iguais(Lista1, Lista2, Let_nao_iguais)

Let_nao_iguais é uma lista com todos os caracteres da Lista1 em posições diferentes
dos caracteres da Lista2. A função falha se as palavras não tiverem o mesmo tamanho.
*/
letras_nao_iguais([], [], []).
letras_nao_iguais([H|T1], [H|T2], Let_nao_iguais):- % Discarta os caracteres iguais.
    !,
    letras_nao_iguais(T1, T2, Let_nao_iguais).
letras_nao_iguais([H1|T1], [_|T2], [H1|Let_nao_iguais]):-
    letras_nao_iguais(T1, T2, Let_nao_iguais).      % Adiciona os caracteres diferentes.


/*
pista3(Palavra1, Palavra2, Pista)

Pista uma lista composta por 2, 1 ou 0. Se as palavras Palav1 e Palav2 tiverem
o mesmo carácter em posições iguais, o valor nessa posição é 2. Se, na mesma posição,
os caracteres forem diferentes mas o carácter da Palav2 existir algures na Palav1,
o valor nessa posição é 1, no entanto, se na Palav1 existirem N ocorrências deste
carácter, o valor na posição vai ser 1 apenas para as N primeiras ocorrências deste
carácter em posições erradas na Palav2, tendo valor 0 nas restantes. No caso de nenhum 
dos casos anteriores se aplicar, o valor é 0. A função falha se as palavras não tiverem
o mesmo tamanho.
*/
pista3(Palav1, Palav2, Pista):-
    verificaECalcula(Palav1, Palav2, Palav1_L, Palav2_L),
    letras_nao_iguais(Palav1_L, Palav2_L, Let_Palav1_L),
    pista3(Palav1_L, Palav2_L, Let_Palav1_L, [], Pista).

pista3([], [], _, Pista, Pista).
pista3([H1|T1], [H2|T2], Let_L, Acc, Pista):-
    (H1 = H2 ->                 % Se os caracteres forem iguais o valor é 2.
        append(Acc, [2], Acc1),
        pista3(T1, T2, Let_L, Acc1, Pista)
    ;                           % Se os caracteres forem diferentes verifica se o
        (member(H2, Let_L) ->   % carácter pertence  à lista com os caracteres da Palav1.
            apagaElemento(H2, Let_L, Let_L1),  % Apaga da lista para não haver repetidos.
            append(Acc, [1], Acc1),
            pista3(T1, T2, Let_L1, Acc1, Pista)
        ;
            append(Acc, [0], Acc1),
            pista3(T1, T2, Let_L, Acc1, Pista)
        )
    ).


/*
Função auxiliar para a maratonaFilmes:

verificaRestricao(Restricao, Programa)

A função recebe uma restrição Restricao e uma permutação da lista de filmes Programa
e verifica se o Programa respeita a Restricao.

Lista de restrições:
-terror(Filme): o filme Filme só pode ser visto depois das 20 horas.
-soPode(Filme, Sessao): o filme Filme só pode ser visto na sessão Sessao.
-nunca(Filme, Sessao): o filme Filme não pode ser visto na sessão Sessao.
-seguido(Filme1, Filme2): o filme Filme2 só pode ser visto, no mesmo dia, na sessão
a seguir ao filme Filme1.
-naoSeguido(Filme1, Filme2): os filmes Filme1 e Filme2 não podem ser vistos, no mesmo
dia, em sessões consecutivas.
-antes(Filme1, Filme2): o filme Filme1 só pode ser visto numa sessão anterior ao 
filme Filme2.
*/
verificaRestricao(Restricao, Programa):-
    (Restricao = terror(Filme) ->       % O Filme só pode ser visto depois das 20 horas.
        (
            nth1(3, Programa, Filme);
            nth1(4, Programa, Filme);
            nth1(7, Programa, Filme)
        )
    ;
    Restricao = soPode(Filme, Sessao) ->
        nth1(Sessao, Programa, Filme)   % O Filme tem de ser visto em Sessao.
    ;
    Restricao = nunca(Filme, Sessao) ->
        nth1(Pos, Programa, Filme),
        Pos \= Sessao           % O Filme não pode ser visto em Sessao.
    ;
    Restricao = seguido(Filme1, Filme2) ->
        nth1(Pos1, Programa, Filme1),
        nth1(Pos2, Programa, Filme2),
        Pos2 is Pos1 + 1,
        Pos1 \= 4   % Se estiver na sessão 4 não é possível ver o Filme2 no mesmo dia.
    ;
    Restricao = naoSeguido(Filme1, Filme2) ->
        (
            nth1(Sessao1, Programa, Filme1),
            nth1(Sessao2, Programa, Filme2),
            (Sessao1 = 4 ->     % O Filme2 pode ser visto na sessão 5.
                Sessao2 \= 3
            ;
            Sessao1 = 5 ->      % O Filme2 pode ser visto na sessão 4.
                Sessao2 \= 6
            ;
                Sessao2 =\= Sessao1 + 1,
                Sessao2 =\= Sessao1 - 1
            )
        )
    ;
    Restricao = antes(Filme1, Filme2) ->
        nth1(Pos1, Programa, Filme1),
        nth1(Pos2, Programa, Filme2),
        Pos1 < Pos2         % O Filme1 tem de ser visto numa sessão anterior ao Filme2.
    ).


/*
Função auxiliar para a maratonaFilmes:

verificaTodasRestricoes(Restricoes, Programa)

A função recebe uma lista com todas as restrições da maratona Restricoes e uma permutação
da lista de filmes a serem vistos Programa e verifica se o Programa respeita todas as
restrições individualmente, com recurso ao verificaRestricao.
*/
verificaTodasRestricoes([], _).     % Só acaba se Programa respeitar todas as restrições.
verificaTodasRestricoes([Restricao|T], Programa):-
    verificaRestricao(Restricao, Programa),
    verificaTodasRestricoes(T, Programa).


/*
Função auxiliar para a maratonaFilmes:

preencherEmpty(NFilmes, ListaFilmes, Ordem)

Ordem é uma lista com todos os filmes a serem vistos na maratona. Se a
ListaFilmes tiver menos de 7 elementos, preenche a lista com "empty", até ter 7
elementos. Se a ListaFilmes já tiver 7 elementos devolve a lista sem alterações.
*/
preencherEmpty(NFilmes, ListaFilmes, Ordem):-
    (NFilmes < 7 ->                             % Adicionar "empty" até ter 7 elementos.
        append(ListaFilmes, [empty], ListaFilmes1),
        length(ListaFilmes1, NFilmes1),
        preencherEmpty(NFilmes1, ListaFilmes1, Ordem)
    ;
        Ordem = ListaFilmes
    ).


/*
maratonaFilmes(ListaFilmes, Restricoes, Programacao)

A função recebe uma lista com os filmes a serem vistos na maratona ListaFilmes e uma
lista com todas as restrições da maratona Restricoes. Se a ListaFilmes tiver menos de 7
elementos, é preenchida com "empty" até ter 7 elementos. Programacao é uma lista com
todas as permutações de ordens dos filmes de ListaFilmes que respeitam as Restricoes.
*/
maratonaFilmes(ListaFilmes, Restricoes, Programacao):-
    length(ListaFilmes, NFilmes),
    preencherEmpty(NFilmes, ListaFilmes, Ordem),    % Preenche com "empty".
    findall(Programa,               % Encontra todas as permutações com as ordens dos
        (                           % filmes que respeitam todas as restrições.
            permutation(Ordem, Programa),
            verificaTodasRestricoes(Restricoes, Programa)
        ),
        Programa_dups),
    sort(Programa_dups, Programacao).   % Ordena as permutações e remove as repetidas.