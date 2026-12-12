% Generated Code Do Not Modify

jclass('JcTouchButtonsPaintable', 'JcPaintable', [], [f_foregroundBasicColor = null, f_foregroundColor = 0, f_basicSetColorUtil = null, f_touchButtonFactory = null], [], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonsPaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcTouchButtonsPaintable', s, jnew, [l_basicColor],
    [ret(alloc('JcTouchButtonsPaintable', jinit_JcTouchButtonsPaintable, [l_basicColor], false))]).

jmethod('JcTouchButtonsPaintable', i, jinit_JcTouchButtonsPaintable, [l_basicColor],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_basicSetColorUtil), scall('JcBasicColorSetUtil', jm_getInstance, [])),
        set(fld(this, f_touchButtonFactory), scall('JcTouchButtonFactory', jm_getInstance, [])),
        set(fld(this, f_foregroundBasicColor), l_basicColor),
        set(fld(this, f_foregroundColor), send(l_basicColor, jm_intValue, []))]).

    
jmethod('JcTouchButtonsPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        local(l_list, send(fld(this, f_touchButtonFactory), jm_getList, [])),
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP3, [l_graphics, fld(this, f_foregroundBasicColor), fld(this, f_foregroundColor)])),
        local(l_touchButton, null),
        for([local(l_index, send(l_list, jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_touchButton, idx(fld(l_list, f_objectArray), l_index)),
            do(send(l_touchButton, jm_paint, [l_graphics]))]),
        for([local(l_index, send(l_list, jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_touchButton, idx(fld(l_list, f_objectArray), l_index)),
            do(send(l_touchButton, jm_paintHint, [l_graphics]))])]).

