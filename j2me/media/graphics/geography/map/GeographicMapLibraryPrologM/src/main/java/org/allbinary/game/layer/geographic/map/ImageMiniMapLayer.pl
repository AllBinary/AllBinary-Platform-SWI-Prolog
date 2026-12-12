% Generated Code Do Not Modify

jclass('JcImageMiniMapLayer', 'JcMiniMapLayer', [], [f_image_ImageMiniMapLayer = null, f_anchor = 0], [], 'org.allbinary.game.layer.geographic.map', class).

jmethod('JcImageMiniMapLayer', s, jclinit, [],
    [nop,
        do(scall('JcMiniMapLayer', jclinit, []))]).

    
jmethod('JcImageMiniMapLayer', s, jnew, [l_geographicMapInterface, l_viewPosition],
    [ret(alloc('JcImageMiniMapLayer', jinit_JcImageMiniMapLayer, [l_geographicMapInterface, l_viewPosition], false))]).

jmethod('JcImageMiniMapLayer', i, jinit_JcImageMiniMapLayer, [l_geographicMapInterface, l_viewPosition],
    [nop,
        do(nv(this, 'JcMiniMapLayer', jinit_JcMiniMapLayer, [l_geographicMapInterface, l_viewPosition])),
        set(fld(this, f_image_ImageMiniMapLayer), sf('JcNullImage', 'NULL_IMAGE')),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT'))]).

    
jmethod('JcImageMiniMapLayer', i, jm_init, [],
    [nop,
        local(l_aWidth, send(fld(this, f_allBinaryTiledLayer), jm_getWidth, [])),
        local(l_aHeight, send(fld(this, f_allBinaryTiledLayer), jm_getHeight, [])),
        set(fld(this, f_image_ImageMiniMapLayer), scall('JcPaintableToImageUtil', jm_getImage, [fld(this, f_allBinaryTiledLayer), l_aWidth, l_aHeight]))]).

    
jmethod('JcImageMiniMapLayer', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcMiniMapLayer', jm_paint, [l_graphics]))], []),
        do(send(l_graphics, jm_drawImage, [fld(this, f_image_ImageMiniMapLayer), fld(this, f_x), fld(this, f_y), fld(this, f_anchor)])),
        do(send(this, jm_paintDots, [l_graphics]))]).

