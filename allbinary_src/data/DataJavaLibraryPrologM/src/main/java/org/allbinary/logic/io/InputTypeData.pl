% Generated Code Do Not Modify

jclass('JcInputTypeData', 'JObject', [], [f_NAME = null], ['instance' = null], 'org.allbinary.logic.io', class).

jmethod('JcInputTypeData', s, jclinit, [],
    [nop,
        set(sf('JcInputTypeData', 'instance'), new('JcInputTypeData', []))]).

    
jmethod('JcInputTypeData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInputTypeData', 'instance'))]).

    
jmethod('JcInputTypeData', s, jnew, [],
    [ret(alloc('JcInputTypeData', jinit_JcInputTypeData, [], false))]).

jmethod('JcInputTypeData', i, jinit_JcInputTypeData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "INPUT_TYPE_NAME")]).

