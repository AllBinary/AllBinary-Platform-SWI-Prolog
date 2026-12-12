% Generated Code Do Not Modify

jclass('JcHudGraphicsPosition', 'JObject', [], [f_anchor = 0, f_point = null], ['NULL_HUD_GRAPHICS_POSITION' = null], 'org.allbinary.game.graphics.hud', class).

jmethod('JcHudGraphicsPosition', s, jclinit, [],
    [nop,
        set(sf('JcHudGraphicsPosition', 'NULL_HUD_GRAPHICS_POSITION'), new('JcHudGraphicsPosition', [fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO), 9]))]).

    
jmethod('JcHudGraphicsPosition', s, jnew, [l_point, l_anchor],
    [ret(alloc('JcHudGraphicsPosition', jinit_JcHudGraphicsPosition, [l_point, l_anchor], false))]).

jmethod('JcHudGraphicsPosition', i, jinit_JcHudGraphicsPosition, [l_point, l_anchor],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_point), fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO)),
        do(send(this, jm_setAnchor, [l_anchor])),
        do(send(this, jm_setPoint, [l_point]))]).

    
jmethod('JcHudGraphicsPosition', i, jm_getAnchor, [],
    [nop,
        ret(fld(this, f_anchor))]).

    
jmethod('JcHudGraphicsPosition', i, jm_setAnchor, [l_anchor],
    [nop,
        set(fld(this, f_anchor), l_anchor)]).

    
jmethod('JcHudGraphicsPosition', i, jm_getPoint, [],
    [nop,
        ret(fld(this, f_point))]).

    
jmethod('JcHudGraphicsPosition', i, jm_setPoint, [l_point],
    [nop,
        set(fld(this, f_point), l_point)]).

