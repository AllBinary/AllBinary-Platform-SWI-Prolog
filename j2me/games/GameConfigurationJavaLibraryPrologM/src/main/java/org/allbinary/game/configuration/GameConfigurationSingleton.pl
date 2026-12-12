% Generated Code Do Not Modify

jclass('JcGameConfigurationSingleton', 'JObject', [], [f_list = null, f_hashtable = null], ['SINGLETON' = null], 'org.allbinary.game.configuration', class).

jmethod('JcGameConfigurationSingleton', s, jclinit, [],
    [nop,
        set(sf('JcGameConfigurationSingleton', 'SINGLETON'), new('JcGameConfigurationSingleton', []))]).

    
jmethod('JcGameConfigurationSingleton', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameConfigurationSingleton', 'SINGLETON'))]).

    
jmethod('JcGameConfigurationSingleton', s, jnew, [],
    [ret(alloc('JcGameConfigurationSingleton', jinit_JcGameConfigurationSingleton, [], false))]).

jmethod('JcGameConfigurationSingleton', i, jinit_JcGameConfigurationSingleton, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_hashtable), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, []))]).

    
jmethod('JcGameConfigurationSingleton', i, jm_getInstanceByName, [l_name],
    [nop,
        ret(send(fld(this, f_hashtable), jm_get, [l_name]))]).

    
jmethod('JcGameConfigurationSingleton', i, jm_getOptionsBasicArrayList, [],
    [nop,
        ret(fld(this, f_list))]).

    
jmethod('JcGameConfigurationSingleton', i, jm_add, [l_gameConfiguration],
    [nop,
        do(send(fld(this, f_list), jm_add, [l_gameConfiguration]))]).

    
jmethod('JcGameConfigurationSingleton', i, jm_getHashtable, [],
    [nop,
        ret(fld(this, f_hashtable))]).

