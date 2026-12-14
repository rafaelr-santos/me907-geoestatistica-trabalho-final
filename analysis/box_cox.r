# A normalidade é uma suposição sobre os erros, então a transformação é escolhida com as covariáveis no modelo.
# MASS:: em vez de library(MASS), que esconderia o select do dplyr
box_cox <- MASS::boxcox(formula_modelo("diff_2turno_bolsonaro_prop"), data = base_modelo, lambda = seq(-5, 2, 0.001), plotit = FALSE) |>
	as_tibble() |>
	rename(lambda = x, log_verossimilhanca = y)

lambda_estimado <- box_cox$lambda[which.max(box_cox$log_verossimilhanca)]
limite_ic <- max(box_cox$log_verossimilhanca) - qchisq(0.95, 1) / 2

# Inteiro mais próximo da estimativa: é a transformação usada nos modelos gaussianos
lambda_box_cox <- round(lambda_estimado)
stopifnot("O lambda arredondado está fora do intervalo de confiança" = box_cox$log_verossimilhanca[which.min(abs(box_cox$lambda - lambda_box_cox))] >= limite_ic)

plot <- box_cox |>
	ggplot(aes(x = lambda, y = log_verossimilhanca)) +
		geom_hline(yintercept = limite_ic, linetype = "dotted", color = gray) +
		geom_vline(xintercept = lambda_estimado, linetype = "dashed", color = red) +
		geom_line(linewidth = 0.8) +
		annotate("text", x = -5, y = limite_ic, label = "IC 95%", hjust = 0, vjust = -0.5, size = 3.5) +
		labs(
			subtitle = glue("λ estimado = {format(lambda_estimado, digits = 3, decimal.mark = ',')}; λ utilizado = {lambda_box_cox}"),
			x = "λ",
			y = "Log-verossimilhança"
		)

output_path <- ggsave(
	output_path = output_path,
	filename = "output/Modelagem/box_cox.png",
	plot = plot,
	width = 1.8,
	height = 1.2
)
