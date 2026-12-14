# Regressão linear sem efeito espacial, como referência
ajuste_linear <- lm(formula_modelo("diff_2turno_bolsonaro_prop"), data = base_modelo)

modelos$linear <- monta_modelo(
	rotulo = "Linear",
	coeficientes = summary(ajuste_linear)$coefficients,
	escala = 1,
	log_verossimilhanca = as.numeric(logLik(ajuste_linear)),
	n_parametros = length(levels_covariaveis) + 2,
	parametro_espacial = NA,
	residuos = resid(ajuste_linear),
	tendencia = fitted(ajuste_linear)
)
