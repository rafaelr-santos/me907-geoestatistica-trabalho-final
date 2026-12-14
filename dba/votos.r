# Votos do 2° turno por município e candidato (gerado por dba/load.r)
votos_candidatos <- read_csv("data/votos_2turno_mg.csv", show_col_types = FALSE) |>
	mutate(chave = normaliza_municipio(NM_MUNICIPIO))

votos_ano <- function(ano){
	votos_candidatos |>
		filter(ANO_ELEICAO == ano) |>
		group_by(chave) |>
		summarise(
			total = sum(QT_VOTOS), # inclui brancos e nulos
			bolsonaro = sum(QT_VOTOS[NM_VOTAVEL == nome_bolsonaro]),
			adversario = sum(QT_VOTOS[NM_VOTAVEL %in% c(nome_haddad, nome_lula)])
		) |>
		rename_with(~ glue("{.x}_{ano}"), -chave)
}

# Variável resposta: saldo de votos do Bolsonaro entre os 2° turnos, em proporção do total de votos de 2018.
# Igual a 1 se ele teve a mesma votação; 1,05 se ganhou votos equivalentes a 5% do total de 2018.
votos <- junta_municipio(votos_ano(2018), votos_ano(2022), by = "chave") |>
	mutate(
		diff_2turno_bolsonaro = bolsonaro_2022 - bolsonaro_2018,
		diff_2turno_bolsonaro_prop = (total_2018 + diff_2turno_bolsonaro) / total_2018,
		mais_votado_2018 = ifelse(bolsonaro_2018 > adversario_2018, "Bolsonaro", "Haddad"),
		mais_votado_2022 = ifelse(bolsonaro_2022 > adversario_2022, "Bolsonaro", "Lula")
	)
