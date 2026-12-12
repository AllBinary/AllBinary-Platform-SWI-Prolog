% Generated Code Do Not Modify

jclass('JcOutputTypeData', 'JObject', [], [f_NAME = null], ['instance' = null], 'org.allbinary.logic.io', class).

jmethod('JcOutputTypeData', s, jclinit, [],
    [nop,
        set(sf('JcOutputTypeData', 'instance'), new('JcOutputTypeData', []))]).

    
jmethod('JcOutputTypeData', s, jnew, [],
    [ret(alloc('JcOutputTypeData', jinit_JcOutputTypeData, [], false))]).

jmethod('JcOutputTypeData', i, jinit_JcOutputTypeData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "OUTPUT_TYPE_NAME")]).

    
jmethod('JcOutputTypeData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOutputTypeData', 'instance'))]).

