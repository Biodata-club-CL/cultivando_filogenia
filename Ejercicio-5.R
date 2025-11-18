## Cargar package
library(phytools)

## load mammal data
data(mammal.tree)
data(mammal.data)

mammal.tree
head(mammal.data)

## extract body mass
lnBodyMass<-setNames(
  log(mammal.data$bodyMass),
  rownames(mammal.data))
head(lnBodyMass)

## Reconstruir estado ancestral de caracter
fastAnc(mammal.tree,lnBodyMass)

plotTree(mammal.tree,fsize=0.8,ftype="i")
nodelabels()

## Calcular intervalos de confianza 95%
anc_lnBodyMass<-fastAnc(mammal.tree,lnBodyMass,
  CI=TRUE)
anc_lnBodyMass

## Visualizar reconstruccion
mammal_cmap<-contMap(mammal.tree,lnBodyMass)

mammal_cmap<-setMap(mammal_cmap,hcl.colors(n=20))
plot(mammal_cmap,fsize=c(0.6,1))

dev.off()

rm(list=ls())
