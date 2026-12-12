% Generated Code Do Not Modify

jclass('JcTimeStampUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.time', class).

jmethod('JcTimeStampUtil', s, jclinit, [],
    [nop,
        set(sf('JcTimeStampUtil', 'instance'), new('JcTimeStampUtil', []))]).

    
jmethod('JcTimeStampUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTimeStampUtil', 'instance'))]).

    
jmethod('JcTimeStampUtil', s, jnew, [],
    [ret(alloc('JcTimeStampUtil', jinit_JcTimeStampUtil, [], false))]).

jmethod('JcTimeStampUtil', i, jinit_JcTimeStampUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTimeStampUtil', i, jm_getAsString, [],
    [nop,
        local(l_simpleDataFormat, scall('JcDateTimeFormat', jm_getFormat, ["yyyy-MM-dd HH:mm:ss.SSS"])),
        local(l_date, new('JcDate', [])),
        ret(send(l_simpleDataFormat, jm_format, [l_date]))]).

