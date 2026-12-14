centroides <- municipios_mapa |>
	st_geometry() |>
	st_centroid() |>
	st_coordinates()

# Cada par de vizinhos aparece uma única vez
ligacoes <- tibble(
	i = rep(seq_along(vizinhos), card(vizinhos)),
	j = unlist(vizinhos)
) |>
	filter(i < j) |>
	mutate(
		x = centroides[i, 1], y = centroides[i, 2],
		xend = centroides[j, 1], yend = centroides[j, 2]
	)

plot <- ggplot() +
	geom_sf(data = municipios_mapa, fill = NA, color = "grey60", linewidth = 0.15) +
	geom_segment(data = ligacoes, aes(x = x, y = y, xend = xend, yend = yend), color = blue, linewidth = 0.2) +
	theme_void()

output_path <- ggsave(
	output_path = output_path,
	filename = "output/Moran/mapa_vizinhanca.png",
	plot = plot,
	width = 2,
	height = 1.5
)
