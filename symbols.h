#ifndef SYMBOLS_H
#define SYMBOLS_H

typedef enum { TYPE_INT, TYPE_DOUBLE, TYPE_CHAR, TYPE_STRING, TYPE_BOOL } DataType;

typedef struct SymbolEntry {
    char *name;
    DataType data_type;
    union {
        int i_value;
        double d_value;
        char c_value;
        char *s_value;
        int b_value;
    } data;
    struct SymbolEntry *next;
} SymbolEntry;

SymbolEntry* find_entry(char *name);
SymbolEntry* create_entry(char *name);

#endif
