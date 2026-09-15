/*PERSONAJES (nombre, nivel, vida)*/
personaje('Elara', 5, 100).
personaje('Kael', 3, 80).
personaje('Rin', 7, 120).
personaje('Faust', 6, 200).
/*MISIONES (id, nombre, nivel requerido, XP)*/
mision(m1, 'Bosque de Sombras', 2, 50).
mision(m2, 'Cueva del Dragon', 5, 120).
mision(m3, 'Torre Arcana', 7, 200).
/*INVENTARIOS (nombre, objetos)*/
inventario('Elara', [espada, escudo, pocion]).
inventario('Kael', [arco, flechas]).
inventario('Rin', [varita, grimorio, pocion, amuleto]).
inventario('Faust', [hacha, jingu]).
/*REQUERIMIENTOS DE MISION (id, objetos)*/
requiere(m2, escudo). requiere(m2, pocion).
requiere(m3, grimorio). requiere(m3, pocion).
/*ARMAS (nombre, danio, elemento)*/
arma('Espada de Fenix', 130, fuego).
arma('Arco de Zefir', 110, viento).
arma('Baculo de Nidhogg', 150, oscuridad).
arma('Hacha de Jormungandr', 180, agua).

tiene('Elara', arma('Espada de Fenix', 130, fuego)).
tiene('Kael', arma('Arco de Zefir', 110, viento)).
tiene('Rin', arma('Baculo de Nidhogg', 150, oscuridad)).
tiene('Faust', arma('Hacha de Jormungandr', 180, agua)).

xp_para_subir(NivelActual, XP) :-
    XP is NivelActual * 30.

vida_restante(VidaMax, Danio, Final) :-
    Final is VidaMax - Danio.

xp_acumulada(0, 0).

xp_acumulada(N, Total) :-
    N>0,
    N1 is N - 1,
    xp_acumulada(N1, Prev),
    Total is Prev + (30 * N).

dano_acumulado(0, 0).

dano_acumulado(N, Total) :-
    N > 0,
    N1 is N - 1,
    dano_acumulado(N1, Prev),
    Total is Prev + (10 * N).

mismo_nivel(P1, P2) :-
    personaje(P1, N, _),
    personaje(P2, N, _),
    P1 \== P2.

es_balanceado(P) :-
    personaje(P, _, Vida),
    Vida =:= 100.

mas_fuerte(P1, P2) :-
    personaje(P1, N1, _),
    personaje(P2, N2, _),
    N1 > N2.

mismo_objeto(P1, P2, Obj) :-
    inventario(P1, L1), inventario(P2, L2),
    P1 \== P2,
    member(Obj, L1), member(Obj, L2).

ser(presente, tercera, singular, "es").
ser(pasado, tercera, singular, "fue").

conjugar_accion(Verbo, Tiempo, Persona, Numero, C) :-
    ( Verbo = "ser" ->
        ser(Tiempo, Persona, Numero, C)
    ; C = Verbo ).

puede_aceptar(Personaje, ID_Mision) :-
    personaje(Personaje, Nivel, _),
    mision(ID_Mision, _, Dificultad, _),
    Nivel >= Dificultad.

tiene_requerido(Personaje, Objeto) :-
    inventario(Personaje, Lista),
    member(Objeto, Lista).

fusionar_equipo(P1, P2, EquipoFusionado) :-
    inventario(P1, L1), inventario(P2, L2),
    append(L1, L2, EquipoFusionado).

generar_reporte(Personaje, MisionID, Mensaje) :-
    puede_aceptar(Personaje, MisionID),
    mision(MisionID, Nombre, _, XP),
    conjugar_accion("ser", presente, tercera, singular, F),
    atomic_list_concat(
        [Personaje, F, "capaz de completar", Nombre, "por", XP, "XP"],
        ' ', Mensaje).

