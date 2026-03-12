# 🎬 MovieGraph: Sistema de Recomendação com Neo4j

Este repositório contém o desenvolvimento de um banco de dados orientado a grafos focado em um ecossistema de entretenimento (Filmes e Séries). O objetivo é mapear as conexões entre usuários, conteúdos, diretores, atores e gêneros para facilitar a geração de insights e recomendações personalizadas.

## 📌 Contexto do Problema
Sistemas de recomendação tradicionais baseados em tabelas relacionais (SQL) costumam sofrer com a performance à medida que as conexões aumentam. A escolha por **Grafos (Neo4j)** justifica-se pela necessidade de percorrer relacionamentos complexos em milissegundos, permitindo identificar padrões como: *"Usuários que assistiram filmes do diretor X também gostam do gênero Y"*.

## 📐 Modelo do Grafo

<img width="643" height="622" alt="image" src="https://github.com/user-attachments/assets/82246f5c-bcad-46d8-a94b-1f2e732fd4dd" />

O esquema abaixo detalha como os dados estão estruturados:

* **Labels:** `Usuario`, `Filme`, `Serie`, `Ator`, `Diretor`, `Genero`.
* **Relacionamentos principais:**
    * `(:Usuario)-[:ASSISTIU]->(:Filme|Serie)`
    * `(:Ator)-[:ATUOU_EM]->(:Filme|Serie)`
    * `(:Diretor)-[:DIRIGIU]->(:Filme|Serie)`
    * `(:Filme|Serie)-[:NO_GENERO]->(:Genero)`

---

## 🛠️ Scripts e Carga de Dados
O projeto utiliza um script Cypher robusto que realiza:
1.  **Criação de Constraints:** Garante a unicidade de IDs para todos os nós, evitando duplicidade e otimizando a indexação.
2.  **Carga de Nós:** Inserção de 10 usuários, 10 filmes/séries e entidades de apoio (atores/diretores).
3.  **Criação de Relacionamentos:** Mapeamento completo das interações e metadados.
  
## 🚀 Como Executar
1. Copie o conteúdo do arquivo [scripts/carga_dados.cypher](./scripts/carga_dados.cypher).
2. Cole no terminal do Neo4j Browser.
   
## 🎓 Créditos
Projeto desenvolvido como desafio prático para a plataforma DIO (Digital Innovation One) por RenatoFMS.
