# Variáveis
JAVACC = javacc
JAVAC = javac
JAVA = java
PARSER = Lovelace

# Alvo principal: compila tudo
all: compile

# 1. Gera o parser a partir do .jj
gen:
	$(JAVACC) $(PARSER).jj

# 2. Compila todos os arquivos .java (incluindo a pasta ast)
compile: gen
	$(JAVAC) ast/*.java $(PARSER).java

# 3. Executa o compilador para os exemplos do Passo 5
test: compile
	@echo "Compilando area.love..."
	$(JAVA) $(PARSER) area.love
	@echo "Compilando calculo.love..."
	$(JAVA) $(PARSER) calculo.love

# Limpa os arquivos gerados
clean:
	rm -f *.class ast/*.class
	rm -f $(PARSER).java $(PARSER)Constants.java $(PARSER)TokenManager.java 
	rm -f ParseException.java Token.java TokenMgrError.java SimpleCharStream.java
	rm -f *.c