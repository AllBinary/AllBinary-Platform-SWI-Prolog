% Generated Code Do Not Modify

jclass('JcLazyProgressCanvas', 'JcProgressCanvas', [], [], [], 'org.allbinary.graphics.canvas.transition.progress', class).

jmethod('JcLazyProgressCanvas', s, jclinit, [],
    [nop,
        do(scall('JcProgressCanvas', jclinit, []))]).

    
jmethod('JcLazyProgressCanvas', s, jnew, [l_title, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcLazyProgressCanvas', jinit_JcLazyProgressCanvas, [l_title, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcLazyProgressCanvas', i, jinit_JcLazyProgressCanvas, [l_title, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcProgressCanvas', jinit_JcProgressCanvas, [l_title, l_backgroundBasicColor, l_foregroundBasicColor]))]).

    
jmethod('JcLazyProgressCanvas', i, jm_start, [],
    [nop,
        do(sup(this, 'JcProgressCanvas', jm_start, [])),
        set(fld(this, f_hasPainted), false)]).

    
jmethod('JcLazyProgressCanvas', i, jm_end, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_END_METHOD_NAME)])),
            do(send(this, jm_endActual, [])),
            set(fld(this, f_paintable), fld(this, f_GAUGE_PAINTABLE)),
            do(send(scall('JcImageCacheFactory', jm_getInstance, []), jm_runTask, [])),
            do(send(scall('JcImageCacheFactory', jm_getInstance, []), jm_progressEnded, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_END_METHOD_NAME)]))])], none)]).

    
jmethod('JcLazyProgressCanvas', i, jm_inGame, [],
    [nop,
        set(fld(this, f_inGameProcessor), scall('JcProcessor', jm_getInstance, []))]).

    
jmethod('JcLazyProgressCanvas', i, jm_endFromInitialLazyLoadingComplete, [],
    [nop,
        do(sup(this, 'JcProgressCanvas', jm_endFromInitialLazyLoadingComplete, [])),
        set(fld(this, f_paintable), scall('JcNullPaintable', jm_getInstance, []))]).

    
jmethod('JcLazyProgressCanvas', i, jm_endIfPaintedSinceStart, [],
    [nop,
        if(and(eq(fld(this, f_paintable), fld(this, f_GAUGE_PAINTABLE)), fld(this, f_hasPainted)), [
            do(send(this, jm_endFromInitialLazyLoadingComplete, []))], [])]).

