#Prova 06.11 - Camile Correa da Silva
if(require(here) == F) install.packages("here"); require (here)

if(require(bibliometrix) == F) install.packages("bibliometrix"); require (bibliometrix)

if(require(tidyverse) == F) install.packages("tidyverse"); require (tidyverse)

if(require(splitstackshap) == F) install.packages("splitstackshap"); require (splitstackshap)

if(require(readxl) == F) install.packages("readxl"); require (readxl)

if(require(ggrepel) == F) install.packages("ggrepel"); require (ggrepel)

if(require(GGally) == F) install.packages("GGally"); require (GGally)

if(require(sjPlot) == F) install.packages("sjPlot"); require (sjPlot)

if(require(tidyverse) == F) install.packages("tidyverse"); require(tidyverse)
if(require(ggrepel) == F) install.packages("ggrepel"); require(ggrepel)
if(require(readxl) == F) install.packages("readxl"); require(readxl)
if(require(here) == F) install.packages("here"); require(here)

setwd("C:/Users/2410200443/Desktop/Sistema R/Prova")

meu_banco2 <- read_xlsx("banco 2.xlsx")
banco_rds <- readRDS("banco 1.RDS")

banco_rds <- banco_rds |> left_join( meu_banco2 )

glimpse(banco_rds)
#Quantas entrevistas o banco tem? O banco possui 19.205 linhas
#Quantas variáveis o banco tem? O banco tem 18 variáveis 

head(banco_rds) 
#Qual país das primeiras linhas? O país das primeiras linhas é ARG - Argentina
banco_rds|> tail(3) 
#Qual país das últimas linhas? O país das últimas linhas é VEN - Venezuela

unique(banco_rds$pais)
#São quantos países? São 17 países 

brasil <- banco_rds |> filter(pais == "Brasil")
#Quantas entrevistas foram feitas no Brasil? foram 1204 entrevistas


jovens <- banco_rds |> filter(edad < 29)
#Quantas linhas ele tem? são 5415 linhas


banco_rds <- banco_rds |>  mutate(confianca_media = 
                                    round((trust_congress + trust_jud + trust_elec + 
                                       trust_pres)/4),2)
#média 2

banco_rds <- banco_rds |>  mutate (faixa_etaria = case_when(16 + 24 + 25 + 39 +
                                                             40 + 59 + 60 
                                                             .default”))


banco_rds<- banco_rds |>
  mutate(faixa_etaria = case_when(
    edad <= 24 ~ "16-24", 
    edad <= 24 & edad < 39 ~ "25-39",
    edad <= 39 & edad < 59 ~ "40-59", .default = "60+"))
