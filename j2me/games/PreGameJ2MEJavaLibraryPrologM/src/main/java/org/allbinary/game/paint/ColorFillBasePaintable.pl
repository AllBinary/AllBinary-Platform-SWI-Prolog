% Generated Code Do Not Modify

jclass('JcColorFillBasePaintable', 'JcPaintable', ['JcColorCompositeInterface'], [f_basicColor = null, f_colorP = 0], [], 'org.allbinary.game.paint', class).

jmethod('JcColorFillBasePaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcColorFillBasePaintable', s, jnew, [l_basicColor],
    [ret(alloc('JcColorFillBasePaintable', jinit_JcColorFillBasePaintable, [l_basicColor], false))]).

jmethod('JcColorFillBasePaintable', i, jinit_JcColorFillBasePaintable, [l_basicColor],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_basicColor), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)),
        do(send(this, jm_setBasicColorP, [l_basicColor]))]).

    
jmethod('JcColorFillBasePaintable', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        if(any([and(ne(l_basicColor, null), not(inst(l_basicColor, 'JcBasicColor')))]), [ret(sup(this, 'JcPaintable', jm_setBasicColorP, [l_basicColor]))], []),
        set(fld(this, f_basicColor), l_basicColor),
        do(send(this, jm_setColor, [send(send(this, jm_getBasicColorP, []), jm_intValue, [])]))]).

    
jmethod('JcColorFillBasePaintable', i, jm_getBasicColorP, [],
    [nop,
        ret(fld(this, f_basicColor))]).

    
jmethod('JcColorFillBasePaintable', i, jm_getColor, [],
    [nop,
        ret(fld(this, f_colorP))]).

    
jmethod('JcColorFillBasePaintable', i, jm_setColor, [l_color],
    [nop,
        set(fld(this, f_colorP), l_color)]).

    
jmethod('JcColorFillBasePaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], [])]).

