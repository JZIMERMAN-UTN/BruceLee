Artes marciales

Estamos haciendo un programa para analizar y determinar el resultado de los enfrentamientos entre peleadores de artes marciales, utilizando el paradigma funcional.

Queremos representar a los peleadores con su nombre, sus puntos de vida, su resistencia y el conjunto de los ataques que conoce. Los ataques son aquellos movimientos que el peleador puede usar contra sus oponentes, los cuales pueden ser muy variados (ver más adelante).

Modelar a los peleadores como consideres más apropiado para resolver los siguientes requerimientos. Procurá explicitar los tipos de todas las funciones que definas y aprovechar las ideas del paradigma funcional al encarar los problemas planteados, haciendo especial foco en los conceptos de orden superior, composición y aplicación parcial.

1. Implementar las siguientes operaciones sobre peleadores:

a. estaMuerto:
Un peleador está muerto si su vida es igual a 0.

b. esHabil:
Un peleador es hábil si conoce al menos 10 ataques y su resistencia es mayor a 15.

c. perderVida:
Dada una cantidad de vida a perder, hace que el peleador pierda esa cantidad de puntos de vida. En caso de que la cantidad indicada sea mayor a la vida que tiene actualmente, debería quedar con 0 puntos de vida.

2. Implementar los siguientes movimientos de forma tal que puedan formar parte de los ataques conocidos por un peleador:

a. golpe:
Reduce la vida del oponente en una cantidad igual a la intensidad del golpe dividido por la resistencia del oponente.
(Por ejemplo, un golpe de intensidad 15 haría perder 3 puntos de vida a un oponente con resistencia 5).

b. toque de la muerte:
El toque de la muerte hace que el oponente pierda toda su vida.

c. patada:
Las patadas pueden causar distintos efectos dependiendo en qué parte del cuerpo el oponente las reciba, y además siempre hacen que disminuya en un punto la resistencia del oponente.

Respecto a cuál es el efecto adicional dependiendo de la parte del cuerpo que recibe la patada:

Una patada en el pecho hace que un oponente vivo pierda 10 puntos de vida, pero reanima el corazón de un oponente muerto, haciéndole ganar 1 punto de vida.
Una patada en la carita hace que cualquier oponente pierda la mitad de la vida que le queda.
Una patada en la nuca hace que el oponente olvide su primer ataque.
Una patada en cualquier otra parte del cuerpo no produce efectos adicionales.

d. triple ataque:
Este movimiento consiste en realizar un movimiento particular en secuencia, 3 veces. Por ejemplo, podría servir para dar 3 golpes de intensidad 10, uno tras otro, como parte de un mismo ataque.