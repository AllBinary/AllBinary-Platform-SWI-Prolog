% Generated Code Do Not Modify

jclass('JcAbSqlTableUtil', 'JObject', [], [f_TABLE_LABEL = null, f_stringUtil = null, f_commonStrings = null, f_commonSeps = null, f_sqlStrings = null], ['instance' = null], 'org.allbinary.logic.communication.sql', class).

jmethod('JcAbSqlTableUtil', s, jclinit, [],
    [nop,
        set(sf('JcAbSqlTableUtil', 'instance'), new('JcAbSqlTableUtil', []))]).

jmethod('JcAbSqlTableUtil', s, jnew, [],
    [ret(alloc('JcAbSqlTableUtil', jinit_JcAbSqlTableUtil, [], false))]).

jmethod('JcAbSqlTableUtil', i, jinit_JcAbSqlTableUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_TABLE_LABEL), "Table: "),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_sqlStrings), scall('JcSqlStrings', jm_getInstance, []))]).

    
jmethod('JcAbSqlTableUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAbSqlTableUtil', 'instance'))]).

    
jmethod('JcAbSqlTableUtil', i, jm_backupTable, [l_abSqlTable],
    [nop,
        local(l_tableName, send(l_abSqlTable, jm_getTableName, [])),
        ret(cat(str(cat(str(fld(this, f_TABLE_LABEL)), str(l_tableName))), str(" Backup Failed")))]).

    
jmethod('JcAbSqlTableUtil', i, jm_restoreTable, [l_abSqlTable, l_portion],
    [nop,
        local(l_tableName, send(l_abSqlTable, jm_getTableName, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_TABLE_LABEL)])),
        do(send(l_stringBuffer, jm_append, [l_tableName])),
        do(send(l_stringBuffer, jm_append, [" Restoration Failed"])),
        ret(send(l_stringBuffer, jm_toString, []))]).

