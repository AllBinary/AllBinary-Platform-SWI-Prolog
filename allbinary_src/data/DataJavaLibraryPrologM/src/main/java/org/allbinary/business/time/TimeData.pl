% Generated Code Do Not Modify

jclass('JcTimeData', 'JObject', [], [f_NAME = null, f_START = null, f_END = null], ['instance' = null], 'org.allbinary.business.time', class).

jmethod('JcTimeData', s, jclinit, [],
    [nop,
        set(sf('JcTimeData', 'instance'), new('JcTimeData', []))]).

    
jmethod('JcTimeData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTimeData', 'instance'))]).

    
jmethod('JcTimeData', s, jnew, [],
    [ret(alloc('JcTimeData', jinit_JcTimeData, [], false))]).

jmethod('JcTimeData', i, jinit_JcTimeData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "TIME_NAME"),
        set(fld(this, f_START), "TIME_START"),
        set(fld(this, f_END), "TIME_END")]).

