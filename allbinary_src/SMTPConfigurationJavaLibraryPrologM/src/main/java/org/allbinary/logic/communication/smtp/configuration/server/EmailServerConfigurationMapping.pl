% Generated Code Do Not Modify

jclass('JcEmailServerConfigurationMapping', 'JObject', ['JcTableMappingInterface'], [f_emailServerConfigurationInterface = null], [], 'org.allbinary.logic.communication.smtp.configuration.server', class).

jmethod('JcEmailServerConfigurationMapping', s, jclinit, [],
    [nop]).

    
jmethod('JcEmailServerConfigurationMapping', s, jnew, [l_emailServerConfigurationInterface],
    [ret(alloc('JcEmailServerConfigurationMapping', jinit_JcEmailServerConfigurationMapping, [l_emailServerConfigurationInterface], false))]).

jmethod('JcEmailServerConfigurationMapping', i, jinit_JcEmailServerConfigurationMapping, [l_emailServerConfigurationInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_emailServerConfigurationInterface), l_emailServerConfigurationInterface)]).

    
jmethod('JcEmailServerConfigurationMapping', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [sf('JcEmailServerConfigurationData', 'SERVER'), send(fld(this, f_emailServerConfigurationInterface), jm_getSmtpServer, [])])),
        do(send(l_hashMap, jm_put, [sf('JcEmailServerConfigurationData', 'ACCOUNT'), send(fld(this, f_emailServerConfigurationInterface), jm_getAccountName, [])])),
        do(send(l_hashMap, jm_put, [sf('JcEmailServerConfigurationData', 'PASSWORD'), send(fld(this, f_emailServerConfigurationInterface), jm_getPassword, [])])),
        ret(l_hashMap)]).

    
jmethod('JcEmailServerConfigurationMapping', i, jm_getKey, [],
    [nop,
        ret(sf('JcEmailServerConfigurationData', 'NAME'))]).

    
jmethod('JcEmailServerConfigurationMapping', i, jm_toVector, [],
    [nop,
        local(l_vector, new('JcBasicArrayListD', [])),
        do(send(l_vector, jm_add, [send(fld(this, f_emailServerConfigurationInterface), jm_getSmtpServer, [])])),
        ret(l_vector)]).

