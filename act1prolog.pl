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
arma('Hacha de la Tormenta', 180, agua).

tiene('Elara', arma('Espada de Fenix', 130, fuego)).
tiene('Kael', arma('Arco de Zefir', 110, viento)).
tiene('Rin', arma('Baculo de Nidhogg', 150, oscuridad)).
tiene('Faust', arma('Hacha de la Tormenta', 180, agua)).
