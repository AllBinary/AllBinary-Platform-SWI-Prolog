% Generated Code Do Not Modify

jclass('JcFtpConfiguration', 'JObject', ['JcFtpConfigurationInterface'], [f_ftpServer = null, f_ftpPath = null, f_ftpUserName = null, f_ftpPassword = null], [], 'org.allbinary.logic.communication.ftp.configuration', class).

jmethod('JcFtpConfiguration', s, jclinit, [],
    [nop]).

    
jmethod('JcFtpConfiguration', s, jnew, [],
    [ret(alloc('JcFtpConfiguration', jinit_JcFtpConfiguration, [], false))]).

jmethod('JcFtpConfiguration', i, jinit_JcFtpConfiguration, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcFtpConfiguration', s, jnew, [l_hashMap],
    [ret(alloc('JcFtpConfiguration', jinit_JcFtpConfiguration, [l_hashMap], false))]).

jmethod('JcFtpConfiguration', i, jinit_JcFtpConfiguration, [l_hashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ftpServer), send(l_hashMap, jm_get, [sf('JcFtpConfigurationData', 'SERVER')])),
        set(fld(this, f_ftpPath), send(l_hashMap, jm_get, [sf('JcFtpConfigurationData', 'PATH')])),
        set(fld(this, f_ftpUserName), send(l_hashMap, jm_get, [sf('JcFtpConfigurationData', 'USERNAME')])),
        set(fld(this, f_ftpPassword), send(l_hashMap, jm_get, [sf('JcFtpConfigurationData', 'PASSWORD')]))]).

    
jmethod('JcFtpConfiguration', i, jm_getServer, [],
    [nop,
        ret(fld(this, f_ftpServer))]).

    
jmethod('JcFtpConfiguration', i, jm_getPath, [],
    [nop,
        ret(fld(this, f_ftpPath))]).

    
jmethod('JcFtpConfiguration', i, jm_getUserName, [],
    [nop,
        ret(fld(this, f_ftpUserName))]).

    
jmethod('JcFtpConfiguration', i, jm_getPassword, [],
    [nop,
        ret(fld(this, f_ftpPassword))]).

    
jmethod('JcFtpConfiguration', i, jm_setServer, [l_value],
    [nop,
        set(fld(this, f_ftpServer), l_value)]).

    
jmethod('JcFtpConfiguration', i, jm_setPath, [l_value],
    [nop,
        set(fld(this, f_ftpPath), l_value)]).

    
jmethod('JcFtpConfiguration', i, jm_setUserName, [l_value],
    [nop,
        set(fld(this, f_ftpUserName), l_value)]).

    
jmethod('JcFtpConfiguration', i, jm_setPassword, [l_value],
    [nop,
        set(fld(this, f_ftpPassword), l_value)]).

