#Instalacion de paquetes ----
install.packages("remotes")
library(remotes)

install_github("liamrevell/phytools")
library(phytools)
library(ape) # dependencia de phytools, se instalan juntos.
#Formato Newick ----
## Arbol sin distancias
tree<-
  "(A,(B,(C,D)));"

vert_tree<-read.tree(text=tree)

vert_tree

plot(vert_tree)

rm(tree,vert_tree)

## Arbol con distancias o largos de rama
tree<-
  "(A:1,(B:3,(C:1,D:4):2):5);"

vert_tree<-read.tree(text=tree)

vert_tree

plot(vert_tree)

# Obteniendo informacion con phylo ----
class(vert_tree)

print(vert_tree)

unclass(vert_tree)

nodelabels()

tiplabels()

# Plot de otras formas ----
plot(vert_tree,type="fan",
  direction="upwards",edge.width=2, # direccion y grosor de linea
  cex=1.2,no.margin=TRUE) # fuente y margen

rm(list = ls())

# Ejemplos practicos ----
getwd()
setwd("C:/phytools_udec")
list.files()

## Leer el archivo .tree
anolis_tree<-read.tree(file="Anolis.tre")
anolis_tree

plot(anolis_tree)

## plot utilizando la funcion plotTree de phytools (phytools::plotTree)
plotTree(anolis_tree,fsize=0.7)

plotTree(anolis_tree,fsize=0.7,type="fan")

plotTree(anolis_tree,fsize=0.7,type="arc",
  arc_height=0.25,part=1)

## Cargamos datos de rasgos continuos para Anolis
anole_data<-read.csv(file="anole.data.csv",
  row.names=1)

anole_data

# package geiger -----
library(geiger)

## name.check para validar si nuestras DB coinciden
name.check(anolis_tree,anole_data)

## Extraemos datos con nombres de la primera columna
anole_svl<-setNames(anole_data[,1],
  rownames(anole_data))
anole_svl # SVL longitud hocico-cloaca

# Crear un contMap ----

anole_cmap<-contMap(anolis_tree,anole_svl,
  plot=FALSE)
anole_cmap

plot(anole_cmap)

anole_cmap<-setMap(anole_cmap,
  hcl.colors(100)) # hcl.pals() para mas paletas 
# como (100,"inferno")
plot(anole_cmap,outline=FALSE,lwd=2,
  fsize=c(0.6,1))

rm(list=ls())