% Generated Code Do Not Modify

jclass('JcScrollSelectionFormVerticalPaintable', 'JcItemIndexPaintable', [], [f_scrollSelectionForm = null], [], 'org.allbinary.graphics.form', class).

jmethod('JcScrollSelectionFormVerticalPaintable', s, jclinit, [],
    [nop,
        do(scall('JcItemIndexPaintable', jclinit, []))]).

    
jmethod('JcScrollSelectionFormVerticalPaintable', s, jnew, [l_scrollSelectionForm],
    [ret(alloc('JcScrollSelectionFormVerticalPaintable', jinit_JcScrollSelectionFormVerticalPaintable, [l_scrollSelectionForm], false))]).

jmethod('JcScrollSelectionFormVerticalPaintable', i, jinit_JcScrollSelectionFormVerticalPaintable, [l_scrollSelectionForm],
    [nop,
        do(nv(this, 'JcItemIndexPaintable', jinit_JcItemIndexPaintable, [])),
        set(fld(this, f_scrollSelectionForm), l_scrollSelectionForm)]).

    
jmethod('JcScrollSelectionFormVerticalPaintable', i, jm_paint, [l_graphics, l_index, l_item, l_dx, l_dy],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics'))), and(ne(l_item, null), not(inst(l_item, 'JcABCustomItem')))]), [ret(sup(this, 'JcItemIndexPaintable', jm_paint, [l_graphics, l_index, l_item, l_dx, l_dy]))], []),
        ret(send(fld(this, f_scrollSelectionForm), jm_paintItemVertical, [l_graphics, l_index, l_item, l_dx, l_dy]))]).

