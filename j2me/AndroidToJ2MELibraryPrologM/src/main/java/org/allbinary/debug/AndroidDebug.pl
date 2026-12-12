% Generated Code Do Not Modify

jclass('JcAndroidDebug', 'JObject', ['JcDebugInterface'], [f_startTime = 0, f_running = false, f_bufferSize = 0], [], 'org.allbinary.debug', class).

jmethod('JcAndroidDebug', s, jclinit, [],
    [nop]).

jmethod('JcAndroidDebug', s, jnew, [],
    [ret(alloc('JcAndroidDebug', jinit_JcAndroidDebug, [], false))]).

jmethod('JcAndroidDebug', i, jinit_JcAndroidDebug, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_startTime), sf('JcLong', 'MAX_VALUE')),
        set(fld(this, f_running), false),
        set(fld(this, f_bufferSize), bin(i, mul, bin(i, mul, 32, 1024), 1024))]).

    
jmethod('JcAndroidDebug', i, jm_start, [],
    [nop,
        do(send(this, jm_setStartTime, [rt(currentTimeMillis, [])])),
        do(scall('JcDebug', jm_startMethodTracing, ["trace", fld(this, f_bufferSize)])),
        do(send(this, jm_setRunning, [true]))]).

    
jmethod('JcAndroidDebug', i, jm_stop, [],
    [nop,
        set(fld(this, f_startTime), sf('JcLong', 'MAX_VALUE')),
        do(scall('JcDebug', jm_stopMethodTracing, [])),
        do(send(this, jm_setRunning, [false]))]).

    
jmethod('JcAndroidDebug', i, jm_getMaxTime, [],
    [nop,
        ret(120000)]).

    
jmethod('JcAndroidDebug', i, jm_setStartTime, [l_startTime],
    [nop,
        set(fld(this, f_startTime), l_startTime)]).

    
jmethod('JcAndroidDebug', i, jm_getStartTime, [],
    [nop,
        ret(fld(this, f_startTime))]).

    
jmethod('JcAndroidDebug', i, jm_setRunning, [l_running],
    [nop,
        set(fld(this, f_running), l_running)]).

    
jmethod('JcAndroidDebug', i, jm_isRunning, [],
    [nop,
        ret(fld(this, f_running))]).

