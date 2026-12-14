# Mapa coroplético dos municípios. Para variáveis contínuas usa a escala viridis; passe `escala` para trocar.
plot_mapa <- function(data, col, legenda, escala = NULL, transform = "identity"){
	if(is.null(escala)){
		escala <- scale_fill_viridis_c(
			transform = transform,
			labels = scales::label_number(big.mark = ".", decimal.mark = ",")
		)
	}

	data |>
		ggplot(aes(fill = .data[[col]])) +
			geom_sf(color = "grey20", linewidth = 0.08) +
			escala +
			theme_void(base_size = 14) +
			labs(fill = legenda)
}

# Escala divergente da variável resposta. Azul: Bolsonaro ganhou votos entre 2018 e 2022; vermelho: perdeu
escala_resposta <- function(){
	scale_fill_gradient2(
		low = red,
		mid = "white",
		high = blue,
		midpoint = 1,
		labels = scales::label_number(accuracy = 0.01, decimal.mark = ",")
	)
}
