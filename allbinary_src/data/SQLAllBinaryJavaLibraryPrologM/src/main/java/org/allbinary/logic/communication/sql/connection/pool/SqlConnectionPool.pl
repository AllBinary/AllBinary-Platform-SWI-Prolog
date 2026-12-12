% Generated Code Do Not Modify

jclass('JcSqlConnectionPool', 'JObject', [], [f_logUtil = null, f_stdUtil = null, f_connectionHashMap = null, f_FIRST_NEW_CONNECTION_CREATED = null, f_FIRST = null, f_NEW_CONNECTION_FOR = null, f_CREATED = null, f_NUMBER_OF_SQL_CONNECTIONS_FOR = null, f_NUMBER_OF_SQL_CONNECTION_VECTORS = null, f_IS = null, f_CONNECTION_ALLREADY_CLOSED = null, f_METHOD_GET = null, f_METHOD_ADD = null], ['instance' = null], 'org.allbinary.logic.communication.sql.connection.pool', class).

jmethod('JcSqlConnectionPool', s, jclinit, [],
    [nop,
        set(sf('JcSqlConnectionPool', 'instance'), new('JcSqlConnectionPool', []))]).

    
jmethod('JcSqlConnectionPool', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSqlConnectionPool', 'instance'))]).

    
jmethod('JcSqlConnectionPool', s, jnew, [],
    [ret(alloc('JcSqlConnectionPool', jinit_JcSqlConnectionPool, [], false))]).

jmethod('JcSqlConnectionPool', i, jinit_JcSqlConnectionPool, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_stdUtil), scall('JcStdUtil', jm_getInstance, [])),
        set(fld(this, f_connectionHashMap), null),
        set(fld(this, f_FIRST_NEW_CONNECTION_CREATED), "First New Connection Created: "),
        set(fld(this, f_FIRST), "First "),
        set(fld(this, f_NEW_CONNECTION_FOR), "New Connection For "),
        set(fld(this, f_CREATED), " Created"),
        set(fld(this, f_NUMBER_OF_SQL_CONNECTIONS_FOR), "Number Of Sql Connections for: "),
        set(fld(this, f_NUMBER_OF_SQL_CONNECTION_VECTORS), "Number Of Sql Connection Vectors: "),
        set(fld(this, f_IS), " is "),
        set(fld(this, f_CONNECTION_ALLREADY_CLOSED), "Connection AllReady Closed"),
        set(fld(this, f_METHOD_GET), "get()"),
        set(fld(this, f_METHOD_ADD), "add()")]).

    
jmethod('JcSqlConnectionPool', i, jm_get, [l_url],
    [nop,
        if(eq(fld(this, f_connectionHashMap), null), [
            set(fld(this, f_connectionHashMap), send(fld(this, f_stdUtil), jm_createHashMap, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGPOOL)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(this, f_FIRST_NEW_CONNECTION_CREATED)), str(l_url)), this, fld(this, f_METHOD_GET)]))], []),
            ret(scall('JcDriverManager', jm_getConnection, [l_url]))], [
            local(l_connectionVector, send(fld(this, f_connectionHashMap), jm_get, [l_url])),
            if(eq(l_connectionVector, null), [
                set(l_connectionVector, new('JcBasicArrayListD', [])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGPOOL)]), [
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, [fld(this, f_FIRST)])),
                    do(send(l_stringBuffer, jm_append, [fld(this, f_NEW_CONNECTION_FOR)])),
                    do(send(l_stringBuffer, jm_append, [l_url])),
                    do(send(l_stringBuffer, jm_append, [fld(this, f_CREATED)])),
                    do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(this, f_METHOD_GET)]))], []),
                ret(scall('JcDriverManager', jm_getConnection, [l_url]))], [
                if(eq(send(l_connectionVector, jm_size, []), 0), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGPOOL)]), [
                    do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_NEW_CONNECTION_FOR)]), jm_append, [l_url]), jm_append, [fld(this, f_CREATED)]), jm_toString, []), this, fld(this, f_METHOD_GET)]))], []),
                ret(scall('JcDriverManager', jm_getConnection, [l_url]))], [
                local(l_stringBuffer, new('JcStringMaker', [])),
                local(l_size, send(l_connectionVector, jm_size, [])),
                for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
                    local(l_sqlConnection, send(l_connectionVector, jm_get, [l_i])),
                    if(not(send(l_sqlConnection, jm_isClosed, [])), [
                        do(send(l_connectionVector, jm_remove, [l_sqlConnection])),
                        do(send(fld(this, f_connectionHashMap), jm_put, [l_url, l_connectionVector])),
                        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGPOOL)]), [
                            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                            do(send(l_stringBuffer, jm_append, [fld(this, f_NUMBER_OF_SQL_CONNECTIONS_FOR)])),
                            do(send(l_stringBuffer, jm_append, [l_url])),
                            do(send(l_stringBuffer, jm_append, [fld(this, f_IS)])),
                            do(send(l_stringBuffer, jm_appendint, [send(l_connectionVector, jm_size, [])])),
                            do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(this, f_NUMBER_OF_SQL_CONNECTION_VECTORS)), str(send(fld(this, f_connectionHashMap), jm_size, []))), this, fld(this, f_METHOD_GET)])),
                            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(this, f_METHOD_GET)]))], []),
                        ret(l_sqlConnection)], [])])])])]),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGPOOL)]), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_NEW_CONNECTION_FOR)])),
            do(send(l_stringBuffer, jm_append, [l_url])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_CREATED)])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(this, f_METHOD_GET)]))], []),
        ret(scall('JcDriverManager', jm_getConnection, [l_url]))]).

    
jmethod('JcSqlConnectionPool', i, jm_add, [l_url, l_sqlConnection],
    [nop,
        if(not(send(l_sqlConnection, jm_isClosed, [])), [
            local(l_connectionVector, null),
            if(eq(fld(this, f_connectionHashMap), null), [
                set(fld(this, f_connectionHashMap), send(fld(this, f_stdUtil), jm_createHashMap, [])),
                set(l_connectionVector, new('JcBasicArrayListD', [])),
                do(send(l_connectionVector, jm_add, [l_sqlConnection]))], [
                set(l_connectionVector, send(fld(this, f_connectionHashMap), jm_get, [l_url])),
                if(eq(l_connectionVector, null), [
                    set(l_connectionVector, new('JcBasicArrayListD', []))], []),
                do(send(l_connectionVector, jm_add, [l_sqlConnection])),
                do(send(fld(this, f_connectionHashMap), jm_put, [l_url, l_connectionVector]))]),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGPOOL)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_NUMBER_OF_SQL_CONNECTIONS_FOR)])),
                do(send(l_stringBuffer, jm_append, [l_url])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_IS)])),
                do(send(l_stringBuffer, jm_appendint, [send(l_connectionVector, jm_size, [])])),
                do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(this, f_NUMBER_OF_SQL_CONNECTION_VECTORS)), str(send(fld(this, f_connectionHashMap), jm_size, []))), this, fld(this, f_METHOD_ADD)])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(this, f_METHOD_ADD)]))], [])], []),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGPOOL)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(this, f_CONNECTION_ALLREADY_CLOSED), this, fld(this, f_METHOD_ADD)]))], [])]).

