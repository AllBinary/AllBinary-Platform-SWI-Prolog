% Generated Code Do Not Modify

jclass('JcLockablePaintable', 'JcItemPaintable', [], [f_animation = null, f_lockedIndex = 0], [], 'org.allbinary.graphics.form', class).

jmethod('JcLockablePaintable', s, jclinit, [],
    [nop,
        do(scall('JcItemPaintable', jclinit, []))]).

    
jmethod('JcLockablePaintable', s, jnew, [l_lockedIndex],
    [ret(alloc('JcLockablePaintable', jinit_JcLockablePaintable, [l_lockedIndex], false))]).

jmethod('JcLockablePaintable', i, jinit_JcLockablePaintable, [l_lockedIndex],
    [nop,
        do(nv(this, 'JcItemPaintable', jinit_JcItemPaintable, [])),
        set(fld(this, f_animation), send(send(scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, []), jm_get, [fld(scall('JcLockedResources', jm_getInstance, []), f_LOCKED_DEMO_GAME_FEATURE_RESOURCE)]), jm_getInstance, [0])),
        set(fld(this, f_lockedIndex), l_lockedIndex)]).

    
jmethod('JcLockablePaintable', i, jm_paint, [l_graphics, l_currentIndex, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcItemPaintable', jm_paint, [l_graphics, l_currentIndex, l_x, l_y]))], []),
        if(and(send(scall('JcLockedUtil', jm_getInstance, []), jm_isLocked, []), cmp(ge, l_currentIndex, send(this, jm_getLockedIndex, []))), [
            do(send(send(this, jm_getAnimation, []), jm_paintXY, [l_graphics, l_x, l_y]))], [])]).

    
jmethod('JcLockablePaintable', i, jm_getLockedIndex, [],
    [nop,
        ret(fld(this, f_lockedIndex))]).

    
jmethod('JcLockablePaintable', i, jm_getAnimation, [],
    [nop,
        ret(fld(this, f_animation))]).

