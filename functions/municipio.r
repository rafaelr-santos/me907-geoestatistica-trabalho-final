# Grafias que diferem do nome oficial do IBGE, já normalizadas
grafias_municipios <- c(
	"BRASOPOLIS" = "BRAZOPOLIS",
	"DONAEUSEBIA" = "DONAEUZEBIA",
	"SAOTHOMEDASLETRAS" = "SAOTOMEDASLETRAS"
)

# Chave do município a partir do nome: maiúsculas, sem acentos, espaços ou pontuação
normaliza_municipio <- function(nome){
	nome |>
		stringi::stri_trans_general("Latin-ASCII") |>
		str_to_upper() |>
		str_remove_all("[^A-Z]") |>
		recode(!!!grafias_municipios)
}

# Junta `y` a `x` pela chave `by`, exigindo correspondência de um para um. As bases vêm em ordens diferentes (o IBGE ordena pelo código e
# as demais por nome), então nunca se deve juntar por posição.
junta_municipio <- function(x, y, by){
	inner_join(x, y, by = by, relationship = "one-to-one", unmatched = "error")
}
