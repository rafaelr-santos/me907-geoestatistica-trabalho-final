# Indicadores municipais do IBGE Cidades (https://cidades.ibge.gov.br/brasil/mg/panorama)
# Pop: população estimada (2021)               | SM_mensal: salário médio mensal dos trabalhadores formais, em salários mínimos
# IDHM (2010)                                  | Mort_Infantil: óbitos por mil nascidos vivos (2020)
# SB: esgotamento sanitário adequado, % (2010) | Tx_Esc_6_14: taxa de escolarização de 6 a 14 anos, % (2010)
censo <- read_csv2("data/censo/censo.csv", show_col_types = FALSE) |>
	mutate(chave = normaliza_municipio(`Municípios`), .keep = "unused")
