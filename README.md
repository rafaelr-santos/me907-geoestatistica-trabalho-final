# Votação de Bolsonaro em Minas Gerais: o que mudou entre 2018 e 2022

Análise espacial, em R, dos fatores socioeconômicos associados à variação dos votos de Jair Bolsonaro entre o 2° turno de 2018 e o de 2022 nos 853 municípios de Minas Gerais.

Trabalho final da disciplina ME907 - Geoestatística (IMECC), apresentado em dezembro de 2022 e revisado em 2026.

**[Ver a apresentação (PDF)](presentation/index.pdf)**

![Mapa da variação dos votos entre os dois turnos](output/Exploratoria/mapa_diff_2turno.png)

*Azul: Bolsonaro ganhou votos entre 2018 e 2022. Vermelho: perdeu. O valor 1,05 indica um ganho equivalente a 5% do total de votos do município em 2018.*

## Principais resultados

- **A variação dos votos é fortemente regional:** municípios vizinhos mudaram de forma parecida (I de Moran de 0,42).
- **No município médio, houve ganho** de 2,3 pontos percentuais (p.p.) do total de votos de 2018.
- **Associados a um ganho menor:** saneamento básico (-0,84 p.p. por desvio padrão) e IDHM (-0,46).
- **Associados a um ganho maior:** auxílio emergencial por pessoa (+0,36) e salário médio (+0,33).
- **Sem evidência de associação:** crimes violentos, escolarização e mortalidade infantil.

Os valores são do modelo CAR sem transformação. As quatro associações aparecem nos cinco modelos espaciais ajustados, mas só a do saneamento tem evidência forte.

São associações entre municípios: não indicam causa nem descrevem o comportamento de cada eleitor. As demais limitações estão no fim da apresentação.

## Métodos

Teste de Moran, escalonamento multidimensional, transformação de Box-Cox e modelos CAR e SAR gaussianos (`spatialreg`) e CAR com resposta Gama (`spaMM`), comparados a uma regressão linear.

A versão de 2022 juntava as bases pela posição das linhas, o que trocava os dados de cerca de metade dos municípios. Os resultados aqui já estão corrigidos e diferem dos apresentados na época.

## Estrutura

| Pasta | Conteúdo |
|---|---|
| `main.r` | Executa tudo, na ordem |
| `functions/` | Funções auxiliares |
| `dba/` | Leitura, limpeza e junção das bases |
| `analysis/` | Análise exploratória e testes |
| `models/` | Ajuste, comparação e diagnóstico dos modelos |
| `output/` | Figuras e tabelas geradas |
| `presentation/` | Apresentação em LaTeX (Beamer) |

## Como compilar a apresentação

Não precisa das bases nem do R, porque as figuras e tabelas já estão em `output/`. Requer uma distribuição LaTeX com `latexmk` (MiKTeX ou TeX Live).

```
cd presentation
latexmk -pdf index.tex
```

## Como refazer a análise

### 1. Instalar os pacotes

Testado com R 4.4.1.

```r
install.packages(c(
  "tidyverse", "glue", "sf", "spdep", "spatialreg", "spaMM",
  "GGally", "ggrepel", "gridExtra", "knitr", "stringi", "MASS"
))
```

### 2. Baixar as bases

As bases são públicas, mas não estão no repositório. Coloque cada uma no caminho indicado:

| Base | Fonte | Caminho |
|---|---|---|
| Votação por seção, 2018 | [TSE](https://cdn.tse.jus.br/estatistica/sead/odsele/votacao_secao/votacao_secao_2018_BR.zip) | `data/votacao_secao_2018_BR/votacao_secao_2018_BR.csv` |
| Votação por seção, 2022 | [TSE](https://cdn.tse.jus.br/estatistica/sead/odsele/votacao_secao/votacao_secao_2022_BR.zip) | `data/votacao_secao_2022_BR/votacao_secao_2022_BR.csv` |
| Malha municipal de MG, 2021 | [IBGE](https://www.ibge.gov.br/geociencias/organizacao-do-territorio/malhas-territoriais/15774-malhas.html) | `data/MG_Municipios_2021/MG_Municipios_2021.shp` (com os arquivos que o acompanham) |
| Indicadores municipais | [IBGE Cidades](https://cidades.ibge.gov.br/brasil/mg/panorama) | `data/censo/censo.csv` |
| Crimes violentos | [Sejusp-MG](https://www.seguranca.mg.gov.br/index.php/transparencia/dados-abertos) | `data/crimes2018_2022/crimes2018_2022.csv` |
| Auxílio Emergencial | [Portal da Transparência](https://portaldatransparencia.gov.br/beneficios) | `data/auxilio_emergencial/beneficio.csv` |

Três arquivos precisam ser montados. Todos são separados por ponto e vírgula, com vírgula decimal:

- **`censo.csv`** (UTF-8), uma linha por município, com as colunas:
  - `Municípios`: nome;
  - `Pop`: população estimada (2021);
  - `SM_mensal`: salário médio mensal dos trabalhadores formais, em salários mínimos;
  - `IDHM`: índice de desenvolvimento humano municipal (2010);
  - `Mort_Infantil`: óbitos por mil nascidos vivos (2020);
  - `SB`: esgotamento sanitário adequado, em % (2010);
  - `Tx_Esc_6_14`: taxa de escolarização de 6 a 14 anos, em % (2010).
- **`beneficio.csv`** (UTF-8), uma linha por município, com as colunas `Município` e `Valor Transferido` (total acumulado).
- **`crimes2018_2022.csv`** (Latin-1), com as colunas `Registros`, `Natureza`, `Município`, `Cod IBGE` (6 dígitos), `Mês` e `Ano`. Use o período de janeiro de 2018 a setembro de 2022. Hoje a Sejusp divide os anos em arquivos diferentes dos de 2022, então é preciso juntá-los e filtrar.

As fontes revisam os dados com o tempo, por isso pode haver pequenas diferenças em relação aos resultados publicados.

### 3. Executar

Na raiz do projeto, some os votos por município (só na primeira vez; lê cerca de 3 GB):

```
Rscript dba/load.r
```

Depois, gere as figuras, as tabelas e a apresentação, em cerca de 2 minutos:

```
Rscript main.r
```

O texto da conclusão é fixo. Se os novos dados mudarem os resultados que ele descreve, o `main.r` para e avisa.

## Autor

Rafael Ribeiro Santos
