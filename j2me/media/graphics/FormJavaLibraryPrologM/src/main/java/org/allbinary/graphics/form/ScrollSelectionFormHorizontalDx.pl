% Generated Code Do Not Modify

jclass('JcScrollSelectionFormHorizontalDx', 'JcItemIndexDx', [], [f_scrollSelectionForm = null], [], 'org.allbinary.graphics.form', class).

jmethod('JcScrollSelectionFormHorizontalDx', s, jclinit, [],
    [nop,
        do(scall('JcItemIndexDx', jclinit, []))]).

    
jmethod('JcScrollSelectionFormHorizontalDx', s, jnew, [l_scrollSelectionForm],
    [ret(alloc('JcScrollSelectionFormHorizontalDx', jinit_JcScrollSelectionFormHorizontalDx, [l_scrollSelectionForm], false))]).

jmethod('JcScrollSelectionFormHorizontalDx', i, jinit_JcScrollSelectionFormHorizontalDx, [l_scrollSelectionForm],
    [nop,
        do(nv(this, 'JcItemIndexDx', jinit_JcItemIndexDx, [])),
        set(fld(this, f_scrollSelectionForm), l_scrollSelectionForm)]).

    
jmethod('JcScrollSelectionFormHorizontalDx', i, jm_getDx, [l_index, l_item, l_dx, l_dy],
    [nop,
        if(any([and(ne(l_item, null), not(inst(l_item, 'JcABCustomItem')))]), [ret(sup(this, 'JcItemIndexDx', jm_getDx, [l_index, l_item, l_dx, l_dy]))], []),
        ret(send(fld(this, f_scrollSelectionForm), jm_getSelectedIndexForPointHorizontalDx, [l_index, l_item, l_dx, l_dy]))]).

