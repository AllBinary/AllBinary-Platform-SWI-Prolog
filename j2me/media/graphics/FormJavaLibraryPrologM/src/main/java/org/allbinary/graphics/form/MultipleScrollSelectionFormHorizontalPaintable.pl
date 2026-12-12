% Generated Code Do Not Modify

jclass('JcMultipleScrollSelectionFormHorizontalPaintable', 'JcItemIndexPaintable', [], [f_multipleScrollSelectionForm = null], [], 'org.allbinary.graphics.form', class).

jmethod('JcMultipleScrollSelectionFormHorizontalPaintable', s, jclinit, [],
    [nop,
        do(scall('JcItemIndexPaintable', jclinit, []))]).

    
jmethod('JcMultipleScrollSelectionFormHorizontalPaintable', s, jnew, [l_multipleScrollSelectionForm],
    [ret(alloc('JcMultipleScrollSelectionFormHorizontalPaintable', jinit_JcMultipleScrollSelectionFormHorizontalPaintable, [l_multipleScrollSelectionForm], false))]).

jmethod('JcMultipleScrollSelectionFormHorizontalPaintable', i, jinit_JcMultipleScrollSelectionFormHorizontalPaintable, [l_multipleScrollSelectionForm],
    [nop,
        do(nv(this, 'JcItemIndexPaintable', jinit_JcItemIndexPaintable, [])),
        set(fld(this, f_multipleScrollSelectionForm), l_multipleScrollSelectionForm)]).

    
jmethod('JcMultipleScrollSelectionFormHorizontalPaintable', i, jm_paint, [l_graphics, l_index, l_item, l_dx, l_dy],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics'))), and(ne(l_item, null), not(inst(l_item, 'JcABCustomItem')))]), [ret(sup(this, 'JcItemIndexPaintable', jm_paint, [l_graphics, l_index, l_item, l_dx, l_dy]))], []),
        ret(send(fld(this, f_multipleScrollSelectionForm), jm_paintHorizontal, [l_graphics, l_index, l_item, l_dx, l_dy]))]).

