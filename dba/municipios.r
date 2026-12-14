# Malha municipal de Minas Gerais (IBGE, 2021). O código do IBGE é a chave de todas as junções.
municipios <- st_read("data/MG_Municipios_2021/MG_Municipios_2021.shp", quiet = TRUE) |>
	transmute(
		cod_ibge = as.integer(str_sub(CD_MUN, 1, 6)), # sem o dígito verificador, como na base de crimes
		municipio = NM_MUN,
		chave = normaliza_municipio(NM_MUN)
	) |>
	arrange(cod_ibge)

stopifnot(
	"A malha deve ter todos os municípios de Minas Gerais" = nrow(municipios) == n_municipios,
	"Há nomes de municípios repetidos após a normalização" = !anyDuplicated(municipios$chave)
)

# Contornos simplificados, só para desenhar os mapas mais rápido: a tolerância de 300 m não é visível na escala do estado
municipios_mapa <- municipios |>
	st_transform(5880) |>
	st_simplify(dTolerance = 300, preserveTopology = TRUE) |>
	select(cod_ibge)
