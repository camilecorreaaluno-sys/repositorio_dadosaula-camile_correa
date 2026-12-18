#Aula 23.10
if(require(here) == F) install.packages("here"); require (here)

if(require(bibliometrix) == F) install.packages("bibliometrix"); require (bibliometrix)

if(require(tidyverse) == F) install.packages("tidyverse"); require (tidyverse)

if(require(splitstackshap) == F) install.packages("splitstackshap"); require (splitstackshap)

if(require(readxl) == F) install.packages("readxl"); require (readxl)

if(require(ggrepel) == F) install.packages("ggrepel"); require (ggrepel)

if(require(GGally) == F) install.packages("GGally"); require (GGally)

if(require(sjPlot) == F) install.packages("sjPlot"); require (sjPlot)

setwd(here ("Dados"))

Vdem <- readRDS ("vdem_data.RDS")

glimpse(Vdem)

consulta_cand_10 <- read_xlsx("consulta_cand_2010_RS.xlsx")

theme_set (theme_bw ())

ggplot(consulta_cand_10, aes(x=NR_IDADE_DATA_POSSE))

ggplot(consulta_cand_10, aes(x=NR_IDADE_DATA_POSSE)) + 
  geom_histogram()

ggplot(consulta_cand_10, aes(x=NR_IDADE_DATA_POSSE)) + 
  geom_histogram(fill = "pink", colour = "black", breaks = seq (18, 90, 5)) +
  scale_x_continuous( breaks = seq (18, 90, 5)) +
  labs (x= "Idade", y = "Contagem") + facet_wrap(~DS_GENERO, scale = "free") 

feminino_2010 <- consulta_cand_10 |> filter(DS_GENERO == "FEMININO") |> 
  group_by(SG_PARTIDO, DS_CARGO) |> summarise(quantidade = n ())


ggplot(feminino_2010, aes ( x = reorder (SG_PARTIDO, quantidade), y = quantidade)) +
  geom_col(width = .6, fill = "pink", colour = "black") + coord_flip() +
  labs (x = "Partido") + geom_text(aes(label = quantidade), size = 3) + facet_wrap( ~ DS_CARGO, scale = "free")

#scatter plot

vdem_2010 <- Vdem |> filter(year == 2010) |> mutate(e_regionpol_6C = as.character(e_regionpol_6C))


ggplot(Vdem, aes (x = v2x_gender, y = v2x_polyarchy))+
  geom_point(aes(colour = e_regionpol_6C))+
  geom_text_repel(aes (label = country_name), size =2)

