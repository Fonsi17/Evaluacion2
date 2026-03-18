#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "symbols.h"

SymbolEntry *symbol_table = NULL;

SymbolEntry* find_entry(char *name) {
    SymbolEntry *current = symbol_table;
    while (current != NULL) {
        if (strcmp(current->name, name) == 0) return current;
        current = current->next;
    }
    return NULL;
}

SymbolEntry* create_entry(char *name) {
    SymbolEntry *new_entry = (SymbolEntry*) malloc(sizeof(SymbolEntry));
    new_entry->name = strdup(name);
    new_entry->next = symbol_table;
    symbol_table = new_entry;
    return new_entry;
}