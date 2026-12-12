% Generated Code Do Not Modify

jclass('JcHealthBarTwodAnimation', 'JcHealthBarAnimation', [], [], [], 'org.allbinary.game.health', class).

jmethod('JcHealthBarTwodAnimation', s, jclinit, [],
    [nop,
        do(scall('JcHealthBarAnimation', jclinit, []))]).

    
jmethod('JcHealthBarTwodAnimation', s, jnew, [l_layerInterface, l_location],
    [ret(alloc('JcHealthBarTwodAnimation', jinit_JcHealthBarTwodAnimation, [l_layerInterface, l_location], false))]).

jmethod('JcHealthBarTwodAnimation', i, jinit_JcHealthBarTwodAnimation, [l_layerInterface, l_location],
    [nop,
        do(nv(this, 'JcHealthBarAnimation', jinit_JcHealthBarAnimation, [l_layerInterface, l_location]))]).

    
jmethod('JcHealthBarTwodAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        local(l_ax, send(send(fld(this, f_allbinaryLayer), jm_getViewPosition, []), jm_getX, [])),
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP3, [l_graphics, fld(this, f_basicColor), fld(this, f_colorP)])),
        do(send(l_graphics, jm_fillRect, [l_ax, bin(i, sub, send(this, jm_getY, []), 1), fld(this, f_x2), fld(this, f_thickness)]))]).

