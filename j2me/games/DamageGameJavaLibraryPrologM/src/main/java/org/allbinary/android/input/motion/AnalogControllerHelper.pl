% Generated Code Do Not Modify

jclass('JcAnalogControllerHelper', 'JObject', [], [f_reduceTimeFactor = 0, f_SCALE_VALUE = 0, f_rightTimeElapsedHelper = null, f_leftTimeElapsedHelper = null, f_downTimeElapsedHelper = null, f_upTimeElapsedHelper = null], [], 'org.allbinary.android.input.motion', class).

jmethod('JcAnalogControllerHelper', s, jclinit, [],
    [nop]).

    
jmethod('JcAnalogControllerHelper', s, jnew, [l_reduceTimeFactor],
    [ret(alloc('JcAnalogControllerHelper', jinit_JcAnalogControllerHelper, [l_reduceTimeFactor], false))]).

jmethod('JcAnalogControllerHelper', i, jinit_JcAnalogControllerHelper, [l_reduceTimeFactor],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_SCALE_VALUE), fld(scall('JcAnalogControllerConfigurationFactory', jm_getInstance, []), f_SCALE_VALUE)),
        set(fld(this, f_rightTimeElapsedHelper), new('JcTimeDelayHelper', [0])),
        set(fld(this, f_leftTimeElapsedHelper), new('JcTimeDelayHelper', [0])),
        set(fld(this, f_downTimeElapsedHelper), new('JcTimeDelayHelper', [0])),
        set(fld(this, f_upTimeElapsedHelper), new('JcTimeDelayHelper', [0])),
        set(fld(this, f_reduceTimeFactor), l_reduceTimeFactor)]).

    
jmethod('JcAnalogControllerHelper', i, jm_right, [l_collidableDestroyableDamageableLayer, l_xAnalogValue],
    [nop,
        set(fld(fld(this, f_rightTimeElapsedHelper), f_delay), bin(i, shr, bin(i, sub, fld(this, f_SCALE_VALUE), l_xAnalogValue), fld(this, f_reduceTimeFactor))),
        if(send(fld(this, f_rightTimeElapsedHelper), jm_isTimeTNT, []), [
            do(send(l_collidableDestroyableDamageableLayer, jm_right, []))], [])]).

    
jmethod('JcAnalogControllerHelper', i, jm_left, [l_collidableDestroyableDamageableLayer, l_xAnalogValue],
    [nop,
        set(fld(fld(this, f_leftTimeElapsedHelper), f_delay), bin(i, shr, bin(i, add, fld(this, f_SCALE_VALUE), l_xAnalogValue), fld(this, f_reduceTimeFactor))),
        if(send(fld(this, f_leftTimeElapsedHelper), jm_isTimeTNT, []), [
            do(send(l_collidableDestroyableDamageableLayer, jm_left, []))], [])]).

    
jmethod('JcAnalogControllerHelper', i, jm_up, [l_collidableDestroyableDamageableLayer, l_xAnalogValue],
    [nop,
        set(fld(fld(this, f_upTimeElapsedHelper), f_delay), bin(i, shr, bin(i, sub, fld(this, f_SCALE_VALUE), l_xAnalogValue), fld(this, f_reduceTimeFactor))),
        if(send(fld(this, f_upTimeElapsedHelper), jm_isTimeTNT, []), [
            do(send(l_collidableDestroyableDamageableLayer, jm_up, []))], [])]).

    
jmethod('JcAnalogControllerHelper', i, jm_down, [l_collidableDestroyableDamageableLayer, l_xAnalogValue],
    [nop,
        set(fld(fld(this, f_downTimeElapsedHelper), f_delay), bin(i, shr, bin(i, add, fld(this, f_SCALE_VALUE), l_xAnalogValue), fld(this, f_reduceTimeFactor))),
        if(send(fld(this, f_downTimeElapsedHelper), jm_isTimeTNT, []), [
            do(send(l_collidableDestroyableDamageableLayer, jm_down, []))], [])]).

