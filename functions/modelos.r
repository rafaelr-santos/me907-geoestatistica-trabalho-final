# Fórmula com todas as covariáveis; `resposta` é o lado esquerdo, em texto
formula_modelo <- function(resposta, extra = NULL){
	reformulate(c(levels_covariaveis, extra), response = str2lang(resposta))
}

# Raiz quadrada simétrica de uma matriz positiva definida
raiz_matriz <- function(x){
	decomposicao <- eigen(x, symmetric = TRUE)
	decomposicao$vectors %*% (sqrt(decomposicao$values) * t(decomposicao$vectors))
}

# Formato comum dos modelos, usado por todas as tabelas e figuras.
#
# efeitos: efeito de um desvio padrão de cada covariável sobre a resposta, em pontos percentuais (p.p.) do total de votos de 2018.
#   `escala` converte o coeficiente para a escala da resposta em torno de 1 (mesma votação nos dois anos), em que está a maioria dos municípios.
# intercepto: variação esperada dos votos (p.p.) no município com todas as covariáveis na média, já que elas são padronizadas.
#   `inversa` leva o intercepto à escala da resposta e `neutro` é o valor dele que corresponde à mesma votação nos dois anos (resposta 1);
#   o valor-p testa se o intercepto difere de `neutro`, e não de zero.
# log_verossimilhanca: sempre na escala da resposta original, para os AIC serem comparáveis.
# residuos: branqueados, isto é, sem a correlação espacial prevista pelo modelo. Se o modelo estiver correto, são independentes.
monta_modelo <- function(
	rotulo,
	coeficientes,
	escala,
	log_verossimilhanca,
	n_parametros,
	parametro_espacial,
	residuos,
	tendencia,
	inversa = identity,
	neutro = 1
){
	intercepto <- coeficientes["(Intercept)", 1]
	erro_intercepto <- coeficientes["(Intercept)", 2]
	extremos <- sort(inversa(intercepto + c(-1, 1) * qnorm(0.975) * erro_intercepto))

	list(
		rotulo = rotulo,
		efeitos = tibble(
			covariavel = levels_covariaveis,
			efeito = coeficientes[levels_covariaveis, 1] * escala * 100,
			erro_padrao = coeficientes[levels_covariaveis, 2] * abs(escala) * 100,
			p_valor = coeficientes[levels_covariaveis, 4]
		),
		intercepto = tibble(
			covariavel = "(Intercept)",
			efeito = (inversa(intercepto) - 1) * 100,
			inferior = (extremos[1] - 1) * 100,
			superior = (extremos[2] - 1) * 100,
			p_valor = 2 * pnorm(-abs(intercepto - neutro) / erro_intercepto)
		),
		log_verossimilhanca = log_verossimilhanca,
		n_parametros = n_parametros,
		parametro_espacial = parametro_espacial,
		residuos = as.numeric(residuos),
		tendencia = as.numeric(tendencia)
	)
}

# Ajusta o modelo autorregressivo gaussiano (CAR ou SAR) para a resposta elevada a `lambda` (1: sem transformação)
ajusta_autorregressivo <- function(familia, lambda = 1){
	y <- base_modelo$diff_2turno_bolsonaro_prop

	ajuste <- spautolm(
		formula_modelo(glue("I(diff_2turno_bolsonaro_prop^({lambda}))")),
		data = base_modelo,
		listw = pesos,
		family = familia
	)

	tendencia <- ajuste$fit$signal_trend
	filtro <- diag(length(y)) - ajuste$lambda * matriz_vizinhanca

	# Covariância de y: no SAR é proporcional a (filtro' filtro)^-1 e no CAR, a filtro^-1
	if(familia == "CAR") filtro <- raiz_matriz(filtro)

	monta_modelo(
		rotulo = if(lambda == 1) familia else paste(familia, "Box-Cox"),
		coeficientes = summary(ajuste)$Coef,
		escala = 1 / lambda, # derivada da transformação inversa em y = 1
		log_verossimilhanca = as.numeric(logLik(ajuste)) + sum(log(abs(lambda) * y^(lambda - 1))), # com o jacobiano da transformação
		n_parametros = length(levels_covariaveis) + 3,
		parametro_espacial = unname(ajuste$lambda),
		residuos = filtro %*% (y^lambda - tendencia),
		tendencia = tendencia^(1 / lambda),
		inversa = \(x) x^(1 / lambda)
	)
}
