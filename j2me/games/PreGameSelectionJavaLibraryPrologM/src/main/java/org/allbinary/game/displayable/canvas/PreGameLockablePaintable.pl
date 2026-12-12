% Generated Code Do Not Modify

jclass('JcPreGameLockablePaintable', 'JcLockablePaintable', [], [f_halfWidth = 0, f_paintableForm = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcPreGameLockablePaintable', s, jclinit, [],
    [nop,
        do(scall('JcLockablePaintable', jclinit, []))]).

    
jmethod('JcPreGameLockablePaintable', s, jnew, [l_paintableForm, l_lockedIndex],
    [ret(alloc('JcPreGameLockablePaintable', jinit_JcPreGameLockablePaintable, [l_paintableForm, l_lockedIndex], false))]).

jmethod('JcPreGameLockablePaintable', i, jinit_JcPreGameLockablePaintable, [l_paintableForm, l_lockedIndex],
    [nop,
        do(nv(this, 'JcLockablePaintable', jinit_JcLockablePaintable, [l_lockedIndex])),
        set(fld(this, f_paintableForm), l_paintableForm),
        set(fld(this, f_halfWidth), bin(i, div, send(send(scall('JcGameFeatureImageCacheFactory', jm_getInstance, []), jm_getWithKey, [fld(scall('JcLockedResources', jm_getInstance, []), f_LOCKED_DEMO_GAME_FEATURE_RESOURCE)]), jm_getWidth, []), 2))]).

    
jmethod('JcPreGameLockablePaintable', i, jm_paint, [l_graphics, l_currentIndex, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcLockablePaintable', jm_paint, [l_graphics, l_currentIndex, l_x, l_y]))], []),
        if(and(send(scall('JcLockedUtil', jm_getInstance, []), jm_isLocked, []), cmp(ge, send(send(this, jm_getPaintableForm, []), jm_getSelectedIndex, []), send(this, jm_getLockedIndex, []))), [
            do(send(send(this, jm_getAnimation, []), jm_paintXY, [l_graphics, bin(i, sub, send(send(this, jm_getPaintableForm, []), jm_getDx, []), fld(this, f_halfWidth)), bin(i, add, send(send(this, jm_getPaintableForm, []), jm_getDy, []), 34)]))], [])]).

    
jmethod('JcPreGameLockablePaintable', i, jm_getPaintableForm, [],
    [nop,
        ret(fld(this, f_paintableForm))]).

