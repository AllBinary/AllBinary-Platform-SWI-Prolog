% Generated Code Do Not Modify

jclass('JcOverlayPaintable', 'JcInitUpdatePaintable', [], [f_logUtil = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcOverlayPaintable', s, jclinit, [],
    [nop,
        do(scall('JcInitUpdatePaintable', jclinit, []))]).

    
jmethod('JcOverlayPaintable', s, jnew, [],
    [ret(alloc('JcOverlayPaintable', jinit_JcOverlayPaintable, [], false))]).

jmethod('JcOverlayPaintable', i, jinit_JcOverlayPaintable, [],
    [nop,
        do(nv(this, 'JcInitUpdatePaintable', jinit_JcInitUpdatePaintable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcOverlayPaintable', i, jm_update, [],
    [nop,
        try([], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_UPDATE), l_e]))])], none)]).

    
jmethod('JcOverlayPaintable', i, jm_paint, [l_graphics],
    [nop]).

