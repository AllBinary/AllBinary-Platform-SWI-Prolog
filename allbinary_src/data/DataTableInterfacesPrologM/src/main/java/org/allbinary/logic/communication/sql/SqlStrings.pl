% Generated Code Do Not Modify

jclass('JcSqlStrings', 'JObject', [], [f_CREATE_DATABASE = null, f_DROP_TABLE = null, f_CREATE_TABLE = null, f_START = null, f_SELECT = null, f_FROM = null, f_SELECT_ALL = null, f_WHERE = null, f_AND = null, f_UPDATE = null, f_SET = null, f_SELECT_ALL_FROM = null, f_DELETE = null, f_LIKE_QUOTE = null, f_INSERT_INTO = null, f_VALUES = null, f_ORDER_BY = null, f_COUNT = null, f_ASC = null, f_DESC = null, f_PRIMARY_KEY = null, f_END = null, f_EQUAL_QUOTE = null, f_CLOSE_QUOTE = null, f_EQUAL_QUOTE_NO_SPACE = null, f_ESCAPE = null, f_DOUBLE_ESCAPE = null, f_MORE_THAN_QUOTE = null, f_LESS_THAN_QUOTE = null, f_SINGLE_QUOTE_COMMA_SEP = null, f_ID = null, f_SQL_STATEMENT_LABEL = null, f_COLUMN_VALUE = null, f_CREATE_RETURN = null, f_FIELD_VALUE = null], ['instance' = null], 'org.allbinary.logic.communication.sql', class).

jmethod('JcSqlStrings', s, jclinit, [],
    [nop,
        set(sf('JcSqlStrings', 'instance'), new('JcSqlStrings', []))]).

jmethod('JcSqlStrings', s, jnew, [],
    [ret(alloc('JcSqlStrings', jinit_JcSqlStrings, [], false))]).

jmethod('JcSqlStrings', i, jinit_JcSqlStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_CREATE_DATABASE), "CREATE DATABASE "),
        set(fld(this, f_DROP_TABLE), "DROP TABLE "),
        set(fld(this, f_CREATE_TABLE), "CREATE TABLE "),
        set(fld(this, f_START), " ("),
        set(fld(this, f_SELECT), "SELECT "),
        set(fld(this, f_FROM), " FROM "),
        set(fld(this, f_SELECT_ALL), "SELECT *"),
        set(fld(this, f_WHERE), " WHERE "),
        set(fld(this, f_AND), " AND "),
        set(fld(this, f_UPDATE), "UPDATE "),
        set(fld(this, f_SET), " SET "),
        set(fld(this, f_SELECT_ALL_FROM), cat(str(fld(this, f_SELECT_ALL)), str(fld(this, f_FROM)))),
        set(fld(this, f_DELETE), "DELETE"),
        set(fld(this, f_LIKE_QUOTE), jesc(" LIKE \\\"")),
        set(fld(this, f_INSERT_INTO), "INSERT INTO "),
        set(fld(this, f_VALUES), " VALUES ('"),
        set(fld(this, f_ORDER_BY), "ORDER BY"),
        set(fld(this, f_COUNT), "COUNT("),
        set(fld(this, f_ASC), "ASC"),
        set(fld(this, f_DESC), "DESC"),
        set(fld(this, f_PRIMARY_KEY), "PRIMARY KEY("),
        set(fld(this, f_END), ") )"),
        set(fld(this, f_EQUAL_QUOTE), jesc(" = \\\"")),
        set(fld(this, f_CLOSE_QUOTE), fld(scall('JcCommonSeps', jm_getInstance, []), f_QUOTE)),
        set(fld(this, f_EQUAL_QUOTE_NO_SPACE), jesc("=\\\"")),
        set(fld(this, f_ESCAPE), jesc("\\\\")),
        set(fld(this, f_DOUBLE_ESCAPE), jesc("\\\\\\\\")),
        set(fld(this, f_MORE_THAN_QUOTE), jesc(" > \\\"")),
        set(fld(this, f_LESS_THAN_QUOTE), jesc(" < \\\"")),
        set(fld(this, f_SINGLE_QUOTE_COMMA_SEP), "','"),
        set(fld(this, f_ID), "ID"),
        set(fld(this, f_SQL_STATEMENT_LABEL), "SQL Statement: "),
        set(fld(this, f_COLUMN_VALUE), jesc("\\nColumn Value: ")),
        set(fld(this, f_CREATE_RETURN), " Created Successfully"),
        set(fld(this, f_FIELD_VALUE), jesc("\\nField Value: "))]).

    
jmethod('JcSqlStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSqlStrings', 'instance'))]).

