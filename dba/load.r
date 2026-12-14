# Carga dos votos por seção do TSE (~1,5 GB por ano): soma os votos do 2° turno por município de Minas Gerais e candidato e grava em
# data/votos_2turno_mg.csv, de onde o main.r lê. Só precisa ser executado uma vez.
#
# Fonte: https://dadosabertos.tse.jus.br/dataset/ (votação por seção, arquivos BR de 2018 e 2022)
library(tidyverse)
library(glue)

le_votos <- function(ano){
	read_csv2_chunked(
		glue("data/votacao_secao_{ano}_BR/votacao_secao_{ano}_BR.csv"),
		chunk_size = 1000000,
		callback = DataFrameCallback$new(function(x, pos) dplyr::filter(x, SG_UF == "MG", NR_TURNO == "2")),
		col_types = cols_only(
			ANO_ELEICAO = "i",
			SG_UF = "c",
			NR_TURNO = "c",
			NM_MUNICIPIO = "c",
			NM_VOTAVEL = "c",
			QT_VOTOS = "i"
		),
		locale = locale(encoding = "latin1", decimal_mark = ",", grouping_mark = ".")
	) |>
		count(ANO_ELEICAO, NM_MUNICIPIO, NM_VOTAVEL, wt = QT_VOTOS, name = "QT_VOTOS")
}

map_dfr(c(2018, 2022), le_votos) |>
	readr::write_csv("data/votos_2turno_mg.csv")
