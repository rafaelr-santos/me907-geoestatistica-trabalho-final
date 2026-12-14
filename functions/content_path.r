# Todo arquivo gerado é registrado em `output_path`, uma lista aninhada que espelha a pasta output/:
# output/Moran/teste_moran.txt fica em output_path$Moran$teste_moran
registra_saida <- function(output_path, filename){
	partes <- str_split_1(filename, "/")[-1]
	partes[length(partes)] <- tools::file_path_sans_ext(partes[length(partes)])

	modifyList(output_path, reduce(rev(partes), \(valor, nome) setNames(list(valor), nome), .init = filename))
}

cria_pasta <- function(filename) dir.create(dirname(filename), recursive = TRUE, showWarnings = FALSE)

ggsave <- function(
	output_path,
	filename,
	units = "px",
	width = 1,
	height = 1,
	dpi = "retina",
	width.base = 1200,
	height.base = 1000,
	...
){
	ggplot2::ggsave(
		...,
		filename = filename,
		width = width.base * width,
		height = height.base * height,
		dpi = dpi,
		units = units,
		create.dir = TRUE
	)

	registra_saida(output_path, filename)
}

write_csv <- function(output_path, filename, x){
	cria_pasta(filename)
	readr::write_csv(x, filename)

	registra_saida(output_path, filename)
}

# Linhas de texto: tabelas e macros do LaTeX
write_txt <- function(output_path, filename, x){
	cria_pasta(filename)
	writeLines(enc2utf8(x), filename, useBytes = TRUE)

	registra_saida(output_path, filename)
}
