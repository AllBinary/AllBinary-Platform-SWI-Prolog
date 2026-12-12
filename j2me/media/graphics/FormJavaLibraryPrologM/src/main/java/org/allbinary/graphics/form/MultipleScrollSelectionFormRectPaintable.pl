% Generated Code Do Not Modify

jclass('JcMultipleScrollSelectionFormRectPaintable', 'JcPaintable', [], [f_multipleScrollSelectionForm = null], [], 'org.allbinary.graphics.form', class).

jmethod('JcMultipleScrollSelectionFormRectPaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcMultipleScrollSelectionFormRectPaintable', s, jnew, [l_multipleScrollSelectionForm],
    [ret(alloc('JcMultipleScrollSelectionFormRectPaintable', jinit_JcMultipleScrollSelectionFormRectPaintable, [l_multipleScrollSelectionForm], false))]).

jmethod('JcMultipleScrollSelectionFormRectPaintable', i, jinit_JcMultipleScrollSelectionFormRectPaintable, [l_multipleScrollSelectionForm],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_multipleScrollSelectionForm), l_multipleScrollSelectionForm)]).

    
jmethod('JcMultipleScrollSelectionFormRectPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_multipleScrollSelectionForm), jm_fillRect, [l_graphics]))]).

