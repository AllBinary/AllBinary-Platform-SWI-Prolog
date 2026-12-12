% Generated Code Do Not Modify

jclass('JcLapInfo', 'JObject', [], [f_numberOfLaps = 0, f_totalLaps = 0], ['NULL_LAP_INFO' = null], 'org.allbinary.game.layer.hud', class).

jmethod('JcLapInfo', s, jclinit, [],
    [nop,
        set(sf('JcLapInfo', 'NULL_LAP_INFO'), new('JcLapInfo', [neg(i, 1)]))]).

    
jmethod('JcLapInfo', s, jnew, [l_totalLaps],
    [ret(alloc('JcLapInfo', jinit_JcLapInfo, [l_totalLaps], false))]).

jmethod('JcLapInfo', i, jinit_JcLapInfo, [l_totalLaps],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_totalLaps), l_totalLaps),
        set(fld(this, f_numberOfLaps), 1)]).

    
jmethod('JcLapInfo', i, jm_add, [],
    [nop,
        do(pre(fld(this, f_numberOfLaps), i, 1))]).

    
jmethod('JcLapInfo', i, jm_getCurrentLap, [],
    [nop,
        ret(fld(this, f_numberOfLaps))]).

    
jmethod('JcLapInfo', i, jm_getTotalLaps, [],
    [nop,
        ret(fld(this, f_totalLaps))]).

    
jmethod('JcLapInfo', i, jm_isDone, [],
    [nop,
        if(cmp(ge, fld(this, f_numberOfLaps), fld(this, f_totalLaps)), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcLapInfo', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["isDone: "])),
        do(send(l_stringBuffer, jm_appendboolean, [send(this, jm_isDone, [])])),
        do(send(l_stringBuffer, jm_append, [" CurrentLap: "])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getCurrentLap, [])])),
        do(send(l_stringBuffer, jm_append, [" Total Laps: "])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getTotalLaps, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

