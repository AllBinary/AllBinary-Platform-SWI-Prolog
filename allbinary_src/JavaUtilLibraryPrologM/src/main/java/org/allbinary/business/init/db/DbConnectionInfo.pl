% Generated Code Do Not Modify

jclass('JcDbConnectionInfo', 'JObject', ['JcDatabaseConnectionInfoInterface'], [f_jdbcDriver = null, f_name = null, f_userName = null, f_password = null, f_schema = null, f_server = null, f_port = null, f_url = null, f_host = null, f_SCHEMA_SEP = null, f_USER_NAME_KEY = null, f_PASSWORD_KEY = null], [], 'org.allbinary.business.init.db', class).

jmethod('JcDbConnectionInfo', s, jclinit, [],
    [nop]).

    
jmethod('JcDbConnectionInfo', s, jnew, [],
    [ret(alloc('JcDbConnectionInfo', jinit_JcDbConnectionInfo, [], false))]).

jmethod('JcDbConnectionInfo', i, jinit_JcDbConnectionInfo, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_SCHEMA_SEP), "://"),
        set(fld(this, f_USER_NAME_KEY), "?user="),
        set(fld(this, f_PASSWORD_KEY), "&password=")]).

    
jmethod('JcDbConnectionInfo', i, jm_updateUrl, [],
    [nop,
        do(send(this, jm_updateHost, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getHost, [])])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getUserNameKey, [])])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getUserName, [])])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getPasswordKey, [])])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getPassword, [])])),
        set(fld(this, f_url), send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcDbConnectionInfo', i, jm_getUrl, [],
    [nop,
        ret(fld(this, f_url))]).

    
jmethod('JcDbConnectionInfo', i, jm_getJdbcDriver, [],
    [nop,
        ret(fld(this, f_jdbcDriver))]).

    
jmethod('JcDbConnectionInfo', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcDbConnectionInfo', i, jm_getUserName, [],
    [nop,
        ret(fld(this, f_userName))]).

    
jmethod('JcDbConnectionInfo', i, jm_getPassword, [],
    [nop,
        ret(fld(this, f_password))]).

    
jmethod('JcDbConnectionInfo', i, jm_updateHost, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getSchema, [])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_SCHEMA_SEP)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getServer, [])])),
        if(and(ne(send(this, jm_getPort, []), null), cmp(gt, send(send(this, jm_getPort, []), jm_length, []), 1)), [
            do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COLON)])),
            do(send(l_stringBuffer, jm_append, [send(this, jm_getPort, [])]))], []),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        set(fld(this, f_host), send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcDbConnectionInfo', i, jm_getHost, [],
    [nop,
        ret(fld(this, f_host))]).

    
jmethod('JcDbConnectionInfo', i, jm_getSchema, [],
    [nop,
        ret(fld(this, f_schema))]).

    
jmethod('JcDbConnectionInfo', i, jm_getServer, [],
    [nop,
        ret(fld(this, f_server))]).

    
jmethod('JcDbConnectionInfo', i, jm_getPort, [],
    [nop,
        ret(fld(this, f_port))]).

    
jmethod('JcDbConnectionInfo', i, jm_setJdbcDriver, [l_value],
    [nop,
        set(fld(this, f_jdbcDriver), l_value)]).

    
jmethod('JcDbConnectionInfo', i, jm_setName, [l_value],
    [nop,
        set(fld(this, f_name), l_value),
        do(send(this, jm_updateUrl, []))]).

    
jmethod('JcDbConnectionInfo', i, jm_setUserName, [l_value],
    [nop,
        set(fld(this, f_userName), l_value),
        do(send(this, jm_updateUrl, []))]).

    
jmethod('JcDbConnectionInfo', i, jm_setPassword, [l_value],
    [nop,
        set(fld(this, f_password), l_value),
        do(send(this, jm_updateUrl, []))]).

    
jmethod('JcDbConnectionInfo', i, jm_setSchema, [l_value],
    [nop,
        set(fld(this, f_schema), l_value),
        do(send(this, jm_updateUrl, []))]).

    
jmethod('JcDbConnectionInfo', i, jm_setServer, [l_value],
    [nop,
        set(fld(this, f_server), l_value),
        do(send(this, jm_updateUrl, []))]).

    
jmethod('JcDbConnectionInfo', i, jm_setPort, [l_value],
    [nop,
        set(fld(this, f_port), l_value),
        do(send(this, jm_updateUrl, []))]).

    
jmethod('JcDbConnectionInfo', i, jm_getUserNameKey, [],
    [nop,
        ret(fld(this, f_USER_NAME_KEY))]).

    
jmethod('JcDbConnectionInfo', i, jm_getPasswordKey, [],
    [nop,
        ret(fld(this, f_PASSWORD_KEY))]).

