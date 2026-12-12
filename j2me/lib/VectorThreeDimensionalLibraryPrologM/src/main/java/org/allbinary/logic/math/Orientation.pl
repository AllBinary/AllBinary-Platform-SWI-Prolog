% Generated Code Do Not Modify

jclass('JcOrientation', 'JObject', [], [f_yaw = null, f_pitch = null, f_roll = null], ['NONE' = null, 'SINGLETON' = null], 'org.allbinary.logic.math', class).

jmethod('JcOrientation', s, jclinit, [],
    [nop,
        set(sf('JcOrientation', 'NONE'), new('JcOrientation', [0, 0, 0])),
        set(sf('JcOrientation', 'SINGLETON'), new('JcOrientation', [0, 0, 0]))]).

    
jmethod('JcOrientation', s, jm_getInstance, [l_yaw, l_pitch, l_roll],
    [nop,
        do(send(fld(sf('JcOrientation', 'SINGLETON'), f_yaw), jm_setint, [l_yaw])),
        do(send(fld(sf('JcOrientation', 'SINGLETON'), f_pitch), jm_setint, [l_pitch])),
        do(send(fld(sf('JcOrientation', 'SINGLETON'), f_roll), jm_setint, [l_roll])),
        ret(sf('JcOrientation', 'SINGLETON'))]).

    
jmethod('JcOrientation', s, jnew, [l_yaw, l_pitch, l_roll],
    [ret(alloc('JcOrientation', jinit_JcOrientation, [l_yaw, l_pitch, l_roll], false))]).

jmethod('JcOrientation', i, jinit_JcOrientation, [l_yaw, l_pitch, l_roll],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_yaw), new('JcBasicDecimal', [0])),
        set(fld(this, f_pitch), new('JcBasicDecimal', [0])),
        set(fld(this, f_roll), new('JcBasicDecimal', [0])),
        do(send(fld(this, f_yaw), jm_setint, [l_yaw])),
        do(send(fld(this, f_pitch), jm_setint, [l_pitch])),
        do(send(fld(this, f_roll), jm_setint, [l_roll]))]).

    
jmethod('JcOrientation', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Y: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_yaw), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [" P: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_pitch), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [" R: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_roll), jm_toString, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

