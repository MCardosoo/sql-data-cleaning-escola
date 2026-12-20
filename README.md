# sql-data-cleaning-escola

Criação de projeto Escola Ficticia

Objetivos: 
- Lidar com dados sujos e realizar uma limpeza no PostegreSQL
- Com os dados limpos realizar consultas e analises dos dados

Como cheguei a esse projeto?
Queria realizar exercicios de SQL e Análise de dados para por em prática o que 
aprendi porém percebia que exercicios superficiais sem um objetivo não me ajudam a 
fixar o conteúdo, portanto, procurei em datasets online como o Kaggle bancos de dados
para realizar limpeza e análise de dados, mas não encontrei nenhum que estivesse de encontro
com meus objetivos e minha vivência atual de trabalho. 
Então pedi para a Claude criar dados ficticios de alunos dentro de uma 
escola ficticia para análises financeiras. 

1° Passo:
Criei tabelas stating para realizar as limpezas dos dados em formato TEXT, pois
havia muitos dados irregulares em colunas que deveriam ser númericas, por exemplo, na coluna 
valor_pago em stg_mensalidades há linhas com 1.092,46 ou R$ 1.098,46 ou 1096,70, portanto 
exigem tratamento em TEXT antes de se tornar NUMERIC ou FLOAT.

2° Passo:
Tratamento da tabela alunos, retirando espaços vazios, nome digitados totalmente em maiúsculos ou minúsculos, 
analisando e atualizando alunos com status null, atualizando status de alunos que estão ativos porém com data de 
cancelamento.
