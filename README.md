# CI-3661 — Laboratorio de Lenguajes de Programación I

## Tarea 2: Práctica de Prolog (Septiembre–Diciembre 2026)

* **Estudiante:** Samuel Sanabria
* **Carnet:** 20-10591
* **Profesor:** Leonardo López Almazán

### Contenido del repositorio
* `prelaciones.pl`: Problema 1 (prelación total, cadenas de prelaciones, `no_miembro/2` y `cadena_segura/3`).
* `academico.pl`: Problema 2 (consultas sobre base de datos académica: profesores, aprobados, aplazados, requisitos y compañeros).
* `listas.pl`: Problema 3 (`comprimir/2` y `expandir/2` por longitud de corridas).
* `respuestas.txt`: Respuestas escritas a los incisos 1(c), 2(c), 2(e), tabla de modos 3(c) con el carnet `20-10591` y declaración de uso de IA.

### Cómo probar
Con SWI-Prolog y el archivo de pruebas públicas `pruebas_tarea2.pl` en la carpeta del repositorio:

```bash
swipl -g run_tests -t halt pruebas_tarea2.pl
```
