% Generated Code Do Not Modify

jclass('JcLineAnimation', 'JcAnimation', ['JcColorCompositeInterface', 'JcPositionInterface'], [f_newLine = null, f_tempLine = null, f_line = null], [], 'org.allbinary.animation.vector', class).

jmethod('JcLineAnimation', s, jclinit, [],
    [nop,
        do(scall('JcAnimation', jclinit, []))]).

    
jmethod('JcLineAnimation', s, jnew, [l_basicColor],
    [ret(alloc('JcLineAnimation', jinit_JcLineAnimation, [l_basicColor], false))]).

jmethod('JcLineAnimation', i, jinit_JcLineAnimation, [l_basicColor],
    [nop,
        do(nv(this, 'JcAnimation', jinit_JcAnimation, [])),
        set(fld(this, f_newLine), newarr([2, 2], 0)),
        set(fld(this, f_tempLine), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY_ARRAY)),
        set(fld(this, f_line), newarr([2, 2], 0)),
        do(send(this, jm_setBasicColorP, [l_basicColor]))]).

    
jmethod('JcLineAnimation', i, jm_init, [l_x, l_y],
    [nop,
        set(idx(idx(fld(this, f_newLine), 0), 0), l_x),
        set(idx(idx(fld(this, f_newLine), 0), 1), l_y),
        set(idx(idx(fld(this, f_newLine), 1), 0), l_x),
        set(idx(idx(fld(this, f_newLine), 1), 1), l_y),
        set(fld(this, f_tempLine), fld(this, f_line)),
        set(fld(this, f_line), fld(this, f_newLine)),
        set(fld(this, f_newLine), fld(this, f_tempLine))]).

    
jmethod('JcLineAnimation', i, jm_setPosition, [l_x, l_y, l_z],
    [nop,
        set(idx(idx(fld(this, f_newLine), 0), 0), idx(idx(fld(this, f_line), 1), 0)),
        set(idx(idx(fld(this, f_newLine), 0), 1), idx(idx(fld(this, f_line), 1), 1)),
        set(idx(idx(fld(this, f_newLine), 1), 0), l_x),
        set(idx(idx(fld(this, f_newLine), 1), 1), l_y),
        set(fld(this, f_tempLine), fld(this, f_line)),
        set(fld(this, f_line), fld(this, f_newLine)),
        set(fld(this, f_newLine), fld(this, f_tempLine))]).

    
jmethod('JcLineAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        local(l_currentLine, fld(this, f_line)),
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP3, [l_graphics, send(this, jm_getBasicColorP, []), send(this, jm_getColor, [])])),
        do(send(l_graphics, jm_drawLine, [idx(idx(l_currentLine, 0), 0), idx(idx(l_currentLine, 0), 1), idx(idx(l_currentLine, 1), 0), idx(idx(l_currentLine, 1), 1)]))]).

    
jmethod('JcLineAnimation', i, jm_nextFrame, [],
    [nop]).

    
jmethod('JcLineAnimation', i, jm_getBasicColorP, [],
    [nop,
        ret(sup(this, 'JcAnimation', jm_getBasicColorP, []))]).

    
jmethod('JcLineAnimation', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        if(any([and(ne(l_basicColor, null), not(inst(l_basicColor, 'JcBasicColor')))]), [ret(sup(this, 'JcAnimation', jm_setBasicColorP, [l_basicColor]))], []),
        do(sup(this, 'JcAnimation', jm_setBasicColorP, [l_basicColor]))]).

