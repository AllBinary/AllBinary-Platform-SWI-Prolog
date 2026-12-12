% Generated Code Do Not Modify

jclass('JcFrameUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.math', class).

jmethod('JcFrameUtil', s, jclinit, [],
    [nop,
        set(sf('JcFrameUtil', 'instance'), new('JcFrameUtil', []))]).

    
jmethod('JcFrameUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFrameUtil', 'instance'))]).

    
jmethod('JcFrameUtil', s, jnew, [],
    [ret(alloc('JcFrameUtil', jinit_JcFrameUtil, [], false))]).

jmethod('JcFrameUtil', i, jinit_JcFrameUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcFrameUtil', i, jm_getFrameForAngle, [l_angle, l_angleIncrement],
    [nop,
        ret(bin(i, div, send(this, jm_adjustAngleToFrameAngle, [conv(i, l_angle)]), l_angleIncrement))]).

    
jmethod('JcFrameUtil', i, jm_getFrameAngle, [l_frame, l_angleIncrement],
    [nop,
        local(l_frameAngle, bin(i, sub, bin(i, mul, l_angleIncrement, l_frame), 90)),
        ret(send(this, jm_adjustAngleToFrameAngle, [l_frameAngle]))]).

    
jmethod('JcFrameUtil', i, jm_adjustAngleToFrameAngle, [l_currentAngle],
    [nop,
        local(l_angleFactory, scall('JcAngleFactory', jm_getInstance, [])),
        if(cmp(gt, l_currentAngle, 359), [
            set(l_currentAngle, bin(i, sub, l_currentAngle, conv(i, fld(l_angleFactory, f_TOTAL_ANGLE)))),
            while(cmp(gt, l_currentAngle, 359), [
                set(l_currentAngle, bin(i, sub, l_currentAngle, conv(i, fld(l_angleFactory, f_TOTAL_ANGLE))))])], []),
        if(cmp(lt, l_currentAngle, 0), [
            set(l_currentAngle, bin(i, add, l_currentAngle, conv(i, fld(l_angleFactory, f_TOTAL_ANGLE)))),
            while(cmp(lt, l_currentAngle, 0), [
                set(l_currentAngle, bin(i, add, l_currentAngle, conv(i, fld(l_angleFactory, f_TOTAL_ANGLE))))])], []),
        ret(l_currentAngle)]).

