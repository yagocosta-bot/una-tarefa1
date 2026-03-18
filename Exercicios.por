programa 
{
  funcao inicio() 
  {

   inteiro opcao = -1
   
   faca
   {
   escreva("\n\nEscolha o exercicio\n 0- Sair\n 1- PAR ou IMPAR\n 2- Maior de dois\n 3- Calculadora\n 4- Validação de entrada\n 5- Sentinela (parada no 0)\n 6- Banco\n 7- Desconto por categoria\n 8- Contagem de valores\n 9- Soma de 1 ate N\n 10- Contagem regressiva e soma\n")
   leia(opcao)
   

 
   escolha(opcao)
   {
    caso 0:
   escreva("\nEncerrando programa...")
   pare

    caso 1:
    inteiro numero

    escreva("\nDigite um número!  ")
    leia(numero)

    se(numero % 2 == 0)
    escreva("PAR")

    senao
    escreva("IMPAR")
    pare
    
    caso 2:
    inteiro numeroUm, numeroDois

    escreva("\nDigite o primeiro numero!  ")
    leia(numeroUm)
    escreva("Digite o segundo numero!   ")
    leia(numeroDois)

    se(numeroUm == numeroDois)
    escreva("Os números são iguais")

    senao se(numeroUm>numeroDois)
    escreva("O número ", numeroUm, " é maior!")

    senao
    escreva("O número ", numeroDois, " é maior!")
  
    caso 3:

    inteiro opcao1, numeroUm, numeroDois
    real soma, subtrair, multiplicar, dividir

      escreva("\n 1- Somar\n 2- Subtrair\n 3- Multiplicar\n 4- Dividir\n Escolha uma opção:  ")
      leia(opcao1)

      escolha(opcao1){

         caso 1:
           escreva("Digite o primeiro numero!  ")
           leia(numeroUm)

           escreva("Digite o segundo numero!   ")
           leia(numeroDois)

           soma = numeroUm + numeroDois

           escreva("\nResultado = ", soma)
           pare
        caso 2:
           escreva("Digite o primeiro número   ")
           leia(numeroUm)

           escreva("Digite o segundo número    ")
           leia(numeroDois)

           subtrair = numeroUm - numeroDois

           escreva("\nResultado = ", subtrair)
           pare
        caso 3:
          escreva("Digite o primeiro número    ")
          leia(numeroUm)

          escreva("Digite o segundo número     ")
          leia(numeroDois)

          multiplicar = numeroUm * numeroDois

          escreva("\nResultado = ", multiplicar)
          pare
        caso 4:
          escreva("Digite o primeiro número    ")
          leia(numeroUm)

          escreva("Digite o segundo número     ")
          leia(numeroDois)

          se (numeroDois == 0) 
          escreva("Não é possivel dividir por 0!  ")

          senao
          dividir = numeroUm / numeroDois
          escreva("\nResultado = ", dividir)
          pare

  }
     caso 4:
     inteiro nota

     faca {
         escreva("\nInsira uma nota entre 0 e 100: ")
         leia(nota)
         se(nota < 0 ou nota > 100)
         escreva("Nota inválida\n ")
        }

     enquanto (nota < 0 ou nota > 100)

     escreva("Nota válida")

     caso 5:

     inteiro numero, numeroMaior, numeroMenor, total = 0
  
     escreva("\nDigite um número ou digite 0 para encerrar: ")
     leia(numero)

     se(numero != 0){
      numeroMaior = numero
      numeroMenor = numero
     }

     enquanto (numero != 0)
     {
      total = total + 1
      se(numero > numeroMaior){
         numeroMaior = numero
      }
      se(numero < numeroMenor){
         numeroMenor = numero
      }
       escreva("Digite um número ou digite 0 para encerrar: ")
       leia(numero)
     }

     
     se(total > 1)
     {
      escreva("\nO maior numero é:", numeroMaior)
      escreva("O menor número é:", numeroMenor)
     }
     senao
     {
      escreva("Nenhum número foi informado.")
     }
     caso 6:

     inteiro opcao2
     real saldo = 1000, saque, deposito
   
     faca{
     escreva("\n 1 - Depositar\n 2 - Sacar\n 3 - Ver saldo\n 4- Sair\n Escolha uma opção: ")
     leia(opcao2)

     escolha(opcao2){
      caso 1:
       escreva(" Qual o valor para depósito?   ")
       leia(deposito)
       saldo = saldo + deposito
       escreva("\n Novo saldo: ", saldo)
      caso 2:
      escreva(" Qual o valor do saque?   ")
      leia(saque)
      se(saque <= saldo){
        saldo = saldo - saque 
       escreva("\n Novo saldo: ", saldo)
      }
      senao
       escreva("\n Saldo Insuficiente!")
      caso 3:
      escreva(" Saldo: ", saldo)
      caso 4:
      escreva("\n Encerrando programa...")
     } }enquanto (opcao2 != 4)
     
     caso 7: 
        real valor, valorDescontado, valorFinal
        inteiro comum = 5, premium = 10, funcionario = 15, opcao3, executado = 0
        {
        faca
        {
        escreva("\n Sistema de descontos \n\n Selecione a categoria do cliente. \n\n 1 - Comum\n 2 - Premium\n 3 - Funcionário")
        leia(opcao3)
        se (opcao3 == 1 ou opcao3 == 2 ou opcao3 == 3){
        escolha(opcao3)
        {
          caso 1:
          escreva("\n Desconto de 5% aplicado!\n\n Insira o valor da compra. ")
          leia(valor)
          valorDescontado = (valor * comum) / 100
          valorFinal = valor - valorDescontado 

          escreva("\n O total da compra é de R$", valorFinal, "\n Agradecemos pela compra!")
          executado = executado + 1
          pare

          caso 2:
          escreva("\n Desconto de 10% aplicado!\n\n Insira o valor da compra. ")
          leia(valor)
          valorDescontado = (valor * premium) / 100
          valorFinal = valor - valorDescontado

          escreva("\n O total da compra é de R$", valorFinal, "\n Agradecemos pela compra!")
          executado = executado + 1
          pare
 
          caso 3:
          escreva("\n Desconto de 15% aplicado!\n\n Insira o valor da compra. ")
          leia(valor)
          valorDescontado = (valor * funcionario) / 100
          valorFinal = valor - valorDescontado

          escreva ("\n O total da compra é de R$", valorFinal, "\n Agradecemos pela compra!")
         executado = executado + 1
          pare
        }
        }
        senao{
          escreva("\n Categoria Inválida.")
        }
        }enquanto (executado == 0)
        }
      caso 8:

        inteiro numero, positivo = 0, negativo = 0, zero = 0

        para (inteiro i = 1; i <= 10; i++)
        {
          escreva("Insira dez números inteiros: ")
          leia(numero)
          se(numero > 0){
            positivo = positivo + 1
          }
          se(numero < 0){
            negativo = negativo + 1
          }
          se(numero == 0){
            zero = zero + 1
          }
        }
        escreva("Números positivos: ", positivo, "\nNúmeros negativos: ", negativo, "\nNúmeros zero: ", zero)
      
      caso 9: 
       
      inteiro n, soma = 0

      escreva("Digite um número: ")
      leia(n)
      para (inteiro i = 1; i <= n; i++){
        soma = soma + i
      }
      escreva("A soma de 1 até", n, "é: ", soma)
      
      caso 10:

      inteiro n, soma = 0

      escreva("Digite um número inteiro: ")
      leia(n)
      se(n > 0)
      para (inteiro i = 1; i <= n; i++){
        soma = soma + i
      }
      para (inteiro i = n; i >= 1; i--){
        escreva(i, "")
      }
      escreva("\nSoma =", soma)
   
     pare
  }

   }enquanto (opcao != 0)
   }

}

