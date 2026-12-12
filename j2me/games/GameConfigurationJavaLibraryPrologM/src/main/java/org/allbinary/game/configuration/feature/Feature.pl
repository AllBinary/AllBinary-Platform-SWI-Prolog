% Generated Code Do Not Modify

jclass('JcFeature', 'JObject', [], [f_name = null], ['hashtable' = null], 'org.allbinary.game.configuration.feature', class).

jmethod('JcFeature', s, jclinit, [],
    [nop,
        set(sf('JcFeature', 'hashtable'), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, []))]).

    
jmethod('JcFeature', s, jnew, [l_name],
    [ret(alloc('JcFeature', jinit_JcFeature, [l_name], false))]).

jmethod('JcFeature', i, jinit_JcFeature, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name),
        do(scall('JcFeature', jm_add, [l_name, this])),
        do(send(scall('JcChangedGameFeatureListener', jm_getInstance, []), jm_add, [this]))]).

    
jmethod('JcFeature', s, jm_getInstance, [l_name],
    [nop,
        ret(send(sf('JcFeature', 'hashtable'), jm_get, [l_name]))]).

    
jmethod('JcFeature', s, jm_add, [l_name, l_gameFeature],
    [nop,
        do(send(sf('JcFeature', 'hashtable'), jm_put, [l_name, l_gameFeature]))]).

    
jmethod('JcFeature', i, jm_toString, [],
    [nop,
        ret(send(this, jm_getName, []))]).

    
jmethod('JcFeature', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

