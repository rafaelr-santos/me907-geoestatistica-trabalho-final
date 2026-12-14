# Valor acumulado do Auxílio Emergencial por município (Portal da Transparência)
# A linha do cabeçalho termina com ";", o que cria uma quarta coluna vazia
auxilio_emergencial <- read_csv2(
	"data/auxilio_emergencial/beneficio.csv",
	col_select = c(`Município`, `Valor Transferido`),
	name_repair = "unique_quiet",
	show_col_types = FALSE
) |>
	transmute(
		chave = normaliza_municipio(`Município`),
		aux_emergencial = `Valor Transferido`
	)
