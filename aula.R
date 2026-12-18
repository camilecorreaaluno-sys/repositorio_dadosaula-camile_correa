if(require(here) == F) install.packages("here"); require (here)

if(require(bibliometrix) == F) install.packages("bibliometrix"); require (bibliometrix)

if(require(tidyverse) == F) install.packages("tidyverse"); require (tidyverse)

if(require(splitstackshap) == F) install.packages("splitstackshap"); require (splitstackshap)

setwd(here("Dados"))

M <- convert2df(c ("savedrecs.bib"), dbsource = "wos", format = "bibtex")

#fazer um gráfico - função ggplot
#O QUE O GRÁFICO FAZER + GEOM

ggplot(M, aes (x=TC)) + geom_histogram()

sample(M$TC, 100)

mean(sample(M$TC, 100))

mean(sample(M$TC, 10))

#para colocar cor
ggplot(M, aes (x=TC)) + geom_histogram(fill = "black") + theme_bw()

#para mudar a coluna
ggplot(M, aes (x=TC)) + geom_histogram(fill = "black", binwidth = 25) + theme_bw()

#scartterplot

per <- M |> group_by (SO) |> summarise(art = n (), cit = sum (TC))

ggplot(per, aes (x = art, y = cit)) + geom_point() + theme_bw() + labs (x = "Artigos", y = "Citações")

#boxplot

ggplot(per, aes (y = art)) + geom_boxplot()


 
ggplot(starwars, aes(y=height)) + geom_boxplot()
