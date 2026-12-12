% Generated Code Do Not Modify

jclass('JcUpgradableWideRTSLayerPaintable', 'JcRTSLayerCompositePaintable', [], [f_cost = null], [], 'org.allbinary.game.layer', class).

jmethod('JcUpgradableWideRTSLayerPaintable', s, jclinit, [],
    [nop,
        do(scall('JcRTSLayerCompositePaintable', jclinit, []))]).

    
jmethod('JcUpgradableWideRTSLayerPaintable', s, jnew, [l_upgradableRTSLayerHudPaintable],
    [ret(alloc('JcUpgradableWideRTSLayerPaintable', jinit_JcUpgradableWideRTSLayerPaintable, [l_upgradableRTSLayerHudPaintable], false))]).

jmethod('JcUpgradableWideRTSLayerPaintable', i, jinit_JcUpgradableWideRTSLayerPaintable, [l_upgradableRTSLayerHudPaintable],
    [nop,
        do(nv(this, 'JcRTSLayerCompositePaintable', jinit_JcRTSLayerCompositePaintable, [l_upgradableRTSLayerHudPaintable])),
        set(fld(this, f_cost), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcUpgradableWideRTSLayerPaintable', i, jm_update, [l_rtsLayer],
    [nop,
        if(any([and(ne(l_rtsLayer, null), not(inst(l_rtsLayer, 'JcRTSLayer')))]), [ret(sup(this, 'JcRTSLayerCompositePaintable', jm_update, [l_rtsLayer]))], []),
        do(sup(this, 'JcRTSLayerCompositePaintable', jm_update, [l_rtsLayer])),
        do(send(this, jm_setCost, [send(send(send(send(new('JcStringMaker', []), jm_append, [send(this, jm_getUpgradeCost, [])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [send(this, jm_getDownGradeCost, [])]), jm_toString, [])]))]).

    
jmethod('JcUpgradableWideRTSLayerPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcRTSLayerCompositePaintable', jm_paint, [l_graphics]))], []),
        do(send(l_graphics, jm_drawString, [send(this, jm_getCost, []), fld(fld(this, f_upgradableRTSLayerHudPaintable), f_textX), fld(fld(this, f_upgradableRTSLayerHudPaintable), f_costY), 0]))]).

    
jmethod('JcUpgradableWideRTSLayerPaintable', i, jm_setCost, [l_cost],
    [nop,
        set(fld(this, f_cost), l_cost)]).

    
jmethod('JcUpgradableWideRTSLayerPaintable', i, jm_getCost, [],
    [nop,
        ret(fld(this, f_cost))]).

