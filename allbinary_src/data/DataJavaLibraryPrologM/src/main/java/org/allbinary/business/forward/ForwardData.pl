% Generated Code Do Not Modify

jclass('JcForwardData', 'JObject', [], [f_PAGE = null, f_NAME = null, f_VALUE = null], ['instance' = null], 'org.allbinary.business.forward', class).

jmethod('JcForwardData', s, jclinit, [],
    [nop,
        set(sf('JcForwardData', 'instance'), new('JcForwardData', []))]).

    
jmethod('JcForwardData', s, jnew, [],
    [ret(alloc('JcForwardData', jinit_JcForwardData, [], false))]).

jmethod('JcForwardData', i, jinit_JcForwardData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_PAGE), "FORWARD_PAGE"),
        set(fld(this, f_NAME), "FORWARD_NAME"),
        set(fld(this, f_VALUE), "FORWARD_VALUE")]).

    
jmethod('JcForwardData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcForwardData', 'instance'))]).

