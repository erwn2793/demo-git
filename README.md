# Cafetería Escuela Global

Proyecto mínimo para explicar Git en clase: ramas, feature, release, conflicto y Pull Request.

El archivo que se mueve en la historia es `carta.txt`. Ahí se ve cada cambio con un `diff` corto.

## Mapa de ramas

| Rama | Rol en la clase |
| --- | --- |
| `main` | Lo que ya está publicado. Tiene los tags `v1.0.0` y `v1.1.0`. |
| `develop` | Integración del día a día. Las features se juntan aquí. |
| `feature/horario` | Feature ya integrada en `develop`. Sirve para mostrar un merge limpio. |
| `release/1.1.0` | Rama de release: se estabiliza la versión, se publica en `main` y se devuelve a `develop`. |
| `feature/contacto` | Feature lista para Pull Request hacia `develop`. Todavía no está mergeada. |
| `feature/menu-ana` | Cambia el menú del día. Choca con la otra feature del menú. |
| `feature/menu-luis` | Cambia la misma línea del menú. Choca con la feature de Ana. |

## Flujo que se va a contar

1. `main` arranca estable en `v1.0.0`.
2. El trabajo nuevo vive en `develop`.
3. Una feature se abre, se trabaja y se integra.
4. Cuando `develop` está listo, sale `release/1.1.0`, se publica en `main` y se etiqueta.
5. Un Pull Request propone meter `feature/contacto` en `develop`.
6. Dos features tocan la misma línea y aparece un conflicto.

## Cómo usar este repo en clase

Sigue `GUION.md`. El repo arranca limpio para recorrer ramas. Cuando toque conflictos, ejecuta:

```bash
./abrir-conflicto.sh
```

Para volver al punto de partida:

```bash
./restaurar-clase.sh
```
