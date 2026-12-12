% Generated Code Do Not Modify

jclass('JcLockableFormPaintableFactory', 'JcItemPaintableFactory', [], [f_lockedIndex = 0], [], 'org.allbinary.graphics.form', class).

jmethod('JcLockableFormPaintableFactory', s, jclinit, [],
    [nop,
        do(scall('JcItemPaintableFactory', jclinit, []))]).

    
jmethod('JcLockableFormPaintableFactory', s, jnew, [l_lockedIndex],
    [ret(alloc('JcLockableFormPaintableFactory', jinit_JcLockableFormPaintableFactory, [l_lockedIndex], false))]).

jmethod('JcLockableFormPaintableFactory', i, jinit_JcLockableFormPaintableFactory, [l_lockedIndex],
    [nop,
        do(nv(this, 'JcItemPaintableFactory', jinit_JcItemPaintableFactory, [])),
        set(fld(this, f_lockedIndex), l_lockedIndex)]).

    
jmethod('JcLockableFormPaintableFactory', i, jm_getInstanceItemPaintable, [l_paintableForm],
    [nop,
        if(any([and(ne(l_paintableForm, null), not(inst(l_paintableForm, 'JcPaintableForm')))]), [ret(sup(this, 'JcItemPaintableFactory', jm_getInstanceItemPaintable, [l_paintableForm]))], []),
        ret(new('JcLockablePaintable', [fld(this, f_lockedIndex)]))]).

