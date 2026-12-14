# Rode a partir da raiz do projeto: Rscript main.r
library(tidyverse)
library(glue)
library(sf)
library(spdep)
library(spatialreg)
library(spaMM)
library(GGally)

# Load
# Os CSV do TSE têm ~1,5 GB cada. O resultado já está em data/votos_2turno_mg.csv; só é preciso refazer se os dados brutos mudarem.
#source("dba/load.r")

# Setup
for(file in list.files("./functions")){
	source(glue("./functions/{file}"))
}

# Build Data
output_path <- list()

source("dba/levels.r")
source("dba/colors.r")
source("dba/municipios.r")
source("dba/votos.r")
source("dba/censo.r")
source("dba/crimes.r")
source("dba/auxilio_emergencial.r")
source("dba/base.r")
source("dba/vizinhanca.r")

# Build Analysis
source("analysis/mapa_mais_votado.r")
source("analysis/mapa_diff_2turno.r")
source("analysis/table_votos.r")
source("analysis/mapa_covariaveis.r")
source("analysis/pairs_covariaveis.r")
source("analysis/mds_covariaveis.r")

source("analysis/mapa_vizinhanca.r")
source("analysis/table_moran.r")

source("analysis/densidade_resposta.r")
source("analysis/box_cox.r")

# Build Models
# Cada script de ajuste acrescenta o seu modelo à lista `modelos`, de onde saem as tabelas e figuras
modelos <- list()

source("models/linear.r")
source("models/car_gaussiano.r")
source("models/sar_gaussiano.r")
source("models/car_gamma.r")

source("models/plot_efeitos.r")
source("models/table_coeficientes.r")
source("models/table_comparacao.r")
source("models/table_residuos.r")
source("models/plot_residuos.r")
source("models/car_gamma_diagnostico.r")
source("models/macros_modelos.r")

#save.image(file = "environment.rdata")

# Render Presentation
status <- system2("latexmk", c("-cd", "-pdf", "-interaction=nonstopmode", "-halt-on-error", "presentation/index.tex"))
if(status != 0) stop("Falha ao compilar a apresentação: veja presentation/index.log")
