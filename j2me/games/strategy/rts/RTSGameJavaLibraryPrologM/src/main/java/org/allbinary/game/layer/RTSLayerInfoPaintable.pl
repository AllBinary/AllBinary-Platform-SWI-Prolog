% Generated Code Do Not Modify

jclass('JcRTSLayerInfoPaintable', 'JcInitUpdatePaintable', [], [f_initUpdatePaintable = null], [], 'org.allbinary.game.layer', class).

jmethod('JcRTSLayerInfoPaintable', s, jclinit, [],
    [nop,
        do(scall('JcInitUpdatePaintable', jclinit, []))]).

    
jmethod('JcRTSLayerInfoPaintable', s, jnew, [],
    [ret(alloc('JcRTSLayerInfoPaintable', jinit_JcRTSLayerInfoPaintable, [], false))]).

jmethod('JcRTSLayerInfoPaintable', i, jinit_JcRTSLayerInfoPaintable, [],
    [nop,
        do(nv(this, 'JcInitUpdatePaintable', jinit_JcInitUpdatePaintable, [])),
        set(fld(this, f_initUpdatePaintable), scall('JcNullInitUpdatePaintable', jm_getInstance, []))]).

    
jmethod('JcRTSLayerInfoPaintable', i, jm_update, [],
    [nop,
        do(send(fld(this, f_initUpdatePaintable), jm_update, []))]).

    
jmethod('JcRTSLayerInfoPaintable', i, jm_paint, [l_graphics],
    [nop,
        do(send(fld(this, f_initUpdatePaintable), jm_paint, [l_graphics]))]).

    
jmethod('JcRTSLayerInfoPaintable', i, jm_updateRTSLayerInfoInit, [l_hudPaintable],
    [nop,
        set(fld(this, f_initUpdatePaintable), l_hudPaintable)]).

    
jmethod('JcRTSLayerInfoPaintable', i, jm_updateRTSLayerInfoSelection, [l_hudPaintable],
    [nop,
        do(send(l_hudPaintable, jm_updateSelectionInfo, [])),
        set(fld(this, f_initUpdatePaintable), l_hudPaintable)]).

