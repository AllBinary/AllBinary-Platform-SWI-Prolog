% Generated Code Do Not Modify

jclass('JcScrollSelectionFormTempHorizontalPaintable', 'JcItemIndexPaintable', [], [f_scrollSelectionForm = null], [], 'org.allbinary.graphics.form', class).

jmethod('JcScrollSelectionFormTempHorizontalPaintable', s, jclinit, [],
    [nop,
        do(scall('JcItemIndexPaintable', jclinit, []))]).

    
jmethod('JcScrollSelectionFormTempHorizontalPaintable', s, jnew, [l_scrollSelectionForm],
    [ret(alloc('JcScrollSelectionFormTempHorizontalPaintable', jinit_JcScrollSelectionFormTempHorizontalPaintable, [l_scrollSelectionForm], false))]).

jmethod('JcScrollSelectionFormTempHorizontalPaintable', i, jinit_JcScrollSelectionFormTempHorizontalPaintable, [l_scrollSelectionForm],
    [nop,
        do(nv(this, 'JcItemIndexPaintable', jinit_JcItemIndexPaintable, [])),
        set(fld(this, f_scrollSelectionForm), l_scrollSelectionForm)]).

    
jmethod('JcScrollSelectionFormTempHorizontalPaintable', i, jm_paint, [l_graphics, l_index, l_item, l_dx, l_dy],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics'))), and(ne(l_item, null), not(inst(l_item, 'JcABCustomItem')))]), [ret(sup(this, 'JcItemIndexPaintable', jm_paint, [l_graphics, l_index, l_item, l_dx, l_dy]))], []),
        ret(send(fld(this, f_scrollSelectionForm), jm_paintItemTempHorizontal, [l_graphics, l_index, l_item, l_dx, l_dy]))]).

