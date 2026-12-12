% Generated Code Do Not Modify

jclass('JcPartInterfaceUtil', 'JObject', [], [], ['SINGLETON' = null], 'org.allbinary.game.part', class).

jmethod('JcPartInterfaceUtil', s, jclinit, [],
    [nop,
        set(sf('JcPartInterfaceUtil', 'SINGLETON'), newarr([0], null))]).

jmethod('JcPartInterfaceUtil', s, jnew, [],
    [ret(alloc('JcPartInterfaceUtil', jinit_JcPartInterfaceUtil, [], false))]).

jmethod('JcPartInterfaceUtil', i, jinit_JcPartInterfaceUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPartInterfaceUtil', s, jm_getZeroArray, [],
    [nop,
        ret(sf('JcPartInterfaceUtil', 'SINGLETON'))]).

