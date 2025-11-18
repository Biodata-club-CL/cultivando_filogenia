# Parte 3.1 ----
## Cargar phytools
library(phytools)

## Cargar peces oseas
data("bonyfish.data")
data("bonyfish.tree")

head(bonyfish.data)

## visualizar arboles y datos
fanTree <- plotFanTree.wTraits(bonyfish.tree,bonyfish.data,
  arc_height=0.2)

object<-plotTree.datamatrix(bonyfish.tree,
  bonyfish.data,
  fsize=0.5,yexp=1,header=FALSE,xexp=1.45,
  palettes=c("YlOrRd","PuBuGn"))
leg<-legend(x="topright",
  names(object$colors$spawning_mode),
  cex=0.7,pch=22,pt.bg=object$colors$spawning_mode,
  pt.cex=1.5,bty="n",title="spawning mode")
## add a second legend for trait 2
leg<-legend(x=leg$rect$left+4.7,
  y=leg$rect$top-leg$rect$h,
  names(object$colors$paternal_care),cex=0.7,
  pch=22,pt.bg=object$colors$paternal_care,
  pt.cex=1.5,
  bty="n",title="paternal care")

rm(list=ls())
