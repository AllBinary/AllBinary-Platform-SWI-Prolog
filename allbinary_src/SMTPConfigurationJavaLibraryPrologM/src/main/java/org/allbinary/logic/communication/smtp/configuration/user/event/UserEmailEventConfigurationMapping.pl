% Generated Code Do Not Modify

jclass('JcUserEmailEventConfigurationMapping', 'JObject', ['JcTableMappingInterface'], [f_userEmailEventConfigurationInterface = null], [], 'org.allbinary.logic.communication.smtp.configuration.user.event', class).

jmethod('JcUserEmailEventConfigurationMapping', s, jclinit, [],
    [nop]).

    
jmethod('JcUserEmailEventConfigurationMapping', s, jnew, [l_userEmailEventConfigurationInterface],
    [ret(alloc('JcUserEmailEventConfigurationMapping', jinit_JcUserEmailEventConfigurationMapping, [l_userEmailEventConfigurationInterface], false))]).

jmethod('JcUserEmailEventConfigurationMapping', i, jinit_JcUserEmailEventConfigurationMapping, [l_userEmailEventConfigurationInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_userEmailEventConfigurationInterface), l_userEmailEventConfigurationInterface)]).

    
jmethod('JcUserEmailEventConfigurationMapping', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [sf('JcUserEmailEventConfigurationData', 'NAME'), send(fld(this, f_userEmailEventConfigurationInterface), jm_getName, [])])),
        do(send(l_hashMap, jm_put, [sf('JcUserEmailEventConfigurationData', 'LISTENER_CLASSPATH'), send(fld(this, f_userEmailEventConfigurationInterface), jm_getEventListenerClassPath, [])])),
        ret(l_hashMap)]).

    
jmethod('JcUserEmailEventConfigurationMapping', i, jm_getKey, [],
    [nop,
        ret(sf('JcUserEmailEventConfigurationData', 'NAME'))]).

    
jmethod('JcUserEmailEventConfigurationMapping', i, jm_toVector, [],
    [nop,
        local(l_vector, new('JcBasicArrayListD', [])),
        do(send(l_vector, jm_add, [send(fld(this, f_userEmailEventConfigurationInterface), jm_getName, [])])),
        do(send(l_vector, jm_add, [send(fld(this, f_userEmailEventConfigurationInterface), jm_getEventListenerClassPath, [])])),
        ret(l_vector)]).

