% Generated Code Do Not Modify

jclass('JcScrollSelectionFormTempHorizontalDx', 'JcItemIndexDx', [], [f_scrollSelectionForm = null], [], 'org.allbinary.graphics.form', class).

jmethod('JcScrollSelectionFormTempHorizontalDx', s, jclinit, [],
    [nop,
        do(scall('JcItemIndexDx', jclinit, []))]).

    
jmethod('JcScrollSelectionFormTempHorizontalDx', s, jnew, [l_scrollSelectionForm],
    [ret(alloc('JcScrollSelectionFormTempHorizontalDx', jinit_JcScrollSelectionFormTempHorizontalDx, [l_scrollSelectionForm], false))]).

jmethod('JcScrollSelectionFormTempHorizontalDx', i, jinit_JcScrollSelectionFormTempHorizontalDx, [l_scrollSelectionForm],
    [nop,
        do(nv(this, 'JcItemIndexDx', jinit_JcItemIndexDx, [])),
        set(fld(this, f_scrollSelectionForm), l_scrollSelectionForm)]).

    
jmethod('JcScrollSelectionFormTempHorizontalDx', i, jm_getDx, [l_index, l_item, l_dx, l_dy],
    [nop,
        if(any([and(ne(l_item, null), not(inst(l_item, 'JcABCustomItem')))]), [ret(sup(this, 'JcItemIndexDx', jm_getDx, [l_index, l_item, l_dx, l_dy]))], []),
        ret(send(fld(this, f_scrollSelectionForm), jm_getSelectedIndexForPointTempHorizontalDx, [l_index, l_item, l_dx, l_dy]))]).

