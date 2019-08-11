Esta pagina la voy a dedicar para guardar algunas de las cosas con las que trabaje para la construcción de la wiki.

### Markdown
Casi todo lo que está en [github](https://es.wikipedia.org/wiki/GitHub) esta en [Markdown](https://es.wikipedia.org/wiki/Markdown) y para trabajar con el use [este machete](https://github.github.com/gfm/) de sus convenciones.

### Documentacion.
https://opensource.googleblog.com/2018/10/building-great-open-source-documentation.html
https://dzone.com/articles/the-anatomy-of-a-great-open-source-documentation-h
https://github.com/writethedocs/www/blob/master/docs/guide/writing/beginners-guide-to-docs.rst

### La WIKI misma.
Parece una pavada pero perdí bastante tiempo en poder hacerme de la wiki.. Yo pensaba que cuando uno clona un repositorio, también clona la wiki de este, pero no es asi. De la misma forma que hicimos una bifurcación del repositorio tuvimos que hacer una bifurcación de la wiki del repositorio. Entonces en proyectos como este que hace el esfuerzo en poner énfasis en la documentación, terminamos con dos repositorios: el repositorio propiamente dicho y el repositorio de la wiki.

#### Clonado de la wiki.
A diferencia del clonado convencional del repositorio, el enlace para este repositorio se encuentra en la parte inferior


#### Menu lateral.
En la medida que las paginas de la documentación fueron aumentando, se fue armando un desorden bárbaro en la barra lateral. Personalmente me gustan mucho la barras ordenadas, así que trate de mejorar ese aspecto visual de la wiki. Me resultaba importante que de esta forma se pudieran agrupar los contenidos. Para esto utilice el paquete [github-wiki-sidebar](https://github.com/adriantanasa/github-wiki-sidebar).

#### Instalación.
Desde consola ejecutamos:

`$ npm install github-wiki-sidebar -g`

Personalmente tuve problemas con el npm, asi que tuve que resolver este problema:

`$ sudo npm install n -g`


y ya que estamos actualizamos todo con estos comandos:

`$ sudo n stable`

#### Uso.
Nos ubicamos en el directorio raiz de la wiki en nuestro repositorio local y ahí ejecutamos:

`$ github-wiki-sidebar --git-push`

Con esto subimos desde nuestro repositorio local a github la herramienta. Es por esto que debemos estar en el raíz en nuestro disco del repositorio sobre el que vamos a trabajar.

### Diagramas de Flujo

Use como herramienta [draw.io](https://draw.io) y me fue muy útil [este machete](https://www.breezetree.com/images/flow-chart-symbols.png) que explica las convenciones de los [diagramas de flujo](https://es.wikipedia.org/wiki/Diagrama_de_flujo).
