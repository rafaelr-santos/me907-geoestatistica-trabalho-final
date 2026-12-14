plot <- base |>
	ggplot(aes(x = diff_2turno_bolsonaro_prop)) +
		geom_density(fill = blue, alpha = 0.3) +
		geom_vline(xintercept = 1, linetype = "dashed", color = gray) +
		scale_x_continuous(labels = scales::label_number(decimal.mark = ",")) +
		labs(
			x = "Variável resposta",
			y = "Densidade"
		)

output_path <- ggsave(
	output_path = output_path,
	filename = "output/Modelagem/densidade_resposta.png",
	plot = plot,
	width = 1.8,
	height = 1.1
)
