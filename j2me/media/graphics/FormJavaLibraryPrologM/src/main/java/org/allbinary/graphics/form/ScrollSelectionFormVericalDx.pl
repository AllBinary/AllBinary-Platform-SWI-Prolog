% Generated Code Do Not Modify

jclass('JcScrollSelectionFormVericalDx', 'JcItemIndexDx', [], [f_scrollSelectionForm = null], [], 'org.allbinary.graphics.form', class).

jmethod('JcScrollSelectionFormVericalDx', s, jclinit, [],
    [nop,
        do(scall('JcItemIndexDx', jclinit, []))]).

    
jmethod('JcScrollSelectionFormVericalDx', s, jnew, [l_scrollSelectionForm],
    [ret(alloc('JcScrollSelectionFormVericalDx', jinit_JcScrollSelectionFormVericalDx, [l_scrollSelectionForm], false))]).

jmethod('JcScrollSelectionFormVericalDx', i, jinit_JcScrollSelectionFormVericalDx, [l_scrollSelectionForm],
    [nop,
        do(nv(this, 'JcItemIndexDx', jinit_JcItemIndexDx, [])),
        set(fld(this, f_scrollSelectionForm), l_scrollSelectionForm)]).

    
jmethod('JcScrollSelectionFormVericalDx', i, jm_getDx, [l_index, l_item, l_dx, l_dy],
    [nop,
        if(any([and(ne(l_item, null), not(inst(l_item, 'JcABCustomItem')))]), [ret(sup(this, 'JcItemIndexDx', jm_getDx, [l_index, l_item, l_dx, l_dy]))], []),
        ret(send(fld(this, f_scrollSelectionForm), jm_getSelectedIndexForPointVerticalDx, [l_index, l_item, l_dx, l_dy]))]).

