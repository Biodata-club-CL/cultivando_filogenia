# Cargar package
library(phytools)

## Cargamos los datos de los lagartos 
data("liolaemid.tree")
liolaemid.tree

data("liolaemid.data")
head(liolaemid.data)

nrow(liolaemid.data) # N° de filas
ncol(liolaemid.data)

## Revision de nombres
geiger::name.check(liolaemid.tree,
  liolaemid.data)

## Creamos una submuestra solo con los nombres que coinciden
liolaemid.tree$tip.label

liolaemid.data2<-liolaemid.data[
  liolaemid.tree$tip.label,] # Creamos submuestra solo con las coincidencias

head(liolaemid.data2)

## Extraemos solo el dato del modo de paridad
parity_mode<-setNames(
  liolaemid.data2[,"parity_mode"],
  rownames(liolaemid.data2))

liolaemid.tree
head(parity_mode)

## ajustar modelo
parity_er<-fitMk(liolaemid.tree, #Modelo Markov de k-estados
  parity_mode,model="ER") # "ER" Equal Rate
parity_er

## ajuste modelo O -> V
ov_model<-matrix(c(
  0,1,
  0,0),2,2,byrow=TRUE)
rownames(ov_model)<-colnames(ov_model)<-
  levels(parity_mode)
ov_model

parity_ov<-fitMk(liolaemid.tree,
  parity_mode,model=ov_model)
parity_ov

## ajuste modelo V -> O 
vo_model<-t(ov_model)
vo_model

parity_vo<-fitMk(liolaemid.tree,
  parity_mode,model=vo_model)
parity_vo

## ajustar a modelo ARD con tasas independientes
ard_model<-matrix(c(
  0,1,
  2,0),2,2,byrow=TRUE)

parity_ard<-fitMk(liolaemid.tree,
  parity_mode,model=ard_model)
parity_ard

## Comparamos los models
anova(parity_er,parity_ov,parity_vo,
  parity_ard)

rm(list=ls())
