# O intercepto vem na primeira linha, como ponto de partida dos efeitos
coeficientes <- map_dfr(modelos, \(ajuste) mutate(ajuste$intercepto, modelo = ajuste$rotulo)) |>
	bind_rows(mutate(efeitos, modelo = as.character(modelo))) |>
	mutate(termo = coalesce(labels_covariaveis[covariavel], "Intercepto (município médio)"))

# Linha separando o intercepto das covariáveis
separa_intercepto <- function(tabela) str_replace(tabela, "(\\\\midrule\n[^\n]*\n)", "\\1\\\\midrule\n")

# Detalhe do CAR sem transformação, o modelo usado na interpretação
table <- coeficientes |>
	filter(modelo == "CAR") |>
	transmute(
		`Covariável` = termo,
		`1 d.p.` = map_chr(covariavel, ~ if(.x == "(Intercept)") "--" else formata_numero(sd(base[[.x]]), 2)),
		`Efeito` = formata_numero(efeito, 2),
		`IC 95\\%` = glue("[{formata_numero(inferior, 2)}; {formata_numero(superior, 2)}]"),
		`Valor-p` = formata_p(p_valor)
	)

output_path <- write_txt(
	output_path = output_path,
	filename = "output/Modelagem/table_coeficientes_car.tex",
	x = separa_intercepto(kable(table))
)

# Todos os modelos lado a lado
table <- coeficientes |>
	transmute(
		`Covariável` = termo,
		modelo,
		valor = paste0(formata_numero(efeito, 2), "\\makebox[1.5em][l]{", estrelas(p_valor), "}")
	) |>
	pivot_wider(names_from = modelo, values_from = valor)

output_path <- write_txt(
	output_path = output_path,
	filename = "output/Modelagem/table_coeficientes_modelos.tex",
	x = separa_intercepto(kable(table))
)
