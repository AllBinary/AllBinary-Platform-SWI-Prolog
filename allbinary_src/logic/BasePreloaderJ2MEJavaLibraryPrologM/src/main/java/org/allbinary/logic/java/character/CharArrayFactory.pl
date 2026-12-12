% Generated Code Do Not Modify

jclass('JcCharArrayFactory', 'JObject', [], [f_zeroCharArray = null], ['instance' = null], 'org.allbinary.logic.java.character', class).

jmethod('JcCharArrayFactory', s, jclinit, [],
    [nop,
        set(sf('JcCharArrayFactory', 'instance'), new('JcCharArrayFactory', []))]).

jmethod('JcCharArrayFactory', s, jnew, [],
    [ret(alloc('JcCharArrayFactory', jinit_JcCharArrayFactory, [], false))]).

jmethod('JcCharArrayFactory', i, jinit_JcCharArrayFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_zeroCharArray), newarr([0], 0))]).

    
jmethod('JcCharArrayFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCharArrayFactory', 'instance'))]).

    
jmethod('JcCharArrayFactory', i, jm_getZeroCharArray, [],
    [nop,
        ret(fld(this, f_zeroCharArray))]).

