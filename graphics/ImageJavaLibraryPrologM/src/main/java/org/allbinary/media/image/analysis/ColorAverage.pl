% Generated Code Do Not Modify

jclass('JcColorAverage', 'JObject', [], [f_avgRed = 0.0, f_avgGreen = 0.0, f_avgBlue = 0.0], [], 'org.allbinary.media.image.analysis', class).

jmethod('JcColorAverage', s, jclinit, [],
    [nop]).

    
jmethod('JcColorAverage', s, jnew, [],
    [ret(alloc('JcColorAverage', jinit_JcColorAverage, [], false))]).

jmethod('JcColorAverage', i, jinit_JcColorAverage, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setAvgRed, [0])),
        do(send(this, jm_setAvgGreen, [0])),
        do(send(this, jm_setAvgBlue, [0]))]).

    
jmethod('JcColorAverage', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["getAvgRed(): "])),
        do(send(l_stringBuffer, jm_appendfloat, [send(this, jm_getAvgRed, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, ["getAvgRed(): "])),
        do(send(l_stringBuffer, jm_appendfloat, [send(this, jm_getAvgRed, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, ["getAvgGreen(): "])),
        do(send(l_stringBuffer, jm_appendfloat, [send(this, jm_getAvgGreen, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcColorAverage', i, jm_getAvgRed, [],
    [nop,
        ret(fld(this, f_avgRed))]).

    
jmethod('JcColorAverage', i, jm_setAvgRed, [l_avgRed],
    [nop,
        set(fld(this, f_avgRed), l_avgRed)]).

    
jmethod('JcColorAverage', i, jm_getAvgGreen, [],
    [nop,
        ret(fld(this, f_avgGreen))]).

    
jmethod('JcColorAverage', i, jm_setAvgGreen, [l_avgGreen],
    [nop,
        set(fld(this, f_avgGreen), l_avgGreen)]).

    
jmethod('JcColorAverage', i, jm_getAvgBlue, [],
    [nop,
        ret(fld(this, f_avgBlue))]).

    
jmethod('JcColorAverage', i, jm_setAvgBlue, [l_avgBlue],
    [nop,
        set(fld(this, f_avgBlue), l_avgBlue)]).

