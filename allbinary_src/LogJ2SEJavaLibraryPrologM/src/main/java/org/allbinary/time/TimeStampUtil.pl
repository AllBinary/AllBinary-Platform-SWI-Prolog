% Generated Code Do Not Modify

jclass('JcTimeStampUtil', 'JObject', [], [f_simpleDataFormat = null], ['instance' = null], 'org.allbinary.time', class).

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
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_simpleDataFormat), new('JcSimpleDateFormat', ["yyyy-MM-dd HH:mm:ss.SSS"]))]).

    
jmethod('JcTimeStampUtil', i, jm_getAsString, [],
    [nop,
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_date, send(l_calendar, jm_getTime, [])),
        ret(send(fld(this, f_simpleDataFormat), jm_format, [l_date]))]).

