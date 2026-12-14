# Totais citados no texto dos slides
table <- tibble(
	`Ano` = c(2018, 2022),
	`Bolsonaro` = c(sum(base$bolsonaro_2018), sum(base$bolsonaro_2022)),
	`Adversário` = c(sum(base$adversario_2018), sum(base$adversario_2022)),
	`Municípios com vitória do Bolsonaro` = c(sum(base$mais_votado_2018 == "Bolsonaro"), sum(base$mais_votado_2022 == "Bolsonaro"))
)

output_path <- write_csv(
	output_path = output_path,
	filename = "output/Exploratoria/table_votos.csv",
	x = table
)

macros <- c(
	"VotosBolsonaroA" = table$Bolsonaro[1],
	"VotosHaddad" = table$`Adversário`[1],
	"VotosBolsonaroB" = table$Bolsonaro[2],
	"VotosLula" = table$`Adversário`[2],
	"VitoriasBolsonaroA" = table$`Municípios com vitória do Bolsonaro`[1],
	"VitoriasBolsonaroB" = table$`Municípios com vitória do Bolsonaro`[2],
	"MunicipiosGanhou" = sum(base$diff_2turno_bolsonaro > 0),
	"MunicipiosPerdeu" = sum(base$diff_2turno_bolsonaro < 0),
	"MunicipiosIgual" = sum(base$diff_2turno_bolsonaro == 0)
)

# Macros do LaTeX, para os números do texto acompanharem os dados (sufixo A: 2018; B: 2022)
output_path <- write_txt(
	output_path = output_path,
	filename = "output/Exploratoria/macros_votos.tex",
	x = macros_latex(map_chr(macros, formata_numero))
)
