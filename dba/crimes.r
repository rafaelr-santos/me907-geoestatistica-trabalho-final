# Registros de crimes violentos entre janeiro de 2018 e setembro de 2022 (Sejusp-MG), somando todas as naturezas
crimes <- read_csv2(
	"data/crimes2018_2022/crimes2018_2022.csv",
	locale = locale(encoding = "latin1", decimal_mark = ",", grouping_mark = "."),
	show_col_types = FALSE
) |>
	group_by(cod_ibge = as.integer(`Cod IBGE`)) |>
	summarise(crimes = sum(Registros))
