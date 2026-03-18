#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "parser_helper.h"

void assing_numeric_value(SymbolEntry *entry, int type, double value) {
    if (!entry) return;

    switch (type) {
        case TYPE_INT:
            entry->data.i_value = (int)value;
            break;
        case TYPE_DOUBLE:
            entry->data.d_value = value;
            break;
        case TYPE_CHAR:
            entry->data.c_value = (char)value;
            break;
        default:
            fprintf(stderr, "Error: Tipo numerico no compatible.\n");
    }
}

void assing_string_value(SymbolEntry *entry, int type, char *value) {
    if (!entry || !value) return;

    if (type == TYPE_STRING) {
        entry->data.s_value = strdup(value);
    } else {
        fprintf(stderr, "Error: No se puede asignar una cadena a este tipo.\n");
    }
}