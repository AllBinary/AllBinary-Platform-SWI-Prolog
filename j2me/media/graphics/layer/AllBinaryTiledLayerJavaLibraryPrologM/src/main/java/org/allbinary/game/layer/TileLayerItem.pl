% Generated Code Do Not Modify

jclass('JcTileLayerItem', 'JcABCustomItem', ['JcABCustomItemInterface'], [f_tiledLayer = null], [], 'org.allbinary.game.layer', class).

jmethod('JcTileLayerItem', s, jclinit, [],
    [nop,
        do(scall('JcABCustomItem', jclinit, []))]).

    
jmethod('JcTileLayerItem', s, jnew, [l_label, l_tiledLayer, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcTileLayerItem', jinit_JcTileLayerItem, [l_label, l_tiledLayer, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcTileLayerItem', i, jinit_JcTileLayerItem, [l_label, l_tiledLayer, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcABCustomItem', jinit_JcABCustomItem, [l_label, l_backgroundBasicColor, l_foregroundBasicColor])),
        set(fld(this, f_tiledLayer), l_tiledLayer)]).

    
jmethod('JcTileLayerItem', i, jm_setOwner, [l_owner],
    [nop,
        if(any([and(ne(l_owner, null), not(inst(l_owner, 'JcScreen')))]), [ret(sup(this, 'JcABCustomItem', jm_setOwner, [l_owner]))], [])]).

    
jmethod('JcTileLayerItem', i, jm_getMinimumWidth, [],
    [nop,
        ret(send(fld(this, f_tiledLayer), jm_getWidth, []))]).

    
jmethod('JcTileLayerItem', i, jm_getMinimumHeight, [],
    [nop,
        ret(send(fld(this, f_tiledLayer), jm_getHeight, []))]).

    
jmethod('JcTileLayerItem', i, jm_getMinContentHeight, [],
    [nop,
        ret(send(fld(this, f_tiledLayer), jm_getHeight, []))]).

    
jmethod('JcTileLayerItem', i, jm_getMinContentWidth, [],
    [nop,
        ret(send(fld(this, f_tiledLayer), jm_getWidth, []))]).

    
jmethod('JcTileLayerItem', i, jm_getPrefContentHeight, [l_width],
    [nop,
        ret(send(fld(this, f_tiledLayer), jm_getHeight, []))]).

    
jmethod('JcTileLayerItem', i, jm_getPrefContentWidth, [l_height],
    [nop,
        ret(send(fld(this, f_tiledLayer), jm_getWidth, []))]).

    
jmethod('JcTileLayerItem', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcABCustomItem', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(fld(this, f_tiledLayer), jm_setPosition, [l_x, l_y, send(fld(this, f_tiledLayer), jm_getZP, [])])),
        do(send(fld(this, f_tiledLayer), jm_paint, [l_graphics]))]).

    
jmethod('JcTileLayerItem', i, jm_paintUnselected, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcABCustomItem', jm_paintUnselected, [l_graphics, l_x, l_y]))], [])]).

    
jmethod('JcTileLayerItem', i, jm_getLabel, [],
    [nop,
        ret(sup(this, 'JcABCustomItem', jm_getLabel, []))]).

