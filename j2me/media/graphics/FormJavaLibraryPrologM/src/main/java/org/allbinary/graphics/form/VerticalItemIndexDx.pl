% Generated Code Do Not Modify

jclass('JcVerticalItemIndexDx', 'JcItemIndexDx', [], [f_scrollCurrentSelectionForm = null], [], 'org.allbinary.graphics.form', class).

jmethod('JcVerticalItemIndexDx', s, jclinit, [],
    [nop,
        do(scall('JcItemIndexDx', jclinit, []))]).

    
jmethod('JcVerticalItemIndexDx', s, jnew, [l_scrollCurrentSelectionForm],
    [ret(alloc('JcVerticalItemIndexDx', jinit_JcVerticalItemIndexDx, [l_scrollCurrentSelectionForm], false))]).

jmethod('JcVerticalItemIndexDx', i, jinit_JcVerticalItemIndexDx, [l_scrollCurrentSelectionForm],
    [nop,
        do(nv(this, 'JcItemIndexDx', jinit_JcItemIndexDx, [])),
        set(fld(this, f_scrollCurrentSelectionForm), l_scrollCurrentSelectionForm)]).

    
jmethod('JcVerticalItemIndexDx', i, jm_getDx, [l_index, l_item, l_dx, l_dy],
    [nop,
        if(any([and(ne(l_item, null), not(inst(l_item, 'JcABCustomItem')))]), [ret(sup(this, 'JcItemIndexDx', jm_getDx, [l_index, l_item, l_dx, l_dy]))], []),
        ret(send(fld(this, f_scrollCurrentSelectionForm), jm_getXVerticalForm, [l_index, l_item, l_dx, l_dy]))]).

