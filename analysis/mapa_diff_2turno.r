plot <- base_mapa |>
	plot_mapa(
		col = "diff_2turno_bolsonaro_prop",
		legenda = "Variável\nresposta",
		escala = escala_resposta()
	)

output_path <- ggsave(
	output_path = output_path,
	filename = "output/Exploratoria/mapa_diff_2turno.png",
	plot = plot,
	width = 2,
	height = 1.4
)
