formata_numero <- function(x, digits = 0){
	formatC(x, format = "f", digits = digits, big.mark = ".", decimal.mark = ",") |>
		str_replace("^-", "$-$")
}

formata_p <- function(p) ifelse(p < 0.001, "$<$0,001", formata_numero(p, 3))

estrelas <- function(p) case_when(p < 0.001 ~ "***", p < 0.01 ~ "**", p < 0.05 ~ "*", TRUE ~ "")

# Vetor nomeado de textos -> \newcommand, para os números citados nos slides acompanharem os dados
macros_latex <- function(x) paste0("\\newcommand{\\", names(x), "}{", x, "}")

# Só o ambiente tabular; título e notas ficam no slide
kable <- function(x, align = c("l", rep("r", ncol(x) - 1))){
	knitr::kable(x, format = "latex", booktabs = TRUE, linesep = "", escape = FALSE, align = align) |>
		as.character() |>
		str_trim()
}
