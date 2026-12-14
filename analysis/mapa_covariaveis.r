for(variavel in names(labels_mapas)){
	plot <- base_mapa |>
		plot_mapa(
			col = variavel,
			legenda = labels_mapas[[variavel]],
			transform = if(variavel == "Pop") "log10" else "identity" # sem o log, Belo Horizonte esconde a variação dos demais
		)

	output_path <- ggsave(
		output_path = output_path,
		filename = glue("output/Exploratoria/mapa_{variavel}.png"),
		plot = plot,
		width = 2,
		height = 1.4
	)
}
