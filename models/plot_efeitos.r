# Efeito de um desvio padrão de cada covariável em cada modelo, com intervalo de confiança de 95%
efeitos <- map_dfr(modelos, \(modelo) mutate(modelo$efeitos, modelo = modelo$rotulo)) |>
	mutate(
		modelo = factor(modelo, levels = map_chr(modelos, "rotulo")),
		inferior = efeito - qnorm(0.975) * erro_padrao,
		superior = efeito + qnorm(0.975) * erro_padrao
	)

ordem_covariaveis <- modelos$car$efeitos |>
	arrange(efeito) |>
	pull(covariavel)

plot <- efeitos |>
	filter(modelo != "Linear") |>
	mutate(covariavel = factor(labels_covariaveis[covariavel], levels = labels_covariaveis[ordem_covariaveis])) |>
	ggplot(aes(x = efeito, y = covariavel, color = modelo)) +
		geom_vline(xintercept = 0, linetype = "dashed", color = gray) +
		geom_pointrange(aes(xmin = inferior, xmax = superior), position = position_dodge(width = 0.6, reverse = TRUE), size = 0.25) +
		scale_color_manual(values = colors_modelos) +
		scale_x_continuous(labels = scales::label_number(decimal.mark = ",")) +
		theme_classic(base_size = 12) +
		labs(
			x = "Efeito de um desvio padrão (p.p. do total de votos de 2018)",
			y = NULL,
			color = NULL
		)

output_path <- ggsave(
	output_path = output_path,
	filename = "output/Modelagem/plot_efeitos.png",
	plot = plot,
	width = 2.2,
	height = 1.4
)
