# Resíduos usuais do modelo Gama, que descontam também o efeito aleatório de cada município. Como quase toda a variação fica nesse efeito, e ele
# é encolhido em direção a zero, o que sobra cresce com o valor ajustado mesmo que o modelo esteja correto.
plot_data <- tibble(
	ajustado = as.numeric(fitted(ajuste_gamma)),
	residuo = as.numeric(scale(residuals(ajuste_gamma)))
)

plot <- plot_data |>
	ggplot(aes(x = ajustado, y = residuo)) +
		geom_hline(yintercept = 0, linetype = "dashed", color = gray) +
		geom_point(size = 0.7, alpha = 0.4) +
		geom_smooth(method = "loess", formula = y ~ x, se = FALSE, color = red, linewidth = 0.8) +
		scale_x_continuous(labels = scales::label_number(accuracy = 0.01, decimal.mark = ",")) +
		scale_y_continuous(labels = scales::label_number(accuracy = 0.1, decimal.mark = ",")) +
		labs(
			x = "Valor ajustado (com o efeito do município)",
			y = "Resíduo"
		)

output_path <- ggsave(
	output_path = output_path,
	filename = "output/Modelagem/car_gamma_diagnostico.png",
	plot = plot,
	width = 1.8,
	height = 0.95
)
