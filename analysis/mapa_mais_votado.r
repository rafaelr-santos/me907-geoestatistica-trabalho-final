for(ano in c(2018, 2022)){
	plot <- base_mapa |>
		plot_mapa(
			col = glue("mais_votado_{ano}"),
			legenda = "Mais votado",
			escala = scale_fill_manual(values = colors_candidatos)
		)

	output_path <- ggsave(
		output_path = output_path,
		filename = glue("output/Exploratoria/mapa_mais_votado_{ano}.png"),
		plot = plot,
		width = 2,
		height = 1.4
	)
}
