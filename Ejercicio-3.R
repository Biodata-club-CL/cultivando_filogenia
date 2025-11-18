## Cargar phytools
library(phytools)

## cargar datos y validar nombres
data("primate.tree")
primate.tree

data(primate.data)

geiger::name.check(primate.tree,primate.data)

head(primate.data)

View(primate.data)

## Extraemos logaritmo natural del tamaño de cabeza
ln_skull<-setNames(
  log(primate.data$Skull_length),
  rownames(primate.data))
head(ln_skull)

## Calculamos la señal filogenetica
?phylosig

phylosig(primate.tree,ln_skull)

## Visualizacion
primate_cmap<-contMap(primate.tree,ln_skull,
  plot=FALSE)
primate_cmap<-setMap(primate_cmap,
  hcl.colors(n=20))
plot(primate_cmap,outline=FALSE,lwd=c(3,6),
  ftype="off")

## extraemos ln para la orbita
ln_orbit<-setNames(
  log(primate.data$Orbit_area),
  rownames(primate.data))

## compute signal
phylosig(primate.tree,ln_orbit)

## calculate contrasts for each character
?pic

pic_skull<-pic(ln_skull,primate.tree)
head(pic_skull)

pic_orbit<-pic(ln_orbit,primate.tree)
head(pic_orbit)

nodelabels()

## ajustar a un modelo lineal
primate_lm<-lm(pic_orbit~pic_skull+0)
primate_lm

anova(primate_lm)

rm(list=ls())
