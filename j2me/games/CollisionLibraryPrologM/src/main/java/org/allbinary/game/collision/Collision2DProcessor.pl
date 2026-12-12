% Generated Code Do Not Modify

jclass('JcCollision2DProcessor', 'JcCollisionProcessor', [], [], [], 'org.allbinary.game.collision', class).

jmethod('JcCollision2DProcessor', s, jclinit, [],
    [nop,
        do(scall('JcCollisionProcessor', jclinit, []))]).

jmethod('JcCollision2DProcessor', s, jnew, [],
    [ret(alloc('JcCollision2DProcessor', jinit_JcCollision2DProcessor, [], false))]).

jmethod('JcCollision2DProcessor', i, jinit_JcCollision2DProcessor, [],
    [do(nv(this, 'JcCollisionProcessor', jinit_JcCollisionProcessor, []))]).

    
jmethod('JcCollision2DProcessor', i, jm_isCollision, [l_myLayer, l_myLayer2],
    [nop,
        if(any([and(ne(l_myLayer, null), not(inst(l_myLayer, 'JcAllBinaryLayer'))), and(ne(l_myLayer2, null), not(inst(l_myLayer2, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcCollisionProcessor', jm_isCollision, [l_myLayer, l_myLayer2]))], []),
        if(or(or(or(cmp(ge, send(l_myLayer2, jm_getXP, []), send(l_myLayer, jm_getX2, [])), cmp(ge, send(l_myLayer2, jm_getYP, []), send(l_myLayer, jm_getY2, []))), cmp(le, send(l_myLayer2, jm_getX2, []), send(l_myLayer, jm_getXP, []))), cmp(le, send(l_myLayer2, jm_getY2, []), send(l_myLayer, jm_getYP, []))), [
            ret(false)], [
            ret(true)])]).

