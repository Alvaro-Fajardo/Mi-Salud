# Mi Salud

App médica personal de Alvaro (prototipo, 18-12-2026). Idea: uso personal y, si queda perfecta, darla gratis.

PWA sencilla sin dependencias: `index.html` + `manifest.webmanifest` + `sw.js` + `icon.svg`.
Sin cuentas ni nube: los datos viven solo en el dispositivo (localStorage; fotos en IndexedDB, reducidas a máx. 1200 px).

## Pestañas
1. **Ficha**: número de paciente, nombre, número de ficha, centro de referencia, médico especialista, médico del CAP y nombre del CAP, enfermedades conocidas, alergias, operaciones, otros problemas de salud, grupo sanguíneo. Copia de seguridad exportable/importable en JSON (con fotos).
2. **Pruebas**: registro de pruebas y radiografías con fecha, tipo, descripción y foto de cámara/galería.
3. **Citas**: con quién, dirección, fecha, hora y notas.
4. **Medicación**: nombre, gramaje, cantidad diaria, horarios y notas.
5. **Constantes**: tensión sistólica/diastólica, pulsaciones y temperatura con fecha y hora, lista agrupada por día y gráfica (últimos 30 registros; temperatura ×3 para que se vea en la misma escala).

Añadir/editar/borrar en cada pestaña. Aviso visible de que no sustituye consejo médico.

## Abrir en local
`python3 -m http.server 8765` dentro de esta carpeta y abrir http://localhost:8765/
(La cámara y la instalación como app necesitan HTTPS o localhost.)

## Pendiente si se publica
- Subir a GitHub/Vercel y pasar enlace a Alvaro para probarla en el móvil.
- Decidir si se queda solo local o se añade sincronización (como VEXA) — ojo: datos de salud, RGPD si se da a otros.
- Posibles mejoras: recordatorios de medicación/citas, peso y glucosa en constantes, ficha de emergencia imprimible.

## Sincronización opcional con Supabase (18-12-2026)
Aprobada por Alvaro para subirla a Vercel y conectarla con Supabase (plan gratuito, como VEXA).
- Pestaña **Ajustes**: pegar URL del proyecto y clave pública anon, crear cuenta o iniciar sesión con correo y contraseña, subir/bajar copia completa (datos + fotos) con confirmación al bajar, sincronización automática tras cambios (con interruptor) y desconectar.
- Sin conectar, sigue funcionando solo en local.
- API REST de Supabase sin dependencias. Tabla `mi_salud_copias` (user_id, datos jsonb, actualizado) con RLS por usuario: `supabase/schema.sql`.
- La configuración y la sesión se guardan solo en el dispositivo (localStorage `mi-salud-sync`).
- Pendiente del agente principal: crear repo/proyecto Vercel, proyecto Supabase, ejecutar el schema y pegar URL/anon en Ajustes. Ojo RGPD: datos de salud.
