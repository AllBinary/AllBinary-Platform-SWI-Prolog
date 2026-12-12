% Generated Code Do Not Modify

jclass('JcNoMenuInputProcessor', 'JcBasicMenuInputProcessor', [], [], ['SINGLETON' = null], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcNoMenuInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcBasicMenuInputProcessor', jclinit, [])),
        set(sf('JcNoMenuInputProcessor', 'SINGLETON'), new('JcNoMenuInputProcessor', []))]).

    
jmethod('JcNoMenuInputProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNoMenuInputProcessor', 'SINGLETON'))]).

    
jmethod('JcNoMenuInputProcessor', s, jnew, [],
    [ret(alloc('JcNoMenuInputProcessor', jinit_JcNoMenuInputProcessor, [], false))]).

jmethod('JcNoMenuInputProcessor', i, jinit_JcNoMenuInputProcessor, [],
    [nop,
        do(nv(this, 'JcBasicMenuInputProcessor', jinit_JcBasicMenuInputProcessor, [send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, []), neg(i, 1), sf('JcNullCanvas', 'NULL_CANVAS')]))]).

    
jmethod('JcNoMenuInputProcessor', i, jm_onDownGameKeyEvent, [l_gameKeyEvent],
    [nop]).

    
jmethod('JcNoMenuInputProcessor', i, jm_onUpGameKeyEvent, [l_gameKeyEvent],
    [nop]).

    
jmethod('JcNoMenuInputProcessor', i, jm_onMotionGestureEvent, [l_motionGestureEvent],
    [nop,
        if(any([and(ne(l_motionGestureEvent, null), not(inst(l_motionGestureEvent, 'JcMotionGestureEvent')))]), [ret(sup(this, 'JcBasicMenuInputProcessor', jm_onMotionGestureEvent, [l_motionGestureEvent]))], [])]).

