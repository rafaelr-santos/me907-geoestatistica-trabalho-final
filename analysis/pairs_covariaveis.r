plot <- base |>
	select(
		`Crimes` = crimes_prop,
		`Aux. Emergencial` = aux_emergencial_prop,
		`Sal. Mensal` = SM_mensal,
		`Tx. Esc. 6-14` = Tx_Esc_6_14,
		`San. Básico` = SB,
		`Mort. Infantil` = Mort_Infantil,
		`IDHM` = IDHM
	) |>
	ggpairs(
		lower = list(continuous = wrap("points", size = 0.3, alpha = 0.3)),
		upper = list(continuous = wrap("cor", size = 3))
	) +
	theme_bw(base_size = 8) +
	theme(
		panel.grid = element_blank(),
		axis.text = element_text(size = 5),
		axis.text.x = element_text(angle = 45, hjust = 1)
	)

output_path <- ggsave(
	output_path = output_path,
	filename = "output/Exploratoria/pairs_covariaveis.png",
	plot = plot,
	width = 2.2,
	height = 1.8
)
