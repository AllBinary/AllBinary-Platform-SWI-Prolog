% Generated Code Do Not Modify

jclass('JcPortion', 'JObject', [], [f_current = null, f_total = null], [], 'org.allbinary.business.installer', class).

jmethod('JcPortion', s, jclinit, [],
    [nop]).

    
jmethod('JcPortion', s, jnew, [l_hashMap],
    [ret(alloc('JcPortion', jinit_JcPortion, [l_hashMap], false))]).

jmethod('JcPortion', i, jinit_JcPortion, [l_hashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_current), send(l_hashMap, jm_get, ["current"])),
        set(fld(this, f_total), send(l_hashMap, jm_get, ["total"]))]).

    
jmethod('JcPortion', i, jm_getCurrent, [],
    [nop,
        ret(fld(this, f_current))]).

    
jmethod('JcPortion', i, jm_getTotal, [],
    [nop,
        ret(fld(this, f_total))]).

