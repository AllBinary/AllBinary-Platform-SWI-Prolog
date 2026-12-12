% Generated Code Do Not Modify

jclass('JcLogConfigTypes', 'JObject', [], [], ['LOGGING' = null], 'org.allbinary.logic.communication.log.config.type', class).

jmethod('JcLogConfigTypes', s, jclinit, [],
    [nop,
        set(sf('JcLogConfigTypes', 'LOGGING'), new('JcBasicArrayListD', []))]).

    
jmethod('JcLogConfigTypes', s, jnew, [],
    [ret(alloc('JcLogConfigTypes', jinit_JcLogConfigTypes, [], false))]).

jmethod('JcLogConfigTypes', i, jinit_JcLogConfigTypes, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

