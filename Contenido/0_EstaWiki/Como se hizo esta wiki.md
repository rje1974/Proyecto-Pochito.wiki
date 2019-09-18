#

Esta pagina la voy a dedicar para guardar algunas de las cosas con las que trabaje para la construcción de la wiki.

## Markdown

Casi toda la documentación que está en [github](https://es.wikipedia.org/wiki/GitHub) esta desarrollada en [Markdown](https://es.wikipedia.org/wiki/Markdown). No es algo particularmente difícil, es solo algo mas que hay que aprender. Es una buena forma de aprender a manejar repositorios de formar sencilla, pues uso hace tantas ediciones que con esa practica va aprendiendo. Para tener una vida mas sencilla usé [este machete](https://github.github.com/gfm/) de las convenciones.

## Documentación

### Referencias

Como mi objetivo es tener buena documentación, trate de buscar información sobre como documentar proyectos. No encontré una guía que sea definitiva, pero como para leer y tener como referencia, dejo los siguientes enlaces:

+ [Construyendo Buena documentación Open Source](
https://opensource.googleblog.com/2018/10/building-great-open-source-documentation.html).
+ [La anatomía de la buena documentación Open Source](
https://dzone.com/articles/the-anatomy-of-a-great-open-source-documentation-h).
+ [Guía de documentación para principiantes](
https://github.com/writethedocs/www/blob/master/docs/guide/writing/beginners-guide-to-docs.rst).

### Herramientas

#### Shutter

Es un aplicación de captura de pantalla con muchísimas más opciones que el que viene por defecto de Ubuntu. Entre las características a destacar de Shutter caben mencionar las siguientes:

+ Captura escritorio entero.
+ Captura de ventanas independientes.
+ Captura de zona a selección libre.
+ Capturar página web completa.
+ Capaz de capturar desplegables y menús contextuales.
+ Opción para capturar el texto de ayuda, como el que aparece cuando pasamos el ratón por encima de un icono.

```bash
#!/bin/bash
sudo apt-get install shutter
```

##### Kazam

Es un programa que te permite grabar, en un archivo de vídeo, la acción de tu Escritorio (pantalla).

```bash
#!/bin/bash
sudo apt-get install kazam
```

### La WIKI misma

Parece una pavada pero perdí bastante tiempo en poder hacerme de la wiki. Pensaba que cuando uno clonaba un repositorio, también clonaba la wiki de este; pero no es así y de la misma forma que hicimos una bifurcación del repositorio, tuvimos que hacer una bifurcación de la wiki del repositorio.

#### Clonado de la wiki

NO tiene diferencia salvo que a diferencia del clonado del repositorio del código, el enlace para este repositorio de la wiki se encuentra en la parte inferior de la página.

### Menu lateral

En la medida que las paginas de la documentación fueron aumentando, se fue armando un desorden bárbaro en la barra lateral. Personalmente me gustan mucho la barras ordenadas, así que trate de mejorar ese aspecto visual de la wiki. Me resultaba importante que de esta forma se pudieran agrupar los contenidos. Para esto utilice el paquete [github-wiki-sidebar](https://github.com/adriantanasa/github-wiki-sidebar).

#### Instalación

Desde consola ejecutamos:

```bash
#!/bin/bash
npm install github-wiki-sidebar -g
```

Personalmente tuve problemas con el npm, asi que tuve que resolver este problema:

```bash
sudo npm install n -g
```

y ya que estamos actualizamos todo con estos comandos:

```bash
sudo n stable
```

### Uso

Nos ubicamos en el directorio raiz de la wiki en nuestro repositorio local y ahí ejecutamos:

```bash
github-wiki-sidebar --git-push
```

Con esto subimos desde nuestro repositorio local a github la herramienta. Es por esto que debemos estar en el raíz en nuestro disco del repositorio sobre el que vamos a trabajar.

### Git Large File Storage (LFS)
Reemplaza archivos pesados como audio, vídeos, conjuntos de datos y graficos; con text pointers dentro de Git, mientras guarda los contenidos de los archivos en un servidor remoto como GitHub.com or GitHub Enterprise.

https://git-lfs.github.com/

### Cuadraditos
De aca se hacen los cuadraditos de la presentacion. https://shields.io/

### Convenciones
Acentos. Evite el uso de acentos en el nombre de los directorios y archivos. Obvio que me puedo haber comido alguno..

### Diagramas de Flujo

Use como herramienta [draw.io](https://draw.io) y me fue muy útil [este machete](https://www.breezetree.com/images/flow-chart-symbols.png) que explica las convenciones de los [diagramas de flujo](https://es.wikipedia.org/wiki/Diagrama_de_flujo).

### Manual
Una idea que teniamos era salir con un manual de la wiki. Una lectura compilada en un documento. Acá hay algunas herramientas como para lograr algo de eso.
[1](https://medium.com/@yakivmospan/did-you-ever-try-to-convert-github-wiki-in-pdf-c3078538bf12) [2](https://github.com/jobisoft/wikidoc) y [3](https://github.com/yakivmospan/github-wikito-converter)
