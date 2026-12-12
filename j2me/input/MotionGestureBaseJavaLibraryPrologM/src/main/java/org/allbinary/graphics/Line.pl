% Generated Code Do Not Modify

jclass('JcLine', 'JObject', [], [f_p1 = null, f_p2 = null, f_deltaX = 0.0, f_deltaY = 0.0], [], 'org.allbinary.graphics', class).

jmethod('JcLine', s, jclinit, [],
    [nop]).

    
jmethod('JcLine', s, jnew, [l_p1, l_p2],
    [ret(alloc('JcLine', jinit_JcLine, [l_p1, l_p2], false))]).

jmethod('JcLine', i, jinit_JcLine, [l_p1, l_p2],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_p1), fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO)),
        set(fld(this, f_p2), fld(this, f_p1)),
        do(send(this, jm_setP1, [l_p1])),
        do(send(this, jm_setP2, [l_p2]))]).

    
jmethod('JcLine', i, jm_getGradient, [],
    [nop,
        ret(bin(d, div, send(this, jm_getDeltaY, []), send(this, jm_getDeltaX, [])))]).

    
jmethod('JcLine', i, jm_update, [],
    [nop,
        set(fld(this, f_deltaX), bin(d, sub, conv(d, send(send(this, jm_getP1, []), jm_getX, [])), conv(d, send(send(this, jm_getP2, []), jm_getX, [])))),
        set(fld(this, f_deltaY), bin(d, sub, conv(d, send(send(this, jm_getP1, []), jm_getY, [])), conv(d, send(send(this, jm_getP2, []), jm_getY, []))))]).

    
jmethod('JcLine', i, jm_getDeltaX, [],
    [nop,
        ret(fld(this, f_deltaX))]).

    
jmethod('JcLine', i, jm_getDeltaY, [],
    [nop,
        ret(fld(this, f_deltaY))]).

    
jmethod('JcLine', i, jm_getP1, [],
    [nop,
        ret(fld(this, f_p1))]).

    
jmethod('JcLine', i, jm_getP2, [],
    [nop,
        ret(fld(this, f_p2))]).

    
jmethod('JcLine', i, jm_setP1, [l_p1],
    [nop,
        set(fld(this, f_p1), l_p1),
        do(send(this, jm_update, []))]).

    
jmethod('JcLine', i, jm_setP2, [l_p2],
    [nop,
        set(fld(this, f_p2), l_p2),
        do(send(this, jm_update, []))]).

