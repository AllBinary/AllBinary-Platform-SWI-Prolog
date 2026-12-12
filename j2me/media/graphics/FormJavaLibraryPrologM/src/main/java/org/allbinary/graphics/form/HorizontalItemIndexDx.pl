% Generated Code Do Not Modify

jclass('JcHorizontalItemIndexDx', 'JcItemIndexDx', [], [f_scrollCurrentSelectionForm = null], [], 'org.allbinary.graphics.form', class).

jmethod('JcHorizontalItemIndexDx', s, jclinit, [],
    [nop,
        do(scall('JcItemIndexDx', jclinit, []))]).

    
jmethod('JcHorizontalItemIndexDx', s, jnew, [l_scrollCurrentSelectionForm],
    [ret(alloc('JcHorizontalItemIndexDx', jinit_JcHorizontalItemIndexDx, [l_scrollCurrentSelectionForm], false))]).

jmethod('JcHorizontalItemIndexDx', i, jinit_JcHorizontalItemIndexDx, [l_scrollCurrentSelectionForm],
    [nop,
        do(nv(this, 'JcItemIndexDx', jinit_JcItemIndexDx, [])),
        set(fld(this, f_scrollCurrentSelectionForm), l_scrollCurrentSelectionForm)]).

    
jmethod('JcHorizontalItemIndexDx', i, jm_getDx, [l_index, l_item, l_dx, l_dy],
    [nop,
        if(any([and(ne(l_item, null), not(inst(l_item, 'JcABCustomItem')))]), [ret(sup(this, 'JcItemIndexDx', jm_getDx, [l_index, l_item, l_dx, l_dy]))], []),
        ret(send(fld(this, f_scrollCurrentSelectionForm), jm_getXHorizontalForm, [l_index, l_item, l_dx, l_dy]))]).

