% Generated Code Do Not Modify

jclass('JcUserEmailConfigurationMapping', 'JObject', ['JcTableMappingInterface'], [f_userEmailConfigurationInterface = null], [], 'org.allbinary.logic.communication.smtp.configuration.user', class).

jmethod('JcUserEmailConfigurationMapping', s, jclinit, [],
    [nop]).

    
jmethod('JcUserEmailConfigurationMapping', s, jnew, [l_userEmailConfigurationInterface],
    [ret(alloc('JcUserEmailConfigurationMapping', jinit_JcUserEmailConfigurationMapping, [l_userEmailConfigurationInterface], false))]).

jmethod('JcUserEmailConfigurationMapping', i, jinit_JcUserEmailConfigurationMapping, [l_userEmailConfigurationInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_userEmailConfigurationInterface), l_userEmailConfigurationInterface)]).

    
jmethod('JcUserEmailConfigurationMapping', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        ret(l_hashMap)]).

    
jmethod('JcUserEmailConfigurationMapping', i, jm_getKey, [],
    [nop,
        ret(sf('JcUserEmailConfigurationData', 'NAME'))]).

    
jmethod('JcUserEmailConfigurationMapping', i, jm_toVector, [],
    [nop,
        local(l_vector, new('JcBasicArrayListD', [])),
        ret(l_vector)]).

