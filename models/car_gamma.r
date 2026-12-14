# CAR com resposta Gama e ligação log: o efeito espacial entra como efeito aleatório de cada município
ajuste_gamma <- fitme(
	formula_modelo("diff_2turno_bolsonaro_prop", extra = "adjacency(1 | cod_ibge)"),
	data = base_modelo,
	family = Gamma(link = "log"),
	adjMatrix = matriz_vizinhanca
)

rho <- get_ranPars(ajuste_gamma, which = "corrPars")[[1]]$rho
variancia_espacial <- as.numeric(VarCorr(ajuste_gamma)[1, "Variance"])
phi <- residVar(ajuste_gamma, which = "phi")[1]

# Resíduos na escala log, descontando só as covariáveis. Com phi tão pequeno, a Gama é quase uma lognormal, cuja covariância é a soma da
# parte espacial com a residual
identidade <- diag(nrow(base_modelo))
tendencia <- as.numeric(model.matrix(formula_modelo("diff_2turno_bolsonaro_prop"), base_modelo) %*% fixef(ajuste_gamma))
covariancia <- variancia_espacial * solve(identidade - rho * matriz_vizinhanca) + phi * identidade

modelos$car_gamma <- monta_modelo(
	rotulo = "CAR Gama",
	coeficientes = summary(ajuste_gamma, details = list(p_value = TRUE), verbose = FALSE)$beta_table,
	escala = 1, # com a ligação log, o coeficiente já é a variação relativa
	log_verossimilhanca = as.numeric(logLik(ajuste_gamma)),
	n_parametros = length(levels_covariaveis) + 4,
	parametro_espacial = rho,
	residuos = solve(raiz_matriz(covariancia), log(base_modelo$diff_2turno_bolsonaro_prop) - tendencia),
	tendencia = exp(tendencia),
	inversa = exp,
	neutro = 0
)

# Parcela da variância, fora a das covariáveis, que fica no efeito aleatório dos municípios
parcela_espacial <- 1 - phi / mean(diag(covariancia))
