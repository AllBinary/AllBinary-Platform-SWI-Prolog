% Generated Code Do Not Modify

jclass('JcBottomLimiter', 'JObject', [], [f_bottom = 0, f_deltaY = 0, f_lower = 0, f_higher = 0], ['instance' = null], 'org.allbinary.business.advertisement', class).

jmethod('JcBottomLimiter', s, jclinit, [],
    [nop,
        set(sf('JcBottomLimiter', 'instance'), new('JcBottomLimiter', []))]).

    
jmethod('JcBottomLimiter', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBottomLimiter', 'instance'))]).

    
jmethod('JcBottomLimiter', s, jnew, [],
    [ret(alloc('JcBottomLimiter', jinit_JcBottomLimiter, [], false))]).

jmethod('JcBottomLimiter', i, jinit_JcBottomLimiter, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBottomLimiter', i, jm_init, [l_lower, l_higher],
    [nop,
        set(fld(this, f_lower), l_lower),
        set(fld(this, f_higher), l_higher)]).

    
jmethod('JcBottomLimiter', i, jm_update, [],
    [nop,
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        local(l_gameAdState, send(scall('JcGameAdStateFactory', jm_getInstance, []), jm_getCurrentInstance, [])),
        if(send(l_gameAdState, jm_isShowingAt, []), [
            set(fld(this, f_deltaY), fld(this, f_higher))], [
            set(fld(this, f_deltaY), fld(this, f_lower))]),
        set(fld(this, f_bottom), bin(i, sub, send(l_displayInfo, jm_getLastHeight, []), fld(this, f_deltaY)))]).

    
jmethod('JcBottomLimiter', i, jm_getDeltaY, [],
    [nop,
        ret(fld(this, f_deltaY))]).

    
jmethod('JcBottomLimiter', i, jm_getBottom, [],
    [nop,
        ret(fld(this, f_bottom))]).

