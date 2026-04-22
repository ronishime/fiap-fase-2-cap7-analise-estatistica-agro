# FIAP

## Analise Estatistica de Dados do Agronegocio, Cafe

## Grupo 84

## Integrantes

- Ronaldo Nishime (RM571759)

## Professores

### Coordenador

- Andre Godoi

## Descricao do projeto

Este projeto consiste em uma analise estatistica exploratoria aplicada a dados do agronegocio brasileiro, com recorte na cultura do cafe. A escolha do tema se deve a importancia economica e social da cafeicultura para o Brasil, que figura historicamente entre os maiores produtores e exportadores mundiais do produto.

A atividade foi estruturada em tres etapas. Na primeira, foi construida uma base de dados em formato Excel (`base_cafe.xlsx`) com 35 observacoes referentes a municipios produtores de cafe distribuidos pelos estados de Minas Gerais, Espirito Santo, Sao Paulo, Bahia, Rondonia e Parana. Os valores utilizados seguem padroes de producao reportados pelo Instituto Brasileiro de Geografia e Estatistica (IBGE), por meio do levantamento da Producao Agricola Municipal (PAM), e pela Companhia Nacional de Abastecimento (CONAB), em seus boletins de safra.

A base contem uma coluna identificadora (Municipio) e as quatro variaveis exigidas pelo enunciado:

- `Estado`, qualitativa nominal, indicando a unidade da federacao do municipio
- `Classificacao_Porte`, qualitativa ordinal, com os niveis Pequeno, Medio, Grande e Muito Grande, definidos segundo faixas de producao
- `Num_Produtores`, quantitativa discreta, representando o numero aproximado de estabelecimentos agropecuarios produtores de cafe no municipio
- `Producao_Sacas`, quantitativa continua, expressa em milhares de sacas de 60 kg

Na segunda etapa, foi elaborado um script em linguagem R (`RonaldoNishime_RM571759_fase2_cap7.R`) contendo a analise exploratoria da variavel quantitativa `Producao_Sacas`. O script reporta as medidas de tendencia central (media, mediana e moda), as medidas de dispersao (variancia, desvio padrao, coeficiente de variacao, amplitude total e intervalo interquartil) e as medidas separatrizes (quartis, decis e percentis selecionados). A analise grafica inclui um histograma com indicacao da media e da mediana, alem de um boxplot que evidencia a presenca de valores extremos na distribuicao, fenomeno esperado em um setor com forte concentracao produtiva regional.

Na terceira etapa, foi realizada a analise grafica da variavel qualitativa ordinal `Classificacao_Porte`. Sao produzidas uma tabela de frequencias absoluta e relativa, um grafico de barras respeitando a ordenacao natural das classes e um grafico de pizza com a participacao relativa de cada classe.

A linguagem R foi escolhida por conta da solidez do seu ecossistema de pacotes estatisticos e graficos. As bibliotecas utilizadas sao `readxl` para leitura da planilha, `dplyr` para manipulacao tabular, `ggplot2` para visualizacao, `DescTools` para utilitarios estatisticos e `scales` para formatacao de eixos. O script instala automaticamente os pacotes que nao estiverem presentes no ambiente local.

Este trabalho atende ao enunciado proposto pela disciplina, mantendo o rigor esperado em uma analise exploratoria, com descricao clara das variaveis, das medidas calculadas e da interpretacao visual dos dados.

## Estrutura de pastas

- `.github`: reservada para configuracoes do GitHub
- `assets`: reservada para imagens e arquivos nao estruturados
- `config`: reservada para arquivos de configuracao
- `document`: reservada para documentos complementares do projeto
- `scripts`: reservada para scripts auxiliares
- `src`: contem o codigo fonte e a base de dados
  - `base_cafe.xlsx`: base de dados construida para a analise
  - `RonaldoNishime_RM571759_fase2_cap7.R`: script R com a analise exploratoria completa
- `.gitignore`: define arquivos ignorados pelo controle de versao
- `README.md`: este arquivo

## Como executar o codigo

### Pre-requisitos

- R 4.3 ou superior instalado
- Opcional, RStudio ou Visual Studio Code com a extensao R

### Passos

1. Clonar este repositorio

```bash
git clone https://github.com/ronishime/fiap-fase-2-cap7-analise-estatistica-agro.git
cd fiap-fase-2-cap7-analise-estatistica-agro/src
```

2. Executar o script em linha de comando

```bash
Rscript RonaldoNishime_RM571759_fase2_cap7.R
```

Alternativamente, o script pode ser aberto no RStudio ou no VS Code e executado de forma interativa. Os pacotes necessarios sao instalados automaticamente na primeira execucao, caso ainda nao estejam disponiveis.

O script espera que o arquivo `base_cafe.xlsx` esteja na mesma pasta onde esta sendo executado, o que ocorre por padrao quando ambos se encontram em `src`.

## Historico de lancamentos

- 0.1.0, 21/04/2026: versao inicial com base de dados, script de analise e documentacao

## Licenca

MODELO GIT FIAP por Fiap esta licenciado sobre Attribution 4.0 International.
