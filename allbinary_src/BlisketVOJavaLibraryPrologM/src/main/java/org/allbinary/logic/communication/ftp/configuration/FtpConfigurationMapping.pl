% Generated Code Do Not Modify

jclass('JcFtpConfigurationMapping', 'JObject', ['JcTableMappingInterface'], [f_ftpConfigurationInterface = null], [], 'org.allbinary.logic.communication.ftp.configuration', class).

jmethod('JcFtpConfigurationMapping', s, jclinit, [],
    [nop]).

    
jmethod('JcFtpConfigurationMapping', s, jnew, [l_ftpConfigurationInterface],
    [ret(alloc('JcFtpConfigurationMapping', jinit_JcFtpConfigurationMapping, [l_ftpConfigurationInterface], false))]).

jmethod('JcFtpConfigurationMapping', i, jinit_JcFtpConfigurationMapping, [l_ftpConfigurationInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ftpConfigurationInterface), l_ftpConfigurationInterface)]).

    
jmethod('JcFtpConfigurationMapping', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [sf('JcFtpConfigurationData', 'SERVER'), send(fld(this, f_ftpConfigurationInterface), jm_getServer, [])])),
        do(send(l_hashMap, jm_put, [sf('JcFtpConfigurationData', 'USERNAME'), send(fld(this, f_ftpConfigurationInterface), jm_getUserName, [])])),
        do(send(l_hashMap, jm_put, [sf('JcFtpConfigurationData', 'PASSWORD'), send(fld(this, f_ftpConfigurationInterface), jm_getPassword, [])])),
        do(send(l_hashMap, jm_put, [sf('JcFtpConfigurationData', 'PATH'), send(fld(this, f_ftpConfigurationInterface), jm_getPath, [])])),
        ret(l_hashMap)]).

    
jmethod('JcFtpConfigurationMapping', i, jm_getKey, [],
    [nop,
        ret(sf('JcFtpConfigurationData', 'NAME'))]).

    
jmethod('JcFtpConfigurationMapping', i, jm_toVector, [],
    [nop,
        local(l_vector, new('JcBasicArrayListD', [])),
        do(send(l_vector, jm_add, [send(fld(this, f_ftpConfigurationInterface), jm_getServer, [])])),
        do(send(l_vector, jm_add, [send(fld(this, f_ftpConfigurationInterface), jm_getUserName, [])])),
        do(send(l_vector, jm_add, [send(fld(this, f_ftpConfigurationInterface), jm_getPassword, [])])),
        do(send(l_vector, jm_add, [send(fld(this, f_ftpConfigurationInterface), jm_getPath, [])])),
        ret(l_vector)]).

