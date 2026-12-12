% Generated Code Do Not Modify

jclass('JcUserEmailEventsConfigurationMapping', 'JObject', ['JcTableMappingInterface'], [f_userEmailEventsConfigurationInterface = null], [], 'org.allbinary.logic.communication.smtp.configuration.user.event', class).

jmethod('JcUserEmailEventsConfigurationMapping', s, jclinit, [],
    [nop]).

    
jmethod('JcUserEmailEventsConfigurationMapping', s, jnew, [l_userEmailEventsConfigurationInterface],
    [ret(alloc('JcUserEmailEventsConfigurationMapping', jinit_JcUserEmailEventsConfigurationMapping, [l_userEmailEventsConfigurationInterface], false))]).

jmethod('JcUserEmailEventsConfigurationMapping', i, jinit_JcUserEmailEventsConfigurationMapping, [l_userEmailEventsConfigurationInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_userEmailEventsConfigurationInterface), l_userEmailEventsConfigurationInterface)]).

    
jmethod('JcUserEmailEventsConfigurationMapping', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        ret(l_hashMap)]).

    
jmethod('JcUserEmailEventsConfigurationMapping', i, jm_getKey, [],
    [nop,
        ret(sf('JcUserEmailEventsConfigurationData', 'NAME'))]).

    
jmethod('JcUserEmailEventsConfigurationMapping', i, jm_toVector, [],
    [nop,
        local(l_vector, new('JcBasicArrayListD', [])),
        ret(l_vector)]).

