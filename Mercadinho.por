
programa
{
cadeia nomes[10]
real precos[10]
inteiro quantidades[10]
cadeia produtosVendidos[100]
inteiro quantidadesVendidas[100]
real valoresVendas[100]
inteiro totalProdutos = 0
inteiro totalVendas = 0
real faturamento = 0

funcao inicio()
{
inteiro opcao = -1
enquanto (opcao != 0)
{
escreva("\n========== MERCADINHO ==========\n")
escreva("1 - Cadastrar produto\n")
escreva("2 - Listar produtos\n")
escreva("3 - Pesquisar produto\n")
escreva("4 - Registrar venda\n")
escreva("5 - Repor estoque\n")
escreva("6 - Modificar produto\n")
escreva("7 - Gerar relatorio\n")
escreva("0 - Sair\n")
escreva("Escolha uma opcao: ")
leia(opcao)

se (opcao == 1)
{
se (totalProdutos < 10)
{
cadeia nome
escreva("\n=== CADASTRAR PRODUTO ===\n")
escreva("Nome: ")
leia(nome)
inteiro posicao = -1
para (inteiro i = 0; i < totalProdutos; i++)
{
se (nomes[i] == nome)
{
posicao = i
}
}
se (posicao != -1)
{
escreva("Produto ja cadastrado!\n")
}
senao
{
escreva("Preco: ")
leia(precos[totalProdutos])
escreva("Quantidade: ")
leia(quantidades[totalProdutos])
se (precos[totalProdutos] > 0 e quantidades[totalProdutos] >= 0)
{
nomes[totalProdutos] = nome
totalProdutos = totalProdutos + 1
escreva("Produto cadastrado com sucesso!\n")
}
senao
{
escreva("Dados invalidos!\n")
}
}
}
senao
{
escreva("Limite de produtos atingido!\n")
}
}

senao se (opcao == 2)
{
escreva("\n=== LISTA DE PRODUTOS ===\n")
se (totalProdutos == 0)
{
escreva("Nenhum produto cadastrado!\n")
}
senao
{
para (inteiro i = 0; i < totalProdutos; i++)
{
escreva("\nProduto: ", nomes[i], "\n")
escreva("Preco: R$ ", precos[i], "\n")
escreva("Quantidade: ", quantidades[i], "\n")
escreva("--------------------\n")
}
}
}

senao se (opcao == 3)
{
cadeia nomePesquisa
inteiro encontrado = -1
escreva("\n=== PESQUISAR PRODUTO ===\n")
escreva("Digite o nome: ")
leia(nomePesquisa)
para (inteiro i = 0; i < totalProdutos; i++)
{
se (nomes[i] == nomePesquisa)
{
encontrado = i
}
}
se (encontrado != -1)
{
escreva("Produto: ", nomes[encontrado], "\n")
escreva("Preco: R$ ", precos[encontrado], "\n")
escreva("Quantidade: ", quantidades[encontrado], "\n")
}
senao
{
escreva("Produto nao encontrado!\n")
}
}

senao se (opcao == 4)
{
cadeia nomeVenda
inteiro posicao = -1
inteiro quantidade
real valorTotal
escreva("\n=== REGISTRAR VENDA ===\n")
escreva("Nome do produto: ")
leia(nomeVenda)
para (inteiro i = 0; i < totalProdutos; i++)
{
se (nomes[i] == nomeVenda)
{
posicao = i
}
}
se (posicao == -1)
{
escreva("Produto nao encontrado!\n")
}
senao
{
escreva("Quantidade vendida: ")
leia(quantidade)
se (quantidade > 0 e quantidade <= quantidades[posicao])
{
se (totalVendas < 100)
{
valorTotal = precos[posicao] * quantidade
quantidades[posicao] = quantidades[posicao] - quantidade
faturamento = faturamento + valorTotal
produtosVendidos[totalVendas] = nomes[posicao]
quantidadesVendidas[totalVendas] = quantidade
valoresVendas[totalVendas] = valorTotal
totalVendas = totalVendas + 1
escreva("Venda realizada com sucesso!\n")
escreva("Valor total: R$ ", valorTotal, "\n")
escreva("Estoque restante: ", quantidades[posicao], "\n")
}
senao
{
escreva("Limite de vendas atingido!\n")
}
}
senao
{
escreva("Quantidade invalida ou estoque insuficiente!\n")
}
}
}

senao se (opcao == 5)
{
cadeia nomeReposicao
inteiro posicao = -1
inteiro quantidade
escreva("\n=== REPOR ESTOQUE ===\n")
escreva("Nome do produto: ")
leia(nomeReposicao)
para (inteiro i = 0; i < totalProdutos; i++)
{
se (nomes[i] == nomeReposicao)
{
posicao = i
}
}
se (posicao == -1)
{
escreva("Produto nao encontrado!\n")
}
senao
{
escreva("Quantidade para adicionar: ")
leia(quantidade)
se (quantidade > 0)
{
quantidades[posicao] = quantidades[posicao] + quantidade
escreva("Estoque atualizado!\n")
escreva("Quantidade atual: ", quantidades[posicao], "\n")
}
senao
{
escreva("Quantidade invalida!\n")
}
}
}

senao se (opcao == 6)
{
cadeia nomeModificado
inteiro posicao = -1
real novoPreco
inteiro novaQuantidade
escreva("\n=== MODIFICAR PRODUTO ===\n")
escreva("Nome do produto: ")
leia(nomeModificado)
para (inteiro i = 0; i < totalProdutos; i++)
{
se (nomes[i] == nomeModificado)
{
posicao = i
}
}
se (posicao == -1)
{
escreva("Produto nao encontrado!\n")
}
senao
{
escreva("Novo preco: ")
leia(novoPreco)
escreva("Nova quantidade: ")
leia(novaQuantidade)
se (novoPreco > 0 e novaQuantidade >= 0)
{
precos[posicao] = novoPreco
quantidades[posicao] = novaQuantidade
escreva("Produto modificado com sucesso!\n")
}
senao
{
escreva("Dados invalidos!\n")
}
}
}

senao se (opcao == 7)
{
real valorEstoque = 0
escreva("\n========== RELATORIO ==========\n")
escreva("Produtos cadastrados: ", totalProdutos, "\n")
escreva("Total de vendas: ", totalVendas, "\n")
escreva("Faturamento: R$ ", faturamento, "\n")
para (inteiro i = 0; i < totalProdutos; i++)
{
valorEstoque = valorEstoque + (precos[i] * quantidades[i])
}
escreva("Valor atual do estoque: R$ ", valorEstoque, "\n")
escreva("\n=== HISTORICO DE VENDAS ===\n")
se (totalVendas == 0)
{
escreva("Nenhuma venda realizada!\n")
}
senao
{
para (inteiro i = 0; i < totalVendas; i++)
{
escreva("\nProduto: ", produtosVendidos[i], "\n")
escreva("Quantidade: ", quantidadesVendidas[i], "\n")
escreva("Valor: R$ ", valoresVendas[i], "\n")
escreva("--------------------\n")
}
}
escreva("\n=== ESTOQUE BAIXO ===\n")
para (inteiro i = 0; i < totalProdutos; i++)
{
se (quantidades[i] <= 5)
{
escreva(nomes[i], " - Quantidade: ", quantidades[i], "\n")
}
}
}

senao se (opcao == 0)
{
escreva("Sistema encerrado!\n")
}
senao
{
escreva("Opcao invalida!\n")
}
}
}
}
