# Escalonamento multidimensional clássico dos municípios, com a distância euclidiana entre as covariáveis padronizadas
mds <- cmdscale(dist(base_modelo[levels_covariaveis]), k = 2, eig = TRUE)
explicado <- mds$eig[1:2] / sum(pmax(mds$eig, 0)) * 100

# O sinal de cada coordenada é arbitrário: a primeira cresce com o IDHM e a segunda, com os crimes
coordenadas <- mds$points %*% diag(sign(c(cor(mds$points[, 1], base$IDHM), cor(mds$points[, 2], base$crimes_prop))))

plot_data <- base |>
	mutate(coordenada_1 = coordenadas[, 1], coordenada_2 = coordenadas[, 2])

# Setas: correlação de cada covariável com as coordenadas
setas <- cor(base[levels_covariaveis], coordenadas) |>
	as.data.frame() |>
	rownames_to_column("covariavel") |>
	mutate(covariavel = str_wrap(labels_covariaveis[covariavel], 18), across(c(V1, V2), ~ .x * 4))

plot <- plot_data |>
	ggplot(aes(x = coordenada_1, y = coordenada_2)) +
		geom_point(aes(fill = diff_2turno_bolsonaro_prop), shape = 21, color = "grey60", stroke = 0.2, size = 1.6) +
		geom_segment(data = setas, aes(x = 0, y = 0, xend = V1, yend = V2), arrow = arrow(length = unit(0.15, "cm"))) +
		ggrepel::geom_label_repel(
			data = setas, aes(x = V1, y = V2, label = covariavel),
			size = 2.6, lineheight = 0.9, label.padding = 0.12, fill = alpha("white", 0.85), segment.size = 0.2, seed = 1
		) +
		escala_resposta() +
		scale_x_continuous(labels = scales::label_number(accuracy = 0.1, decimal.mark = ",")) +
		labs(
			x = glue("Coordenada 1 ({round(explicado[1])}% da variação)"),
			y = glue("Coordenada 2 ({round(explicado[2])}%)"),
			fill = "Variável\nresposta"
		)

output_path <- ggsave(
	output_path = output_path,
	filename = "output/Exploratoria/mds_covariaveis.png",
	plot = plot,
	width = 2,
	height = 1.4
)

plot <- municipios_mapa |>
	junta_municipio(select(plot_data, cod_ibge, coordenada_1), by = "cod_ibge") |>
	plot_mapa(col = "coordenada_1", legenda = "Coordenada 1")

output_path <- ggsave(
	output_path = output_path,
	filename = "output/Exploratoria/mapa_mds_coordenada_1.png",
	plot = plot,
	width = 2,
	height = 1.4
)
