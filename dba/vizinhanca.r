# Municípios vizinhos são os que compartilham fronteira; os pesos são binários
vizinhos <- poly2nb(municipios, row.names = as.character(municipios$cod_ibge))
pesos <- nb2listw(vizinhos, style = "B")

# O spaMM associa as linhas da matriz aos municípios pelos nomes das linhas e colunas
matriz_vizinhanca <- nb2mat(vizinhos, style = "B")
colnames(matriz_vizinhanca) <- rownames(matriz_vizinhanca)

# Maior valor que o parâmetro espacial pode assumir nos modelos CAR e SAR
limite_espacial <- 1 / max(eigen(matriz_vizinhanca, symmetric = TRUE, only.values = TRUE)$values)
