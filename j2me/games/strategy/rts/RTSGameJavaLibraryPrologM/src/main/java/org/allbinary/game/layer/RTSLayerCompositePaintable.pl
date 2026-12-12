% Generated Code Do Not Modify

jclass('JcRTSLayerCompositePaintable', 'JcPaintable', [], [f_upgradeCost = null, f_downGradeCost = null, f_UPGRADE = null, f_DOWNGRADE = null, f_upgradableRTSLayerHudPaintable = null], [], 'org.allbinary.game.layer', class).

jmethod('JcRTSLayerCompositePaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcRTSLayerCompositePaintable', s, jnew, [l_upgradableRTSLayerHudPaintable],
    [ret(alloc('JcRTSLayerCompositePaintable', jinit_JcRTSLayerCompositePaintable, [l_upgradableRTSLayerHudPaintable], false))]).

jmethod('JcRTSLayerCompositePaintable', i, jinit_JcRTSLayerCompositePaintable, [l_upgradableRTSLayerHudPaintable],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_upgradeCost), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_downGradeCost), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_UPGRADE), "Up: $"),
        set(fld(this, f_DOWNGRADE), "Down: $-"),
        set(fld(this, f_upgradableRTSLayerHudPaintable), l_upgradableRTSLayerHudPaintable)]).

    
jmethod('JcRTSLayerCompositePaintable', i, jm_update, [l_rtsLayer],
    [nop,
        if(send(l_rtsLayer, jm_isUpgradeable, []), [
            do(send(this, jm_setUpgradeCost, [send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_UPGRADE)]), jm_appendint, [conv(i, send(l_rtsLayer, jm_getUpgradeCost, []))]), jm_toString, [])]))], [
            do(send(this, jm_setUpgradeCost, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]),
        if(send(l_rtsLayer, jm_isDowngradeable, []), [
            do(send(this, jm_setDownGradeCost, [send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_DOWNGRADE)]), jm_appendint, [send(l_rtsLayer, jm_getDowngradeCost, [])]), jm_toString, [])]))], [
            do(send(this, jm_setDownGradeCost, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))])]).

    
jmethod('JcRTSLayerCompositePaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        do(send(l_graphics, jm_drawString, [send(this, jm_getDownGradeCost, []), fld(fld(this, f_upgradableRTSLayerHudPaintable), f_textX), fld(fld(this, f_upgradableRTSLayerHudPaintable), f_costY1), 0])),
        do(send(l_graphics, jm_drawString, [send(this, jm_getUpgradeCost, []), fld(fld(this, f_upgradableRTSLayerHudPaintable), f_textX), fld(fld(this, f_upgradableRTSLayerHudPaintable), f_costY), 0]))]).

    
jmethod('JcRTSLayerCompositePaintable', i, jm_setUpgradeCost, [l_upgradeCost],
    [nop,
        set(fld(this, f_upgradeCost), l_upgradeCost)]).

    
jmethod('JcRTSLayerCompositePaintable', i, jm_getUpgradeCost, [],
    [nop,
        ret(fld(this, f_upgradeCost))]).

    
jmethod('JcRTSLayerCompositePaintable', i, jm_setDownGradeCost, [l_downGradeCost],
    [nop,
        set(fld(this, f_downGradeCost), l_downGradeCost)]).

    
jmethod('JcRTSLayerCompositePaintable', i, jm_getDownGradeCost, [],
    [nop,
        ret(fld(this, f_downGradeCost))]).

