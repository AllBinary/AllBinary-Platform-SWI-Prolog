% Generated Code Do Not Modify

jclass('JcSqlTypeStrings', 'JObject', [], [f_CHAR_COLUMN = null, f_INT_COLUMN = null, f_MAX_SIZE = null, f_SIXTY_SIZE = null, f_NOT_NULL = null, f_ONE_SIZE = null, f_TWO_SIZE = null, f_THREE_SIZE = null, f_SIX_SIZE = null, f_ELEVEN_SIZE = null, f_TWELVE_SIZE = null, f_ONE_KB_CHAR_COLUMN = null, f_MAX_CHAR_COLUMN = null, f_MAX_CHAR_COLUMN_NOT_NULL = null, f_SIXTY_CHAR_COLUMN_NOT_NULL = null, f_ONE_CHAR_COLUMN_NOT_NULL = null, f_SIX_CHAR_COLUMN_NOT_NULL = null, f_TWELVE_CHAR_COLUMN_NOT_NULL = null, f_TWO_INT_NOT_NULL = null, f_THREE_INT_NOT_NULL = null, f_FOUR_INT_NOT_NULL = null, f_MAX_INT_NOT_NULL = null, f_MAX_INT_UNSIGNED = null, f_MAX_INT_UNSIGNED_NOT_NULL = null, f_MAX_BIG_INT_NOT_NULL = null, f_MAX_BIG_INT_UNSIGNED = null, f_MAX_BIG_INT_UNSIGNED_NOT_NULL = null, f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL = null, f_LONG_BLOB = null, f_BLOB = null, f_BLOB_NOT_NULL = null], ['instance' = null], 'org.allbinary.logic.communication.sql', class).

jmethod('JcSqlTypeStrings', s, jclinit, [],
    [nop,
        set(sf('JcSqlTypeStrings', 'instance'), new('JcSqlTypeStrings', []))]).

jmethod('JcSqlTypeStrings', s, jnew, [],
    [ret(alloc('JcSqlTypeStrings', jinit_JcSqlTypeStrings, [], false))]).

jmethod('JcSqlTypeStrings', i, jinit_JcSqlTypeStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_CHAR_COLUMN), "VARCHAR"),
        set(fld(this, f_INT_COLUMN), "VARCHAR"),
        set(fld(this, f_MAX_SIZE), "(255)"),
        set(fld(this, f_SIXTY_SIZE), "(60)"),
        set(fld(this, f_NOT_NULL), "NOT NULL"),
        set(fld(this, f_ONE_SIZE), "(1)"),
        set(fld(this, f_TWO_SIZE), "(2)"),
        set(fld(this, f_THREE_SIZE), "(3)"),
        set(fld(this, f_SIX_SIZE), "(6)"),
        set(fld(this, f_ELEVEN_SIZE), "(11)"),
        set(fld(this, f_TWELVE_SIZE), "(12)"),
        set(fld(this, f_ONE_KB_CHAR_COLUMN), send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [fld(this, f_CHAR_COLUMN)]), jm_append, ["(1024)"]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COMMA_SEP)]), jm_toString, [])),
        set(fld(this, f_MAX_CHAR_COLUMN), send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [fld(this, f_CHAR_COLUMN)]), jm_append, [fld(this, f_MAX_SIZE)]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COMMA_SEP)]), jm_toString, [])),
        set(fld(this, f_MAX_CHAR_COLUMN_NOT_NULL), send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [fld(this, f_CHAR_COLUMN)]), jm_append, [fld(this, f_MAX_SIZE)]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [fld(this, f_NOT_NULL)]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COMMA_SEP)]), jm_toString, [])),
        set(fld(this, f_SIXTY_CHAR_COLUMN_NOT_NULL), send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [fld(this, f_CHAR_COLUMN)]), jm_append, [fld(this, f_SIXTY_SIZE)]), jm_append, [fld(this, f_NOT_NULL)]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COMMA_SEP)]), jm_toString, [])),
        set(fld(this, f_ONE_CHAR_COLUMN_NOT_NULL), send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [fld(this, f_CHAR_COLUMN)]), jm_append, [fld(this, f_ONE_SIZE)]), jm_append, [fld(this, f_NOT_NULL)]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COMMA_SEP)]), jm_toString, [])),
        set(fld(this, f_SIX_CHAR_COLUMN_NOT_NULL), send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [fld(this, f_CHAR_COLUMN)]), jm_append, [fld(this, f_SIX_SIZE)]), jm_append, [fld(this, f_NOT_NULL)]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COMMA_SEP)]), jm_toString, [])),
        set(fld(this, f_TWELVE_CHAR_COLUMN_NOT_NULL), send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [fld(this, f_CHAR_COLUMN)]), jm_append, [fld(this, f_TWELVE_SIZE)]), jm_append, [fld(this, f_NOT_NULL)]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COMMA_SEP)]), jm_toString, [])),
        set(fld(this, f_TWO_INT_NOT_NULL), " INT(2) NOT NULL, "),
        set(fld(this, f_THREE_INT_NOT_NULL), " INT(3) NOT NULL, "),
        set(fld(this, f_FOUR_INT_NOT_NULL), " INT(4) NOT NULL, "),
        set(fld(this, f_MAX_INT_NOT_NULL), " INT(11) NOT NULL, "),
        set(fld(this, f_MAX_INT_UNSIGNED), " INT(11) UNSIGNED, "),
        set(fld(this, f_MAX_INT_UNSIGNED_NOT_NULL), " INT(11) UNSIGNED NOT NULL, "),
        set(fld(this, f_MAX_BIG_INT_NOT_NULL), " BIGINT(19) NOT NULL, "),
        set(fld(this, f_MAX_BIG_INT_UNSIGNED), " BIGINT(19) UNSIGNED, "),
        set(fld(this, f_MAX_BIG_INT_UNSIGNED_NOT_NULL), " BIGINT(19) UNSIGNED NOT NULL, "),
        set(fld(this, f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL), " BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,"),
        set(fld(this, f_LONG_BLOB), " LONGBLOB, "),
        set(fld(this, f_BLOB), " BLOB, "),
        set(fld(this, f_BLOB_NOT_NULL), " BLOB NOT NULL, ")]).

    
jmethod('JcSqlTypeStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSqlTypeStrings', 'instance'))]).

