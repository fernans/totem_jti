# totem_jti

Interactive full-screen touchscreen totem/kiosk originally built for an exhibition. It presents 16 project sections, each with a thumbnail, a full-size photograph and an information card, with automatic idle navigation. The application is written in ActionScript 3, driven by `config.xml`, and packaged as an Adobe AIR desktop application.

> **This project is shared ONLY for educational purposes. Its use, direct or derived, for professional or economic purposes is not permitted.**

**Security note:** for security and privacy reasons, some parts of the project may have been edited or removed. In particular, local absolute paths embedded in the Flash source metadata were replaced with relative paths or `XXX-XXX-XXX (external path)` markers. The generated `jti.app/` bundle, the packaged `jti.app.zip`, the transfer archive and a third-party client report are not included in this repository.

## Requirements / How to run

- Adobe Flash Professional CS6 or Adobe Animate (compatible project format) for the `.fla` source.
- Adobe AIR SDK 3.4 (the descriptor declares AIR 3.4) and ActionScript 3.
- GreenSock TweenNano, bundled as `greensock.swc` (third-party library; see its own license).
- Windows environment recommended for the original AIR desktop build; the source can be opened on other platforms with a compatible Flash/Animate installation.

Build:

1. Open `jti.fla` in Flash/Animate.
2. Keep `greensock.swc` in the library path (a relative path is already configured).
3. Publish the AIR application using the `jti-app.xml` descriptor.
4. Run the generated application from the project root so that `config.xml` and `data/` resolve correctly.

Quick run with the AIR debug launcher (from the project root, with the AIR SDK on `PATH`):

```
adl jti-app.xml
```

The precompiled `jti.swf` is included for reference; full-screen/native-window features require the AIR runtime.

## Assets

No file in this repository exceeds 100 MB, so no external multimedia ZIP is required. Source graphics are in `material/Graficos_app_totem/`, runtime assets are in `data/`, and reference screenshots are in `docs/`. The editable Flash source is `jti.fla`. Generated/packaged copies (`jti.app/`, `jti.app.zip`), transfer archives and a third-party client report are excluded by `.gitignore` and by the security note above.

## Disclaimer

The software is provided "as is", without warranty of any kind, express or implied, including but not limited to the warranties of merchantability, fitness for a particular purpose and non-infringement. No liability is accepted for errors, data loss or damages resulting from the use of this project.

**AI training**: the use of the content of this repository (code, assets, documentation) to train or fine-tune machine learning models or AI systems is expressly **not permitted**. All of the repository is licensed under CC-BY-NC-4.0 (see the `LICENSE` file).

---

# totem_jti

Tótem/kiosco interactivo de pantalla completa para una exposición. Presenta 16 secciones, cada una con una miniatura, una fotografía a tamaño completo y una ficha informativa, con navegación automática por inactividad. La aplicación está escrita en ActionScript 3, se configura mediante `config.xml` y se empaqueta como aplicación de escritorio Adobe AIR.

> **Este proyecto se comparte SOLO con valor educativo. No está permitido su uso (directo o derivado) para fines profesionales o económicos.**

**Nota de seguridad:** por motivos de seguridad y privacidad, es posible que algunas partes del proyecto estén editadas o eliminadas. En particular, las rutas absolutas locales incrustadas en los metadatos del código fuente Flash se sustituyeron por rutas relativas o por marcas `XXX-XXX-XXX (external path)`. El paquete generado `jti.app/`, el archivo empaquetado `jti.app.zip`, el archivo de transferencia y un informe de cliente de terceros no se incluyen en este repositorio.

## Requisitos / Cómo ejecutar

- Adobe Flash Professional CS6 o Adobe Animate (formato de proyecto compatible) para el código fuente `.fla`.
- Adobe AIR SDK 3.4 (el descriptor declara AIR 3.4) y ActionScript 3.
- GreenSock TweenNano, incluido como `greensock.swc` (librería de terceros; consulta su propia licencia).
- Se recomienda un entorno Windows para la compilación original de escritorio AIR; el código fuente puede abrirse en otras plataformas con una instalación compatible de Flash/Animate.

Compilación:

1. Abre `jti.fla` en Flash/Animate.
2. Mantén `greensock.swc` en la ruta de librerías (ya hay una ruta relativa configurada).
3. Publica la aplicación AIR usando el descriptor `jti-app.xml`.
4. Ejecuta la aplicación generada desde la raíz del proyecto para que `config.xml` y `data/` se resuelvan correctamente.

Ejecución rápida con el lanzador de depuración de AIR (desde la raíz del proyecto, con el SDK de AIR en el `PATH`):

```
adl jti-app.xml
```

El archivo `jti.swf` precompilado se incluye como referencia; las funciones de pantalla completa y ventana nativa requieren el runtime de AIR.

## Recursos

Ningún archivo de este repositorio supera los 100 MB, por lo que no se necesita un ZIP externo de recursos multimedia. Los gráficos fuente están en `material/Graficos_app_totem/`, los recursos de ejecución en `data/` y las capturas de referencia en `docs/`. El código fuente editable de Flash es `jti.fla`. Las copias generadas/empaquetadas (`jti.app/`, `jti.app.zip`), los archivos de transferencia y un informe de cliente de terceros se excluyen mediante `.gitignore` y la nota de seguridad anterior.

## Aviso

El software se proporciona "tal cual", sin garantía de ningún tipo, expresa o implícita, incluidas, entre otras, las garantías de comerciabilidad, idoneidad para un fin determinado y no infracción. No se acepta responsabilidad alguna por errores, pérdida de datos o daños derivados del uso de este proyecto.

**Entrenamiento de IA**: no se permite expresamente el uso del contenido de este repositorio (código, recursos, documentación) para entrenar o ajustar (*fine-tune*) modelos de aprendizaje automático o sistemas de IA. Todo el repositorio se publica con licencia CC-BY-NC-4.0 (ver el archivo `LICENSE`).
