n_municipios <- 853

nome_bolsonaro <- "JAIR MESSIAS BOLSONARO"
nome_haddad <- "FERNANDO HADDAD"
nome_lula <- "LUIZ INÁCIO LULA DA SILVA"

# Covariáveis dos modelos, na ordem em que aparecem nos slides
levels_covariaveis <- c(
	"IDHM",
	"crimes_prop",
	"Tx_Esc_6_14",
	"SB",
	"Mort_Infantil",
	"SM_mensal",
	"aux_emergencial_prop"
)

labels_covariaveis <- c(
	"IDHM" = "IDHM",
	"crimes_prop" = "Crimes por mil habitantes",
	"Tx_Esc_6_14" = "Escolarização de 6 a 14 anos",
	"SB" = "Saneamento básico",
	"Mort_Infantil" = "Mortalidade infantil",
	"SM_mensal" = "Salário médio mensal",
	"aux_emergencial_prop" = "Auxílio emergencial por pessoa"
)

# Variáveis com mapa na apresentação e o título da legenda
labels_mapas <- c(
	"IDHM" = "IDHM",
	"Mort_Infantil" = "Óbitos por mil\nnascidos vivos",
	"Pop" = "Habitantes\n(escala log)",
	"SB" = "% da população",
	"SM_mensal" = "Salários mínimos",
	"Tx_Esc_6_14" = "% de 6 a 14 anos",
	"aux_emergencial_prop" = "R$ por habitante",
	"crimes_prop" = "Crimes por\nmil habitantes"
)
