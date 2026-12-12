# GameMatch
Recomendador de videojuegos desarrollado en Prolog.

## Integrantes
- Alexa Nicole Martinez Rivera
- Daniela Serrano Velarde

## Materia
Paradigmas de Programación

## Página web
[Probar GameMatch](https://gamematch-pph1.onrender.com)

Selecciona plataforma, género, modo de juego y costo.
El sistema muestra recomendaciones ideales, similares y otras opciones compatibles.

## Archivos
- index.html: interfaz web, estilos y comunicación con el servidor.
- motor.pl: catálogo de 28 videojuegos y reglas de recomendación.
- servidor.pl: servidor HTTP y validación de las respuestas.
- Dockerfile: configuración para publicar el proyecto.
- GameMatch Presentacion.pptx: presentación del proyecto.

## Ejecución local
Instalar SWI-Prolog, descargar el proyecto y abrir una terminal en su carpeta.

Ejecutar:
```bash
swipl -q -s servidor.pl
```

Después, abrir http://localhost:8080 en el navegador.

## Ejemplo de prueba
- Plataforma: PC
- Género: Acción
- Modo: Con otras personas
- Costo: Solo gratuitos

Resultados ideales esperados: Fortnite, Valorant y Apex Legends.
