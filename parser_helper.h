#ifndef PARSER_HELPER_H
#define PARSER_HELPER_H

#include "symbols.h"

// Maneja la asignación de tipos numéricos (entero, decimal, letra) [cite: 45]
void assing_numeric_value(SymbolEntry *entry, int type, double value);

// Maneja la asignación de cadenas de texto [cite: 46]
void assing_string_value(SymbolEntry *entry, int type, char *value);

#endif