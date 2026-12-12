% Generated Code Do Not Modify

jclass('JcAngleIncrementInfoFactory', 'JObject', [], [f_angleIncrementInfo = null], ['instance' = null], 'org.allbinary.math', class).

jmethod('JcAngleIncrementInfoFactory', s, jclinit, [],
    [nop,
        set(sf('JcAngleIncrementInfoFactory', 'instance'), new('JcAngleIncrementInfoFactory', []))]).

jmethod('JcAngleIncrementInfoFactory', s, jnew, [],
    [ret(alloc('JcAngleIncrementInfoFactory', jinit_JcAngleIncrementInfoFactory, [], false))]).

jmethod('JcAngleIncrementInfoFactory', i, jinit_JcAngleIncrementInfoFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_angleIncrementInfo), newarr([conv(i, fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE))], null))]).

    
jmethod('JcAngleIncrementInfoFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAngleIncrementInfoFactory', 'instance'))]).

    
jmethod('JcAngleIncrementInfoFactory', i, jm_getAt, [l_angleIncrement],
    [nop,
        local(l_halfAngleIncrement, bin(i, shr, conv(i, l_angleIncrement), 1)),
        local(l_angleIncrementInfo, null),
        local(l_angleIncrementInfoCanBeNull, idx(fld(this, f_angleIncrementInfo), l_halfAngleIncrement)),
        if(eq(l_angleIncrementInfoCanBeNull, null), [
            set(l_angleIncrementInfo, new('JcAngleIncrementInfo', [l_angleIncrement])),
            set(idx(fld(this, f_angleIncrementInfo), l_halfAngleIncrement), l_angleIncrementInfo),
            ret(l_angleIncrementInfo)], [
            set(l_angleIncrementInfo, l_angleIncrementInfoCanBeNull)]),
        ret(l_angleIncrementInfo)]).

