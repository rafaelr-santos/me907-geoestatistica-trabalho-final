comparacao <- map_dfr(modelos, \(ajuste) tibble(
	modelo = ajuste$rotulo,
	parametro_espacial = ajuste$parametro_espacial,
	n_parametros = ajuste$n_parametros,
	log_verossimilhanca = ajuste$log_verossimilhanca,
	aic = -2 * ajuste$log_verossimilhanca + 2 * ajuste$n_parametros
)) |>
	mutate(delta_aic = aic - min(aic)) |>
	arrange(aic)

table <- comparacao |>
	transmute(
		`Modelo` = modelo,
		`Parâm. espacial` = ifelse(is.na(parametro_espacial), "--", formata_numero(parametro_espacial, 3)),
		`N° de parâm.` = n_parametros,
		`Log-veross.` = formata_numero(log_verossimilhanca, 1),
		`AIC` = formata_numero(aic, 1),
		`$\\Delta$AIC` = formata_numero(delta_aic, 1)
	)

output_path <- write_txt(
	output_path = output_path,
	filename = "output/Modelagem/table_comparacao.tex",
	x = kable(table)
)
