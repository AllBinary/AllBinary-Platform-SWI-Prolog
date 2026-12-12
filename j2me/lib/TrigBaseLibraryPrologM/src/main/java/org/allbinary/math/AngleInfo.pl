% Generated Code Do Not Modify

jclass('JcAngleInfo', 'JObject', [], [f_angleIncrementInfo = null, f_angle = 0, f_frameUtil = null], ['ANGLE' = null], 'org.allbinary.math', class).

jmethod('JcAngleInfo', s, jclinit, [],
    [nop,
        set(sf('JcAngleInfo', 'ANGLE'), "Angle: ")]).

    
jmethod('JcAngleInfo', s, jm_getInstance, [l_angleIncrement],
    [nop,
        ret(new('JcAngleInfo', [send(scall('JcAngleIncrementInfoFactory', jm_getInstance, []), jm_getAt, [l_angleIncrement])]))]).

    
jmethod('JcAngleInfo', s, jnew, [l_angleIncrementInfo],
    [ret(alloc('JcAngleInfo', jinit_JcAngleInfo, [l_angleIncrementInfo], false))]).

jmethod('JcAngleInfo', i, jinit_JcAngleInfo, [l_angleIncrementInfo],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_angle), 0),
        set(fld(this, f_frameUtil), scall('JcFrameUtil', jm_getInstance, [])),
        set(fld(this, f_angleIncrementInfo), l_angleIncrementInfo)]).

    
jmethod('JcAngleInfo', i, jm_adjustAngle, [l_frame],
    [nop,
        local(l_newAngle, bin(i, sub, bin(i, mul, conv(i, send(fld(this, f_angleIncrementInfo), jm_getAngleIncrement, [])), l_frame), 90)),
        do(send(this, jm_setAngle, [conv(s, send(fld(this, f_frameUtil), jm_adjustAngleToFrameAngle, [l_newAngle]))]))]).

    
jmethod('JcAngleInfo', i, jm_getAngle, [],
    [nop,
        ret(fld(this, f_angle))]).

    
jmethod('JcAngleInfo', i, jm_setAngle, [l_angle],
    [nop,
        set(fld(this, f_angle), l_angle)]).

    
jmethod('JcAngleInfo', i, jm_getAngleIncrementInfo, [],
    [nop,
        ret(fld(this, f_angleIncrementInfo))]).

    
jmethod('JcAngleInfo', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [sf('JcAngleInfo', 'ANGLE')])),
        do(send(l_stringBuffer, jm_appendshort, [fld(this, f_angle)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [send(this, jm_getAngleIncrementInfo, [])])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

