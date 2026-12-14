teste_moran <- moran.test(base$diff_2turno_bolsonaro_prop, pesos, alternative = "two.sided")

table <- tibble(
	`I de Moran` = formata_numero(teste_moran$estimate[["Moran I statistic"]], 3),
	`Valor esperado` = formata_numero(teste_moran$estimate[["Expectation"]], 3),
	`Desvio padrão` = formata_numero(sqrt(teste_moran$estimate[["Variance"]]), 3),
	`Estatística $z$` = formata_numero(teste_moran$statistic[[1]], 1),
	`Valor-p` = formata_p(teste_moran$p.value)
)

output_path <- write_txt(
	output_path = output_path,
	filename = "output/Moran/table_moran.tex",
	x = kable(table, align = rep("c", 5))
)
