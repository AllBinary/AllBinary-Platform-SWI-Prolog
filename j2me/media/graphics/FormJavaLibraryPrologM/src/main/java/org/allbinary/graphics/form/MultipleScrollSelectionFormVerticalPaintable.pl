% Generated Code Do Not Modify

jclass('JcMultipleScrollSelectionFormVerticalPaintable', 'JcItemIndexPaintable', [], [f_multipleScrollSelectionForm = null], [], 'org.allbinary.graphics.form', class).

jmethod('JcMultipleScrollSelectionFormVerticalPaintable', s, jclinit, [],
    [nop,
        do(scall('JcItemIndexPaintable', jclinit, []))]).

    
jmethod('JcMultipleScrollSelectionFormVerticalPaintable', s, jnew, [l_multipleScrollSelectionForm],
    [ret(alloc('JcMultipleScrollSelectionFormVerticalPaintable', jinit_JcMultipleScrollSelectionFormVerticalPaintable, [l_multipleScrollSelectionForm], false))]).

jmethod('JcMultipleScrollSelectionFormVerticalPaintable', i, jinit_JcMultipleScrollSelectionFormVerticalPaintable, [l_multipleScrollSelectionForm],
    [nop,
        do(nv(this, 'JcItemIndexPaintable', jinit_JcItemIndexPaintable, [])),
        set(fld(this, f_multipleScrollSelectionForm), l_multipleScrollSelectionForm)]).

    
jmethod('JcMultipleScrollSelectionFormVerticalPaintable', i, jm_paint, [l_graphics, l_index, l_item, l_dx, l_dy],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics'))), and(ne(l_item, null), not(inst(l_item, 'JcABCustomItem')))]), [ret(sup(this, 'JcItemIndexPaintable', jm_paint, [l_graphics, l_index, l_item, l_dx, l_dy]))], []),
        ret(send(fld(this, f_multipleScrollSelectionForm), jm_paintVertical, [l_graphics, l_index, l_item, l_dx, l_dy]))]).

