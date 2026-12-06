# Kotoba · checklist de pruebas manuales

**Tester:** compañera. No necesita modificar código. Ejecuta la app compilada por la desarrolladora, sigue los casos y reporta problemas. La regresión automatizada no reemplaza estas pruebas en Windows y tableta Android.

**Dispositivos objetivo:** Windows 11, pantalla 32" a 1920×1080 con ratón; Galaxy Tab S9 FE+ y Tab S10+ en vertical y horizontal; Galaxy S24 Ultra. La matriz Android actual se refiere a ambas tabletas; los casos específicos del celular están listados al final. Los dispositivos físicos aún requieren retest con la versión corregida.

**Registro mínimo de bug:** ID del caso, Windows o Android, versión/build, pasos exactos, resultado esperado, resultado observado, captura o video, frecuencia y severidad.

| ID | Caso | Resultado esperado | Windows | Android tableta |
|---|---|---|---|---|
| QA-01 | Abrir Kotoba sin conexión | Muestra biblioteca; no pide iniciar sesión | [x] | [ ] |
| QA-02 | Crear proyecto ja -> es | Se abre el proyecto y aparece Documento 1 | [x] | [ ] |
| QA-03 | Crear proyecto sin nombre | Rechaza con mensaje claro | [x] | [ ] |
| QA-04 | Crear proyecto con idiomas iguales | Rechaza y explica | [x] | [ ] |
| QA-05 | Renombrar proyecto | Nuevo nombre aparece en biblioteca y no se pierden datos | [x] | [ ] |
| QA-06 | Agregar documento | Se puede seleccionar sin alterar otro documento | [x] | [ ] |
| QA-07 | Pegar 3 lineas, una vacia | Crea 2 segmentos en orden | [x] | [ ] |
| QA-08 | Pegar japones, emojis y acentos | Se muestran intactos | [x] | [ ] |
| QA-09 | Escribir traduccion | Cambia de Pendiente a En progreso y se guarda | [x] | [ ] |
| QA-10 | Cambiar documento y regresar | Mantiene el texto editado | [x] | [ ] |
| QA-11 | Cerrar/abrir app despues de esperar guardado | Conserva borrador | [x]| [ ] |
| QA-12 | Confirmar segmento vacio | No confirma; explica error | [x] | [ ] |
| QA-13 | Confirmar traduccion | Cambia a Traducido; version 1 en historial | [x] | [ ] |
| QA-14 | Confirmar de nuevo sin editar | No crea version duplicada | [x] | [ ] |
| QA-15 | Revisar con nombre y nota | Estado Revisado; persiste tras reinicio | [x] | [ ] |
| QA-16 | Editar texto revisado | Estado En progreso; historial anterior intacto | [x]| [ ] |
| QA-17 | Reconfirmar texto editado | Estado Traducido; nueva version en historial | [x] | [ ] |
| QA-18 | Buscar por nombre de proyecto | Filtra resultados correctamente | [x]| [ ] |
| QA-19 | Pantalla de tableta en vertical/horizontal | Controles utilizables, sin overflow | [ ] | [ ] |
| QA-20 | Eliminar proyecto | Pide confirmacion; Cancelar lo conserva | [x] | [ ] |
| QA-21 | Eliminar definitivamente proyecto de prueba | Elimina datos y no afecta otros proyectos | [x] | [ ] |
| QA-22 | Texto largo (varios parrafos) | Campo editable, desplazable y sin congelarse | [x] | [ ] |
| QA-23 | Importar TXT/CSV/TSV con CJK, acentos y emojis | Vista previa fiel; columnas y errores claros; cancelación no cambia el documento | [x] | [ ] |
| QA-24 | Deshacer importación, división y fusión | Recupera el estado previo; si cambió desde entonces, informa que no puede deshacer | [x] | [ ] |
| QA-25 | Exportar guion con búsqueda y filtro activos | Exporta solo los segmentos visibles y los campos/formato elegidos | [x] | [ ] |
| QA-26 | Glosarios y memorias | Prioridades y asociaciones persisten; sugerencias no bloquean la edición | [x] | [ ] |
| QA-27 | Importar CBZ e imágenes | Rechaza archivos inválidos; páginas importadas permanecen tras reinicio | [x] | [ ] |
| QA-28 | Regiones visuales y vínculos | Gestos funcionan; orden y asociaciones se conservan; superposición avisa desbordamiento | [x] | [ ] |
| QA-29 | Notas, propuestas y módulos | Aceptar propuesta no borra historial; desactivar módulos conserva sus datos | [x] | [ ] |
| QA-30 | Respaldo y restauración | Restaura proyectos y multimedia en biblioteca vacía; rechaza huellas inválidas o destino no vacío | [x] | [ ] |
| QA-31 | Importar TMX exportado por MemoQ | Mapea idioma fuente/destino, omite pares exactos duplicados y avisa sobre conflictos/campos descartados | [ ] | [ ] |
| QA-32 | Importar TMX exportado por Wordfast | Preserva los pares compatibles y registra cualquier variante no soportada | [ ] | [ ] |
| QA-33 | Importar/exportar TBX-Basic real | Conserva términos preferidos y notas; informa alternativas/propiedades descartadas | [ ] | [ ] |
| QA-34 | Intercambiar XLIFF 1.2/2.0 real | Importa fuente/traducción, advierte idiomas distintos y documenta etiquetas/estados que no conserva | [ ] | [ ] |
| QA-35 | Intercambiar TMX/TBX/XLIFF en Android | Selección, lectura y guardado de formatos estándar funcionan sin overflow ni pérdida silenciosa | [ ] | [ ] |
| QA-36 | Crear proyecto desde ZIP de manga (216 JPG) | Importa páginas, ejecuta OCR japonés, permite revisar/corregir y crea segmentos al confirmar | FALLA reportada; retest pendiente | [ ] |
| QA-37 | Importar `付き合ってあげてもいいかな.xlsx` | Selecciona hoja, asigna Japonés como origen, Traducción Final como traducción y mapea propuestas/notas/personajes | FALLA reportada; retest pendiente | [ ] |
| QA-38 | Editor en Galaxy S24 Ultra | Controles utilizables en vertical/horizontal; teclado y táctil no ocultan la edición | N/A | [ ] |
| QA-39 | Biblioteca vacía y creación | El botón inicial abre las tres opciones; las descripciones y acciones caben con texto ampliado | [ ] | [ ] |
| QA-40 | Documento vacío y filtros | Importar y pegar son visibles; limpiar filtros restaura búsqueda, estado y página | [ ] | [ ] |
| QA-41 | Tarjeta compacta y aviso XLIFF | En pantalla estrecha se edita sin desplazamiento lateral; el resumen y los detalles XLIFF son legibles | [ ] | [ ] |
| QA-42 | Maquetar documento con texto OCR/PDF | Seleccionar Documento; comparar vista previa y PDF por rango; las traducciones aparecen alineadas sobre el original sin crear globos | [ ] | [ ] |
| QA-43 | Documento con texto largo o ubicación insegura | Se conserva el original, se informa de omisiones y se puede vincular una región rectangular para ajustar el espacio | [ ] | [ ] |
| QA-44 | Alternar Cómic/Documento y reiniciar | Cómic conserva su comportamiento; la selección se comparte durante la sesión y vuelve a Cómic tras reiniciar | [ ] | [ ] |

## Reglas de prueba

- Usar datos ficticios en las pruebas; aunque existe respaldo, todavía no hay restauración probada manualmente en dispositivos.
- Marcar los resultados como OK / FALLA / NO PROBADO y adjuntar evidencias en los errores.
- Si surge un error de autoguardado o perdida de datos, elevarlo a prioridad P0.
- No confundir las pruebas automatizadas con la verificación física. Los paquetes portables `.catproj` aún no están implementados; sincronización, OCR y traducción automática están fuera de V1.0.
- No iniciar sincronización ni cuentas de nube hasta completar y aprobar la fase 5 en Windows y tableta Android.
- Para QA-36 en Windows, comprobar que el idioma/capacidad OCR de japonés está instalado; si el OCR sigue sin resultado, registrar el detalle mostrado por Kotoba.
- QA-37 usa un libro de 10 hojas; probar `Capítulo 1` y después otra hoja para verificar cambios de esquema de encabezados.
