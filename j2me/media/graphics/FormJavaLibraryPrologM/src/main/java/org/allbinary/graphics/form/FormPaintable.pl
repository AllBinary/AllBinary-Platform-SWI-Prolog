% Generated Code Do Not Modify

jclass('JcFormPaintable', 'JcPaintable', [], [f_form = null], [], 'org.allbinary.graphics.form', class).

jmethod('JcFormPaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcFormPaintable', s, jnew, [l_form],
    [ret(alloc('JcFormPaintable', jinit_JcFormPaintable, [l_form], false))]).

jmethod('JcFormPaintable', i, jinit_JcFormPaintable, [l_form],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_form), l_form)]).

    
jmethod('JcFormPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_form), jm_paint, [l_graphics]))]).

    
jmethod('JcFormPaintable', i, jm_getForm, [],
    [nop,
        ret(fld(this, f_form))]).

