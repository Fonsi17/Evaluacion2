CC = gcc
CFLAGS = -Wall -g

all: nova

nova: y.tab.c lex.yy.c symbols.c parser_helper.c
	$(CC) $(CFLAGS) -o nova y.tab.c lex.yy.c symbols.c parser_helper.c -ll

y.tab.c: parser.y
	yacc -d parser.y

lex.yy.c: lexer.l
	lex lexer.l

clean:
	rm -f nova y.tab.c y.tab.h lex.yy.c
