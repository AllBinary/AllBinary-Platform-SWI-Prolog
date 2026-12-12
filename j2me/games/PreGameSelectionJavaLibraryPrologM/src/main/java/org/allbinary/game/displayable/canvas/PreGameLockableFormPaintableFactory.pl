% Generated Code Do Not Modify

jclass('JcPreGameLockableFormPaintableFactory', 'JcItemPaintableFactory', [], [f_lockedIndex = 0], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcPreGameLockableFormPaintableFactory', s, jclinit, [],
    [nop,
        do(scall('JcItemPaintableFactory', jclinit, []))]).

    
jmethod('JcPreGameLockableFormPaintableFactory', s, jnew, [l_lockedIndex],
    [ret(alloc('JcPreGameLockableFormPaintableFactory', jinit_JcPreGameLockableFormPaintableFactory, [l_lockedIndex], false))]).

jmethod('JcPreGameLockableFormPaintableFactory', i, jinit_JcPreGameLockableFormPaintableFactory, [l_lockedIndex],
    [nop,
        do(nv(this, 'JcItemPaintableFactory', jinit_JcItemPaintableFactory, [])),
        set(fld(this, f_lockedIndex), l_lockedIndex)]).

    
jmethod('JcPreGameLockableFormPaintableFactory', i, jm_getInstanceItemPaintable, [l_paintableForm],
    [nop,
        if(any([and(ne(l_paintableForm, null), not(inst(l_paintableForm, 'JcPaintableForm')))]), [ret(sup(this, 'JcItemPaintableFactory', jm_getInstanceItemPaintable, [l_paintableForm]))], []),
        ret(new('JcPreGameLockablePaintable', [l_paintableForm, fld(this, f_lockedIndex)]))]).

