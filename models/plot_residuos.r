# Resíduos branqueados e padronizados dos modelos espaciais: contra os valores ajustados e contra os quantis da normal
plot_data <- map_dfr(modelos[c("car", "car_box_cox", "car_gamma")], \(ajuste) tibble(
	modelo = ajuste$rotulo,
	ajustado = ajuste$tendencia,
	residuo = as.numeric(scale(ajuste$residuos))
)) |>
	mutate(modelo = fct_inorder(modelo))

tema <- list(
	theme_classic(base_size = 10),
	theme(strip.background = element_blank(), strip.text = element_text(face = "bold")),
	facet_wrap(vars(modelo))
)

plot <- gridExtra::arrangeGrob(
	plot_data |>
		ggplot(aes(x = ajustado, y = residuo)) +
			geom_hline(yintercept = 0, linetype = "dashed", color = gray) +
			geom_point(size = 0.5, alpha = 0.4) +
			geom_smooth(method = "loess", formula = y ~ x, se = FALSE, color = red, linewidth = 0.6) +
			scale_x_continuous(n.breaks = 3, labels = scales::label_number(accuracy = 0.01, decimal.mark = ",")) +
			tema +
			labs(x = "Valor ajustado pelas covariáveis", y = "Resíduo"),
	plot_data |>
		ggplot(aes(sample = residuo)) +
			geom_abline(linetype = "dashed", color = red) +
			geom_qq(size = 0.5, alpha = 0.4) +
			tema +
			labs(x = "Quantis da normal", y = "Resíduo"),
	ncol = 1
)

output_path <- ggsave(
	output_path = output_path,
	filename = "output/Modelagem/plot_residuos.png",
	plot = plot,
	width = 2,
	height = 1.45
)
