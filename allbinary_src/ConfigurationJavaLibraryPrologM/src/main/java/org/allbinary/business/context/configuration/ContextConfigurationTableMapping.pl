% Generated Code Do Not Modify

jclass('JcContextConfigurationTableMapping', 'JObject', ['JcTableMappingInterface'], [f_contextConfigurationInterface = null], [], 'org.allbinary.business.context.configuration', class).

jmethod('JcContextConfigurationTableMapping', s, jclinit, [],
    [nop]).

    
jmethod('JcContextConfigurationTableMapping', s, jnew, [l_contextConfigurationInterface],
    [ret(alloc('JcContextConfigurationTableMapping', jinit_JcContextConfigurationTableMapping, [l_contextConfigurationInterface], false))]).

jmethod('JcContextConfigurationTableMapping', i, jinit_JcContextConfigurationTableMapping, [l_contextConfigurationInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_contextConfigurationInterface), l_contextConfigurationInterface)]).

    
jmethod('JcContextConfigurationTableMapping', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        ret(l_hashMap)]).

    
jmethod('JcContextConfigurationTableMapping', i, jm_getKey, [],
    [nop,
        ret(fld(scall('JcContextConfigurationData', jm_getInstance, []), f_NAME))]).

    
jmethod('JcContextConfigurationTableMapping', i, jm_toVector, [],
    [nop,
        local(l_vector, new('JcBasicArrayListD', [])),
        ret(l_vector)]).

