# Uma linha por município, com a resposta e as covariáveis
base <- municipios |>
	st_drop_geometry() |>
	junta_municipio(votos, by = "chave") |>
	junta_municipio(censo, by = "chave") |>
	junta_municipio(auxilio_emergencial, by = "chave") |>
	junta_municipio(crimes, by = "cod_ibge") |>
	mutate(
		aux_emergencial_prop = aux_emergencial / Pop,
		crimes_prop = crimes / Pop * 1000
	)

stopifnot(
	"A base deve ter uma linha por município, na ordem da malha" = identical(base$cod_ibge, municipios$cod_ibge),
	"Há valores ausentes na base" = !anyNA(base)
)

base_mapa <- junta_municipio(municipios_mapa, base, by = "cod_ibge")

# data.frame simples para os modelos, com as covariáveis padronizadas (média 0 e desvio padrão 1) para os efeitos serem comparáveis entre si.
# cod_ibge identifica o efeito espacial de cada município no spaMM
base_modelo <- as.data.frame(base) |>
	mutate(
		cod_ibge = factor(cod_ibge),
		across(all_of(levels_covariaveis), ~ as.numeric(scale(.x)))
	)
