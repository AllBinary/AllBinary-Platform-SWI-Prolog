% Generated Code Do Not Modify

jclass('JcTempHorizontalItemIndexDx', 'JcItemIndexDx', [], [f_scrollCurrentSelectionForm = null], [], 'org.allbinary.graphics.form', class).

jmethod('JcTempHorizontalItemIndexDx', s, jclinit, [],
    [nop,
        do(scall('JcItemIndexDx', jclinit, []))]).

    
jmethod('JcTempHorizontalItemIndexDx', s, jnew, [l_scrollCurrentSelectionForm],
    [ret(alloc('JcTempHorizontalItemIndexDx', jinit_JcTempHorizontalItemIndexDx, [l_scrollCurrentSelectionForm], false))]).

jmethod('JcTempHorizontalItemIndexDx', i, jinit_JcTempHorizontalItemIndexDx, [l_scrollCurrentSelectionForm],
    [nop,
        do(nv(this, 'JcItemIndexDx', jinit_JcItemIndexDx, [])),
        set(fld(this, f_scrollCurrentSelectionForm), l_scrollCurrentSelectionForm)]).

    
jmethod('JcTempHorizontalItemIndexDx', i, jm_getDx, [l_index, l_item, l_dx, l_dy],
    [nop,
        if(any([and(ne(l_item, null), not(inst(l_item, 'JcABCustomItem')))]), [ret(sup(this, 'JcItemIndexDx', jm_getDx, [l_index, l_item, l_dx, l_dy]))], []),
        ret(send(fld(this, f_scrollCurrentSelectionForm), jm_getXTempHorizontalForm, [l_index, l_item, l_dx, l_dy]))]).

