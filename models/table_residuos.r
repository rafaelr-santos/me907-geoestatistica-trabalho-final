# Nos resíduos branqueados não deve restar dependência espacial (Moran) e, nos modelos gaussianos, eles devem ser normais (Shapiro-Wilk)
testes_residuos <- map_dfr(modelos, function(modelo){
	teste_moran_residuos <- moran.test(modelo$residuos, pesos, alternative = "two.sided")
	teste_shapiro <- shapiro.test(modelo$residuos)

	tibble(
		modelo = modelo$rotulo,
		moran = teste_moran_residuos$estimate[[1]],
		moran_p = teste_moran_residuos$p.value,
		shapiro = teste_shapiro$statistic[[1]],
		shapiro_p = teste_shapiro$p.value
	)
})

table <- testes_residuos |>
	transmute(
		`Modelo` = modelo,
		`I de Moran` = formata_numero(moran, 3),
		`Valor-p (Moran)` = formata_p(moran_p),
		`W de Shapiro` = formata_numero(shapiro, 3),
		`Valor-p (Shapiro)` = formata_p(shapiro_p)
	)

output_path <- write_txt(
	output_path = output_path,
	filename = "output/Modelagem/table_residuos.tex",
	x = kable(table)
)
