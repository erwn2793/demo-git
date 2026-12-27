# Guion de clase: ramas, release, feature, conflicto y PR

Este repo ya tiene la historia montada. En clase se recorre, se compara y se explica. El conflicto se abre al final, porque un merge a medias no deja cambiar de rama.

Comando útil durante toda la clase:

```bash
git log --oneline --graph --all --decorate
```

---

## 0. Punto de partida

```bash
git status
git branch -vv
git log --oneline --graph --all --decorate
```

Qué decir:

- Un **commit** es una foto del proyecto.
- Una **rama** es un puntero a un commit. Crear una rama es barato: no copia archivos, solo crea otro nombre.
- `HEAD` indica en qué rama estás ahora.

Estado esperado al empezar: estás en `develop`, el árbol de trabajo está limpio y el tag `antes-conflicto` marca este punto.

---

## 1. Qué es una rama

```bash
git branch
git switch main
cat carta.txt
git switch develop
cat carta.txt
```

Qué decir:

- `main` es la versión publicada (`1.1.0`).
- `develop` es donde se integra el trabajo.
- El mismo proyecto puede tener contenidos distintos según la rama.

Para ver la diferencia:

```bash
git diff main develop -- carta.txt
```

---

## 2. Feature: trabajo aislado

Una feature nace desde `develop`, vive aparte y vuelve a `develop` cuando está lista.

```bash
git log --oneline --graph --decorate develop feature/horario
git show feature/horario:carta.txt
git diff develop feature/horario -- carta.txt
```

Qué decir:

- `feature/horario` ya se integró en `develop`.
- El merge limpio ocurrió porque nadie más tocó las mismas líneas.
- Convención de nombre: `feature/lo-que-hace`.

Si quieres repetir el gesto de crear una feature (opcional, no hace falta para el resto del guion):

```bash
git switch develop
git switch -c feature/ejemplo
# editar carta.txt, commit, y luego volver
git switch develop
```

---

## 3. Release: preparar y publicar una versión

```bash
git log --oneline --graph --decorate main develop release/1.1.0
git show v1.0.0:carta.txt
git show v1.1.0:carta.txt
```

Qué decir:

- `release/1.1.0` salió de `develop` cuando el horario ya estaba integrado.
- En la release solo se estabiliza: aquí, subir la versión a `1.1.0`.
- Esa release se mergea a `main` y se etiqueta `v1.1.0`.
- Después se mergea de vuelta a `develop`, para que `develop` no se quede atrás.

Tags:

```bash
git tag
git show v1.1.0 --no-patch
```

---

## 4. Pull Request

Un Pull Request pide integrar una rama en otra y deja espacio para revisar el cambio.

Rama lista:

```bash
git switch feature/contacto
git log --oneline develop..feature/contacto
git diff develop feature/contacto -- carta.txt
git switch develop
```

Qué decir:

- `feature/contacto` ya tiene el commit, pero `develop` todavía no.
- El PR apunta de `feature/contacto` hacia `develop`.
- En GitHub se ve el diff, se comenta y, si está bien, se mergea.
- El merge del PR es el mismo concepto que `git merge`: entra el historial de la feature a la rama destino.

Si el remoto de GitHub está disponible:

```bash
git remote -v
gh pr list
gh pr view --web
```

En local, el mismo pedido se puede mostrar así:

```bash
git log --oneline --graph --decorate develop feature/contacto
```

---

## 5. Conflicto

Un conflicto aparece cuando dos historias cambian la misma línea y Git no puede elegir solo.

Antes de abrirlo, muestra las dos features:

```bash
git switch feature/menu-ana
cat carta.txt
git switch feature/menu-luis
cat carta.txt
git switch develop
git diff feature/menu-ana feature/menu-luis -- carta.txt
```

Las dos cambiaron `Menú del día`. Ahora abre el conflicto:

```bash
./abrir-conflicto.sh
```

Qué vas a ver:

- Git integra primero `feature/menu-luis` en `develop` (merge limpio).
- Luego intenta integrar `feature/menu-ana` y se detiene.
- `git status` marca `both modified: carta.txt`.
- En `carta.txt` aparecen los marcadores:

```text
<<<<<<< HEAD
Menú del día: café, pan y fruta
=======
Menú del día: café, pan y jugo
>>>>>>> feature/menu-ana
```

Cómo leerlos:

- `HEAD` es lo que ya estaba en `develop` (la versión de Luis).
- Debajo de `=======` está lo que llega desde `feature/menu-ana`.
- Resolver es editar el archivo, dejar el texto final y borrar los marcadores.

Resolución de ejemplo (elige un menú o combina los dos):

```bash
# editar carta.txt a mano y dejar, por ejemplo:
# Menú del día: café, pan, fruta y jugo
git add carta.txt
git commit -m "merge: resolver conflicto del menu del dia"
git status
git log --oneline --graph --decorate -8
```

Si quieres cortar la demo sin resolver:

```bash
git merge --abort
```

---

## 6. Cierre

```bash
./restaurar-clase.sh
git log --oneline --graph --all --decorate
```

Ideas para cerrar:

- Rama = línea de trabajo.
- Feature = cambio aislado.
- Release = versión que se publica.
- Conflicto = dos cambios incompatibles en el mismo sitio.
- PR = pedir que revisen e integren una rama.
