% Generated Code Do Not Modify

jclass('JcBufferedGameCanvasPaintHelper', 'JcProcessPaintable', [], [f_gameCanvas = null, f_offScreenImage = null, f_previousImage = null, f_circularIndexUtil = null, f_drawCircularIndexUtil = null, f_anchor = 0], ['MAX_IMAGES' = 0], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcBufferedGameCanvasPaintHelper', s, jclinit, [],
    [nop,
        do(scall('JcProcessPaintable', jclinit, [])),
        set(sf('JcBufferedGameCanvasPaintHelper', 'MAX_IMAGES'), 4)]).

    
jmethod('JcBufferedGameCanvasPaintHelper', s, jnew, [l_gameCanvas],
    [ret(alloc('JcBufferedGameCanvasPaintHelper', jinit_JcBufferedGameCanvasPaintHelper, [l_gameCanvas], false))]).

jmethod('JcBufferedGameCanvasPaintHelper', i, jinit_JcBufferedGameCanvasPaintHelper, [l_gameCanvas],
    [nop,
        do(nv(this, 'JcProcessPaintable', jinit_JcProcessPaintable, [])),
        set(fld(this, f_gameCanvas), sf('JcNullCanvas', 'NULL_CANVAS')),
        set(fld(this, f_offScreenImage), newarr([sf('JcBufferedGameCanvasPaintHelper', 'MAX_IMAGES')], null)),
        set(fld(this, f_previousImage), sf('JcNullImage', 'NULL_IMAGE')),
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstance, [sf('JcBufferedGameCanvasPaintHelper', 'MAX_IMAGES')])),
        set(fld(this, f_drawCircularIndexUtil), scall('JcCircularIndexUtil', jm_createInstanceAt, [bin(i, sub, sf('JcBufferedGameCanvasPaintHelper', 'MAX_IMAGES'), 1), sf('JcBufferedGameCanvasPaintHelper', 'MAX_IMAGES')])),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT')),
        throw(new('JcException', ["No Longer Used"]))]).

    
jmethod('JcBufferedGameCanvasPaintHelper', i, jm_process, [],
    [nop,
        local(l_myCanvas, fld(this, f_gameCanvas)),
        do(send(l_myCanvas, jm_draw, [send(idx(fld(this, f_offScreenImage), send(fld(this, f_circularIndexUtil), jm_getIndex, [])), jm_getGraphics, [])])),
        do(send(fld(this, f_circularIndexUtil), jm_next, [])),
        do(send(fld(this, f_drawCircularIndexUtil), jm_next, []))]).

    
jmethod('JcBufferedGameCanvasPaintHelper', i, jm_paint, [l_graphics],
    [nop,
        set(fld(this, f_previousImage), idx(fld(this, f_offScreenImage), send(fld(this, f_drawCircularIndexUtil), jm_getIndex, []))),
        do(send(l_graphics, jm_drawImage, [fld(this, f_previousImage), 0, 0, fld(this, f_anchor)]))]).

