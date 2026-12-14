# Números citados no texto dos slides de modelagem e conclusão
efeitos_car <- deframe(select(modelos$car$efeitos, covariavel, efeito))
aic <- deframe(select(comparacao, modelo, aic))

macros <- c(
	"EfeitoSB" = formata_numero(abs(efeitos_car[["SB"]]), 2),
	"EfeitoIDHM" = formata_numero(abs(efeitos_car[["IDHM"]]), 2),
	"EfeitoSalario" = formata_numero(abs(efeitos_car[["SM_mensal"]]), 2),
	"EfeitoAuxilio" = formata_numero(abs(efeitos_car[["aux_emergencial_prop"]]), 2),
	"InterceptoCAR" = formata_numero(modelos$car$intercepto$efeito, 1),
	"DesvioSB" = formata_numero(sd(base$SB), 0),
	"RQuadradoLinear" = formata_numero(summary(ajuste_linear)$r.squared * 100, 0),
	"LimiteEspacial" = formata_numero(limite_espacial, 3),
	"GanhoBoxCox" = formata_numero(aic[["CAR"]] - aic[["CAR Box-Cox"]], 0),
	"ParcelaEspacial" = formata_numero(parcela_espacial * 100, 0),
	"MoranResposta" = formata_numero(teste_moran$estimate[[1]], 2)
)

output_path <- write_txt(
	output_path = output_path,
	filename = "output/Modelagem/macros_modelos.tex",
	x = macros_latex(macros)
)

# O texto da conclusão é fixo: avisa se os resultados deixarem de sustentá-lo
significativas <- efeitos |>
	filter(modelo != "Linear") |>
	group_by(covariavel) |>
	summarise(todas = all(p_valor < 0.05), nenhuma = all(p_valor >= 0.05), sinal = unique(sign(efeito))[1], sinais = n_distinct(sign(efeito)))

stopifnot(
	"Reveja a conclusão dos slides: mudaram as covariáveis significativas em todos os modelos" =
		setequal(filter(significativas, todas)$covariavel, c("IDHM", "SB", "SM_mensal", "aux_emergencial_prop")),
	"Reveja a conclusão dos slides: alguma outra covariável passou a ser significativa" =
		setequal(filter(significativas, nenhuma)$covariavel, c("crimes_prop", "Tx_Esc_6_14", "Mort_Infantil")),
	"Reveja a conclusão dos slides: mudou o sinal de algum efeito" =
		all(filter(significativas, todas)$sinais == 1) && setequal(filter(significativas, todas, sinal < 0)$covariavel, c("IDHM", "SB")),
	"Reveja a conclusão dos slides: restou dependência espacial nos resíduos" = all(filter(testes_residuos, modelo != "Linear")$moran_p > 0.05)
)
