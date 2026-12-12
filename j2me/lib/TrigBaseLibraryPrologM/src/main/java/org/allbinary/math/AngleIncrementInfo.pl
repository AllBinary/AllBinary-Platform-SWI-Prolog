% Generated Code Do Not Modify

jclass('JcAngleIncrementInfo', 'JObject', [], [f_angleIncrement = 0, f_DOWN_FRAME = null, f_UP_FRAME = null, f_LEFT_FRAME = null, f_RIGHT_FRAME = null, f_frameUtil = null], ['INCREMENT' = null], 'org.allbinary.math', class).

jmethod('JcAngleIncrementInfo', s, jclinit, [],
    [nop,
        set(sf('JcAngleIncrementInfo', 'INCREMENT'), "Inc: ")]).

    
jmethod('JcAngleIncrementInfo', s, jnew, [l_angleIncrement],
    [ret(alloc('JcAngleIncrementInfo', jinit_JcAngleIncrementInfo, [l_angleIncrement], false))]).

jmethod('JcAngleIncrementInfo', i, jinit_JcAngleIncrementInfo, [l_angleIncrement],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_frameUtil), scall('JcFrameUtil', jm_getInstance, [])),
        set(fld(this, f_angleIncrement), l_angleIncrement),
        local(l_angleFactory, scall('JcAngleFactory', jm_getInstance, [])),
        local(l_smallIntegerSingletonFactory, scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
        set(fld(this, f_DOWN_FRAME), send(l_smallIntegerSingletonFactory, jm_getAt, [bin(i, div, send(fld(l_angleFactory, f_DOWN), jm_getValue, []), fld(this, f_angleIncrement))])),
        set(fld(this, f_UP_FRAME), send(l_smallIntegerSingletonFactory, jm_getAt, [conv(i, send(fld(l_angleFactory, f_UP), jm_getValue, []))])),
        set(fld(this, f_LEFT_FRAME), send(l_smallIntegerSingletonFactory, jm_getAt, [bin(i, div, send(fld(l_angleFactory, f_LEFT), jm_getValue, []), fld(this, f_angleIncrement))])),
        set(fld(this, f_RIGHT_FRAME), send(l_smallIntegerSingletonFactory, jm_getAt, [bin(i, div, send(fld(l_angleFactory, f_RIGHT), jm_getValue, []), fld(this, f_angleIncrement))]))]).

    
jmethod('JcAngleIncrementInfo', i, jm_getFrameAngle, [l_frame],
    [nop,
        ret(send(fld(this, f_frameUtil), jm_getFrameAngle, [l_frame, conv(i, fld(this, f_angleIncrement))]))]).

    
jmethod('JcAngleIncrementInfo', i, jm_getAngleIncrement, [],
    [nop,
        ret(fld(this, f_angleIncrement))]).

    
jmethod('JcAngleIncrementInfo', i, jm_toString, [],
    [nop,
        ret(send(send(send(new('JcStringMaker', []), jm_append, [sf('JcAngleIncrementInfo', 'INCREMENT')]), jm_appendshort, [fld(this, f_angleIncrement)]), jm_toString, []))]).

    
jmethod('JcAngleIncrementInfo', i, jm_getClosestGeneralDirection, [l_angle],
    [nop,
        local(l_closestDirection, send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [360])),
        if(cmp(lt, bin(i, sub, send(fld(this, f_UP_FRAME), jm_intValue, []), conv(i, l_angle)), bin(i, sub, send(l_closestDirection, jm_intValue, []), conv(i, l_angle))), [
            set(l_closestDirection, fld(this, f_UP_FRAME))], []),
        if(cmp(lt, bin(i, sub, send(fld(this, f_DOWN_FRAME), jm_intValue, []), conv(i, l_angle)), bin(i, sub, send(l_closestDirection, jm_intValue, []), conv(i, l_angle))), [
            set(l_closestDirection, fld(this, f_DOWN_FRAME))], []),
        if(cmp(lt, bin(i, sub, send(fld(this, f_LEFT_FRAME), jm_intValue, []), conv(i, l_angle)), bin(i, sub, send(l_closestDirection, jm_intValue, []), conv(i, l_angle))), [
            set(l_closestDirection, fld(this, f_LEFT_FRAME))], []),
        if(cmp(lt, bin(i, sub, send(fld(this, f_RIGHT_FRAME), jm_intValue, []), conv(i, l_angle)), bin(i, sub, send(l_closestDirection, jm_intValue, []), conv(i, l_angle))), [
            set(l_closestDirection, fld(this, f_RIGHT_FRAME))], []),
        ret(send(l_closestDirection, jm_intValue, []))]).

