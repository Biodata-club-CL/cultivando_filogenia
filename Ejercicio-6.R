## Cargar phytools
library(phytools)

## Cargar datos
data("vertebrate.tree")
vertebrate.tree

dev.off()

## Creamos un plot basico
plotTree(vertebrate.tree,
  mar=c(3.1,3.1,1.1,1.1)) # Margenes

## Añadimos etiquetas a ejes
axis(1)
axis(2)

## Calculamos el largo de rama
H<-nodeHeights(vertebrate.tree)
H

h<-max(H)
h

## Añadimos una linea a los 100 Ma atras
abline(v=h-100,lwd=2,col="red",lty="dotted")

## re-plot el arbol
plotTree(vertebrate.tree,
  mar=c(3.1,3.1,1.1,1.1))
axis(1)
axis(2)

## obtenemos el objeto "last_plot.phylo"
pp<-get("last_plot.phylo",envir=.PlotPhyloEnv)

## Lo revisamos
str(pp)

## Añadimos marcador a un nodo
points(pp$xx[16],pp$yy[16],pch=21,bg="red",cex=2)

## Obtenemos los descendientes de 16
getDescendants(vertebrate.tree,16)->nn

## Añadimos puntos a todos los descendientes del nodo 16
points(pp$xx[nn],pp$yy[nn],pch=16,cex=1)

## Calculamos los margenes del clado del nodo 16
min_x<-pp$xx[16]-20
min_y<-min(pp$yy[nn])-0.5
max_x<-pp$x.lim[2]
max_y<-max(pp$yy[nn])+0.5

## Dibujamos un cuadro
polygon(x=c(min_x,max_x,max_x,min_x),
  y=c(min_y,min_y,max_y,max_y),col="lightblue",
  border=FALSE)

## Preparamos el arbol sin visualizarlo
plotTree(vertebrate.tree,
  mar=c(3.1,3.1,1.1,1.1),plot=FALSE)
axis(1)
axis(2)

## Repetimos los pasos anteriores
getDescendants(vertebrate.tree,16)->nn

pp<-get("last_plot.phylo",envir=.PlotPhyloEnv)

min_x<-pp$xx[16]-20
min_y<-min(pp$yy[nn])-0.5
max_x<-pp$x.lim[2]
max_y<-max(pp$yy[nn])+0.5

## Dibujamos nuevamente la caja
polygon(x=c(min_x,max_x,max_x,min_x),
  y=c(min_y,min_y,max_y,max_y),col="lightblue",
  border=FALSE)

## Sobre ponemos el arbol
plotTree(vertebrate.tree,
  mar=c(3.1,3.1,1.1,1.1),add=TRUE)

## Podemos crear una funcion para nuestros arboles
tree_polygon<-function(phy,node,col="lightblue"){
  plotTree(phy,mar=c(3.1,3.1,1.1,1.1),plot=FALSE)
  axis(1)
  axis(2)
  pp<-get("last_plot.phylo",envir=.PlotPhyloEnv)
  nn<-getDescendants(phy,node)
  min_x<-pp$xx[node]-0.04*max(nodeHeights(phy))
  min_y<-min(pp$yy[nn])-0.5
  max_x<-pp$x.lim[2]
  max_y<-max(pp$yy[nn])+0.5
  polygon(x=c(min_x,max_x,max_x,min_x),
    y=c(min_y,min_y,max_y,max_y),col=col,
    border=FALSE)
  plotTree(phy,mar=c(3.1,3.1,1.1,1.1),
    add=TRUE)
}

## Esto puede aplicarse a otros nodos y colores
args(tree_polygon)
dev.off()
tree_polygon(vertebrate.tree,node=15,col="orange")

## Otro ejemplo, preparamos el arbol
plotTree(vertebrate.tree,plot=FALSE)
pp<-get("last_plot.phylo",envir=.PlotPhyloEnv)
points(pp$xx,pp$yy,pch=16)

## Dibujamos las conexiones
for(i in 1:nrow(vertebrate.tree$edge)){
  lines(pp$xx[vertebrate.tree$edge[i,]],
    pp$yy[vertebrate.tree$edge[i,]])
}

## Añadimos las etiquetas
for(i in 1:length(vertebrate.tree$tip.label)){
  text(pp$xx[i],pp$yy[i],
    vertebrate.tree$tip.label[i],
    pos=4)
}

## Creamos otra funcion aplicable a otros arboles
## Podemos combinar los pasos para crear funciones
slanted_phylogram<-function(phy,cex=1){
  plotTree(phy,plot=FALSE)
  pp<-get("last_plot.phylo",
    envir=.PlotPhyloEnv)
  points(pp$xx,pp$yy,pch=16)
  for(i in 1:nrow(phy$edge)){
    lines(pp$xx[phy$edge[i,]],
      pp$yy[phy$edge[i,]])
  }
  for(i in 1:length(phy$tip.label)){
    text(pp$xx[i],pp$yy[i],
      phy$tip.label[i],
      pos=4,cex=cex)
  }
}

## Testeamos
slanted_phylogram(vertebrate.tree)

## Cargamos la data de Salamandras
data("salamanders")
salamanders

## Probamos la funcion
slanted_phylogram(salamanders)

sample(c(1:22)[-17],size=1)

## Poda de arboles
# Eliminar taxas
salamanders
plotTree(salamanders)

salamanders2 <- drop.tip(salamanders,
  c("jordani", "dorsalis","serratus"))
plotTree(salamanders2)

# Mantener taxas
salamanders3 <- keep.tip(salamanders, c("welleri","dorsalis","websteri"))
plotTree(salamanders3)

## Utilizando nodos
plotTree(salamanders)
nodelabels()

# Extraer por nodo
salamanders4 <- extract.clade(salamanders, node = 38)
plotTree(salamanders4)

# Eliminar por nodo
desc <- getDescendants(salamanders, 38)
tips_clade <- salamanders$tip.label[desc[desc <= length(salamanders$tip.label)]]
podado <- drop.tip(salamanders, tips_clade)
plotTree(podado)

# Otro ejemplo de una funcion
podar_clado <- function(tree, nodo) {
  desc <- getDescendants(tree, nodo)
  tips_clade <- tree$tip.label[desc[desc <= length(tree$tip.label)]]
  tree_podado <- drop.tip(tree, tips_clade)
  plotTree(tree_podado)
  return(tree_podado)
}

podado2 <- podar_clado(salamanders,36)
plotTree(salamanders)
