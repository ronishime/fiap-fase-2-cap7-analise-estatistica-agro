# RonaldoNishime_RM571759_fase2_cap7
# Analise estatistica de dados do agronegocio brasileiro, producao de cafe
# Fonte dos dados: base construida a partir de padroes de producao reportados
# por IBGE (PAM) e CONAB para os principais municipios produtores de cafe do Brasil.
# Unidade de Producao_Sacas: milhares de sacas de 60 kg.

# ---------------------------------------------------------------------------
# 1. Pacotes necessarios
# ---------------------------------------------------------------------------

pacotes <- c("readxl", "dplyr", "ggplot2", "DescTools", "scales")
instalar <- pacotes[!(pacotes %in% installed.packages()[, "Package"])]
if (length(instalar) > 0) {
  install.packages(instalar, repos = "https://cran.r-project.org")
}

library(readxl)
library(dplyr)
library(ggplot2)
library(DescTools)
library(scales)

# ---------------------------------------------------------------------------
# 2. Leitura da base
# ---------------------------------------------------------------------------
# Ajuste o caminho se necessario. O script assume que o xlsx esta na mesma
# pasta do arquivo .R (src/).

caminho_arquivo <- "base_cafe.xlsx"
dados <- read_excel(caminho_arquivo)

cat("Dimensoes da base:", dim(dados)[1], "linhas x", dim(dados)[2], "colunas\n")
cat("\nEstrutura:\n")
str(dados)
cat("\nPrimeiras linhas:\n")
print(head(dados))

# Converter Classificacao_Porte em fator ordenado (qualitativa ordinal)
dados$Classificacao_Porte <- factor(
  dados$Classificacao_Porte,
  levels = c("Pequeno", "Medio", "Grande", "Muito Grande"),
  ordered = TRUE
)

# ---------------------------------------------------------------------------
# 3. Analise exploratoria da variavel quantitativa: Producao_Sacas
# ---------------------------------------------------------------------------

x <- dados$Producao_Sacas

cat("\n========================================================\n")
cat(" ANALISE DA VARIAVEL QUANTITATIVA: Producao_Sacas\n")
cat(" (valores em milhares de sacas de 60 kg)\n")
cat("========================================================\n")

# 3.1 Medidas de tendencia central
media <- mean(x)
mediana <- median(x)

# Moda: DescTools::Mode retorna o(s) valor(es) mais frequente(s).
# Se todas as observacoes tiverem frequencia 1 a distribuicao eh amodal.
freq_tab <- table(x)
freq_max <- max(freq_tab)
if (freq_max == 1) {
  moda_valor <- NA
  moda_texto <- "amodal (todos os valores ocorrem uma unica vez)"
} else {
  moda_valor <- as.numeric(names(freq_tab)[freq_tab == freq_max])
  moda_texto <- paste(round(moda_valor, 2), "(frequencia", freq_max, ")")
}

cat("\n--- Medidas de Tendencia Central ---\n")
cat("Media:   ", round(media, 2), "\n")
cat("Mediana: ", round(mediana, 2), "\n")
cat("Moda:    ", moda_texto, "\n")

# 3.2 Medidas de dispersao
variancia <- var(x)
desvio <- sd(x)
cv <- (desvio / media) * 100
amplitude <- max(x) - min(x)
iqr <- IQR(x)

cat("\n--- Medidas de Dispersao ---\n")
cat("Variancia:                ", round(variancia, 2), "\n")
cat("Desvio padrao:            ", round(desvio, 2), "\n")
cat("Coeficiente de variacao:  ", round(cv, 2), "%\n")
cat("Amplitude total:          ", round(amplitude, 2), "\n")
cat("Intervalo interquartil:   ", round(iqr, 2), "\n")

# 3.3 Medidas separatrizes
quartis <- quantile(x, probs = c(0.25, 0.50, 0.75))
decis <- quantile(x, probs = seq(0.1, 0.9, by = 0.1))
percentis <- quantile(x, probs = c(0.05, 0.10, 0.25, 0.50, 0.75, 0.90, 0.95))

cat("\n--- Medidas Separatrizes ---\n")
cat("Quartis:\n"); print(round(quartis, 2))
cat("\nDecis:\n"); print(round(decis, 2))
cat("\nPercentis selecionados:\n"); print(round(percentis, 2))

# Resumo nativo do R para conferencia
cat("\n--- Resumo summary() ---\n")
print(summary(x))

# 3.4 Analise grafica da variavel quantitativa
#     Histograma e boxplot da producao.

hist_quant <- ggplot(dados, aes(x = Producao_Sacas)) +
  geom_histogram(bins = 10, fill = "grey40", color = "white") +
  geom_vline(xintercept = media, color = "black", linetype = "dashed", linewidth = 0.6) +
  geom_vline(xintercept = mediana, color = "black", linetype = "dotted", linewidth = 0.6) +
  labs(
    title = "Distribuicao da producao de cafe por municipio",
    subtitle = "Linha tracejada: media, linha pontilhada: mediana",
    x = "Producao (mil sacas de 60 kg)",
    y = "Frequencia"
  ) +
  theme_minimal(base_size = 11)

print(hist_quant)

box_quant <- ggplot(dados, aes(y = Producao_Sacas)) +
  geom_boxplot(fill = "grey80", color = "black", width = 0.4) +
  labs(
    title = "Boxplot da producao de cafe por municipio",
    y = "Producao (mil sacas de 60 kg)",
    x = NULL
  ) +
  theme_minimal(base_size = 11) +
  theme(axis.text.x = element_blank(), axis.ticks.x = element_blank())

print(box_quant)

# ---------------------------------------------------------------------------
# 4. Analise grafica da variavel qualitativa: Classificacao_Porte
# ---------------------------------------------------------------------------

cat("\n========================================================\n")
cat(" ANALISE DA VARIAVEL QUALITATIVA: Classificacao_Porte\n")
cat("========================================================\n")

# Tabela de frequencias
freq_abs <- table(dados$Classificacao_Porte)
freq_rel <- prop.table(freq_abs) * 100

tabela_freq <- data.frame(
  Classe = names(freq_abs),
  Frequencia_Absoluta = as.integer(freq_abs),
  Frequencia_Relativa_Pct = round(as.numeric(freq_rel), 2)
)

cat("\n--- Tabela de Frequencias ---\n")
print(tabela_freq)

# Grafico de barras, respeitando a ordem ordinal da variavel
bar_qual <- ggplot(dados, aes(x = Classificacao_Porte)) +
  geom_bar(fill = "grey40", color = "white") +
  geom_text(
    stat = "count",
    aes(label = after_stat(count)),
    vjust = -0.3,
    size = 3.5
  ) +
  labs(
    title = "Distribuicao de municipios por porte de producao",
    x = "Classificacao de porte",
    y = "Numero de municipios"
  ) +
  theme_minimal(base_size = 11)

print(bar_qual)

# Grafico de pizza
df_pizza <- as.data.frame(freq_abs)
colnames(df_pizza) <- c("Classe", "Frequencia")
df_pizza$Percentual <- round(100 * df_pizza$Frequencia / sum(df_pizza$Frequencia), 1)
df_pizza$Rotulo <- paste0(df_pizza$Classe, "\n", df_pizza$Percentual, "%")

pizza_qual <- ggplot(df_pizza, aes(x = "", y = Frequencia, fill = Classe)) +
  geom_bar(stat = "identity", width = 1, color = "white") +
  coord_polar("y", start = 0) +
  scale_fill_grey(start = 0.3, end = 0.8) +
  labs(
    title = "Participacao relativa de cada classe de porte",
    fill = "Classe"
  ) +
  theme_void(base_size = 11) +
  geom_text(
    aes(label = paste0(Percentual, "%")),
    position = position_stack(vjust = 0.5),
    color = "white",
    size = 3.5
  )

print(pizza_qual)

# ---------------------------------------------------------------------------
# Fim do script
# ---------------------------------------------------------------------------
