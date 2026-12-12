% Generated Code Do Not Modify

jclass('JcLogTableEntity', 'JcAbSqlBean', ['JcLogTableEntityInterface'], [f_tableName_LogTableEntity = null], [], 'org.allbinary.data.tables.log', class).

jmethod('JcLogTableEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcLogTableEntity', s, jnew, [],
    [ret(alloc('JcLogTableEntity', jinit_JcLogTableEntity, [], false))]).

jmethod('JcLogTableEntity', i, jinit_JcLogTableEntity, [],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcLogDbInitInfo', [])])),
        set(fld(this, f_tableName_LogTableEntity), "log"),
        do(send(this, jm_setTableName, [fld(this, f_tableName_LogTableEntity)]))]).

    
jmethod('JcLogTableEntity', i, jm_createTableStatement, [],
    [nop,
        local(l_abeHttpRequestInfoData, scall('JcAbeHttpRequestInfoData', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CREATE_TABLE)]), jm_append, [fld(this, f_tableName_LogTableEntity)]), jm_append, [fld(fld(this, f_sqlStrings), f_START)]), jm_append, [fld(fld(this, f_sqlStrings), f_ID)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(l_abeHttpRequestInfoData, f_HTTP_USER_AGENT)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(l_abeHttpRequestInfoData, f_REMOTE_HOST)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [fld(l_abeHttpRequestInfoData, f_REMOTE_ADDRESS)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(l_abeHttpRequestInfoData, f_REQUEST_FILE_PATH)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(l_abeHttpRequestInfoData, f_REMOTE_PORT)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(fld(this, f_sqlStrings), f_PRIMARY_KEY)]), jm_append, [fld(fld(this, f_sqlStrings), f_ID)]), jm_append, [fld(fld(this, f_sqlStrings), f_END)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcLogTableEntity', i, jm_createTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_createTable, [send(this, jm_createTableStatement, [])]))]).

    
jmethod('JcLogTableEntity', i, jm_deleteWhere, [l_key, l_value],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [l_key, l_value]))]).

    
jmethod('JcLogTableEntity', i, jm_insert, [l_values],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_insert, [l_values]))]).

    
jmethod('JcLogTableEntity', i, jm_dropTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

