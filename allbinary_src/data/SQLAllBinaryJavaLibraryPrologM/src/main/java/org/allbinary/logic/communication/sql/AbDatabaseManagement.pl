% Generated Code Do Not Modify

jclass('JcAbDatabaseManagement', 'JcAbSqlBean', [], [f_logUtil_AbDatabaseManagement = null, f_commonStrings_AbDatabaseManagement = null, f_sqlCommandLog = null, f_GRANT_ALL = null, f_DOT_STAR = null, f_TO = null, f_AT_LOCALHOST = null, f_IDENTIFIED_BY = null, f_WITH_GRANT_OPTION = null, f_FAILED = null, f_GET_HOST_NAME = null, f_METHOD_ADD_USER = null, f_METHOD_ADD_USERS = null, f_METHOD_ADD_DB = null, f_METHOD_ADD_DATABASES = null, f_METHOD_ADD_TABLES = null, f_UNABLE_TO_CREATE_USER = null, f_UNABLE_TO_CREATE_DATABASE = null, f_UNABLE_TO_CREATE_TABLES = null, f_ADD_TABLES_RESULTS_LABEL = null], [], 'org.allbinary.logic.communication.sql', class).

jmethod('JcAbDatabaseManagement', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcAbDatabaseManagement', s, jnew, [l_databaseConnectionInfoInterface],
    [ret(alloc('JcAbDatabaseManagement', jinit_JcAbDatabaseManagement, [l_databaseConnectionInfoInterface], false))]).

jmethod('JcAbDatabaseManagement', i, jinit_JcAbDatabaseManagement, [l_databaseConnectionInfoInterface],
    [ret(overload(this, [jinit_JcAbDatabaseManagement__1, jinit_JcAbDatabaseManagement__2], [['L:JcDatabaseConnectionInfoInterface'], ['L:JcDbConnectionInfo']], [l_databaseConnectionInfoInterface]))]).

jmethod('JcAbDatabaseManagement', i, jinit_JcAbDatabaseManagement__1, [l_databaseConnectionInfoInterface],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [l_databaseConnectionInfoInterface])),
        set(fld(this, f_logUtil_AbDatabaseManagement), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings_AbDatabaseManagement), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_sqlCommandLog), new('JcStringMaker', [])),
        set(fld(this, f_GRANT_ALL), "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON "),
        set(fld(this, f_DOT_STAR), ".*"),
        set(fld(this, f_TO), " TO "),
        set(fld(this, f_AT_LOCALHOST), "@localhost"),
        set(fld(this, f_IDENTIFIED_BY), " IDENTIFIED BY '"),
        set(fld(this, f_WITH_GRANT_OPTION), "' WITH GRANT OPTION"),
        set(fld(this, f_FAILED), "Failed"),
        set(fld(this, f_GET_HOST_NAME), "getHostName()"),
        set(fld(this, f_METHOD_ADD_USER), "addUser()"),
        set(fld(this, f_METHOD_ADD_USERS), "addUsers()"),
        set(fld(this, f_METHOD_ADD_DB), "addDb()"),
        set(fld(this, f_METHOD_ADD_DATABASES), "addDatabases()"),
        set(fld(this, f_METHOD_ADD_TABLES), "addTables()"),
        set(fld(this, f_UNABLE_TO_CREATE_USER), "Unable to Create User: "),
        set(fld(this, f_UNABLE_TO_CREATE_DATABASE), "Unable to Create Database: "),
        set(fld(this, f_UNABLE_TO_CREATE_TABLES), "Unable to Create Tables"),
        set(fld(this, f_ADD_TABLES_RESULTS_LABEL), "Add Table Results: ")]).

    
jmethod('JcAbDatabaseManagement', i, jinit_JcAbDatabaseManagement__2, [l_connectionInfo],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [l_connectionInfo])),
        set(fld(this, f_logUtil_AbDatabaseManagement), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings_AbDatabaseManagement), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_sqlCommandLog), new('JcStringMaker', [])),
        set(fld(this, f_GRANT_ALL), "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON "),
        set(fld(this, f_DOT_STAR), ".*"),
        set(fld(this, f_TO), " TO "),
        set(fld(this, f_AT_LOCALHOST), "@localhost"),
        set(fld(this, f_IDENTIFIED_BY), " IDENTIFIED BY '"),
        set(fld(this, f_WITH_GRANT_OPTION), "' WITH GRANT OPTION"),
        set(fld(this, f_FAILED), "Failed"),
        set(fld(this, f_GET_HOST_NAME), "getHostName()"),
        set(fld(this, f_METHOD_ADD_USER), "addUser()"),
        set(fld(this, f_METHOD_ADD_USERS), "addUsers()"),
        set(fld(this, f_METHOD_ADD_DB), "addDb()"),
        set(fld(this, f_METHOD_ADD_DATABASES), "addDatabases()"),
        set(fld(this, f_METHOD_ADD_TABLES), "addTables()"),
        set(fld(this, f_UNABLE_TO_CREATE_USER), "Unable to Create User: "),
        set(fld(this, f_UNABLE_TO_CREATE_DATABASE), "Unable to Create Database: "),
        set(fld(this, f_UNABLE_TO_CREATE_TABLES), "Unable to Create Tables"),
        set(fld(this, f_ADD_TABLES_RESULTS_LABEL), "Add Table Results: ")]).

    
jmethod('JcAbDatabaseManagement', i, jm_getHostName, [],
    [nop,
        try([
            local(l_addr, scall('JcInetAddress', jm_getLocalHost, [])),
            ret(send(l_addr, jm_getHostName, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_AbDatabaseManagement), jm_put, [fld(this, f_FAILED), this, fld(this, f_GET_HOST_NAME), l_e])),
            ret(null)])], none)]).

    
jmethod('JcAbDatabaseManagement', i, jm_addDbUser, [l_hostName, l_db, l_userName, l_password],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_GRANT_ALL)])),
        do(send(l_stringBuffer, jm_append, [l_db])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_DOT_STAR)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_TO)])),
        do(send(l_stringBuffer, jm_append, [l_userName])),
        do(send(l_stringBuffer, jm_append, [l_hostName])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_IDENTIFIED_BY)])),
        do(send(l_stringBuffer, jm_append, [l_password])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_WITH_GRANT_OPTION)])),
        local(l_sqlStatement, send(l_stringBuffer, jm_toString, [])),
        do(send(fld(this, f_sqlCommandLog), jm_append, [l_sqlStatement])),
        do(send(fld(this, f_sqlCommandLog), jm_append, [fld(fld(this, f_commonSeps), f_NEW_LINE)])),
        do(sup(this, 'JcAbSqlBean', jm_executeSQLStatement, [l_sqlStatement])),
        ret(true)]).

    
jmethod('JcAbDatabaseManagement', i, jm_addDbUser, [l_db, l_userName, l_password],
    [nop,
        try([
            do(send(this, jm_addDbUser, [fld(this, f_AT_LOCALHOST), l_db, l_userName, l_password])),
            local(l_hostName, send(this, jm_getHostName, [])),
            if(ne(l_hostName, null), [
                do(send(this, jm_addDbUser, [l_hostName, l_db, l_userName, l_password]))], []),
            ret(true)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_AbDatabaseManagement), jm_put, [cat(str(fld(this, f_UNABLE_TO_CREATE_USER)), str(l_userName)), this, fld(this, f_METHOD_ADD_USER), l_e])),
            ret(false)])], none)]).

    
jmethod('JcAbDatabaseManagement', i, jm_addDb, [l_db],
    [nop,
        try([
            local(l_sqlStatement, cat(str(fld(fld(this, f_sqlStrings), f_CREATE_DATABASE)), str(l_db))),
            do(send(fld(this, f_sqlCommandLog), jm_append, [l_sqlStatement])),
            do(send(fld(this, f_sqlCommandLog), jm_append, [fld(fld(this, f_commonSeps), f_NEW_LINE)])),
            do(sup(this, 'JcAbSqlBean', jm_executeSQLStatement, [l_sqlStatement])),
            ret(true)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_AbDatabaseManagement), jm_put, [cat(str(fld(this, f_UNABLE_TO_CREATE_DATABASE)), str(l_db)), this, fld(this, f_METHOD_ADD_DB), l_e])),
            ret(false)])], none)]).

