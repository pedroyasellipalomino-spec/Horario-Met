# Horario Met

Herramienta para estudiantes de la Universidad Metropolitana (Unimet):

- **Mi avance:** el flujograma de tu carrera. Tachas las materias que ya viste y marcas las que estás cursando. Calcula créditos y porcentaje de avance.
- **Planificar horario:** muestra solo las materias que puedes inscribir (según prerrequisitos y créditos aprobados), con sus secciones. Detecta choques y busca combinaciones sin choques.
- **Descargar Excel:** el horario en cuadrícula con los bloques reales de la Unimet, la lista de materias inscritas y tu avance.

Todo se guarda en tu navegador. Puedes descargar un respaldo y cargarlo en otro dispositivo.

## Bloques de horario

| Bloque | Hora |
|---|---|
| 1 | 7:00 – 8:30 |
| 2 | 8:45 – 10:15 |
| 3 | 10:30 – 12:00 |
| 4 | 12:15 – 13:45 |
| 5 | 14:00 – 15:30 |
| 6 | 15:45 – 17:15 |
| 7 | 17:30 – 19:00 |

## Carreras incluidas

Los 22 flujogramas de pregrado publicados en <https://www.unimet.edu.ve/estudios/flujogramas-pregrado/>. Se extrajeron automáticamente de los PDF (Ingeniería Mecánica, que viene como imagen, se transcribió a mano). Las materias marcadas con ⚠ conviene verificarlas contra el PDF oficial.

Para regenerar los datos cuando la universidad publique flujogramas nuevos:

```bash
pip install pymupdf
python3 tools/extract_flujogramas.py <carpeta_con_pdfs> raw.json
python3 tools/build_data.py raw.json
```

## Cargar la oferta de secciones

En la pestaña **Datos**, pega una fila por clase:

```
código ; sección ; profesor ; día(s) ; bloque ; aula
BPTMI02;1;Prof. Pérez;Lu/Mi;1;A-201
```

El bloque puede ser el número (1–7) o la hora de inicio (`8:45`).
