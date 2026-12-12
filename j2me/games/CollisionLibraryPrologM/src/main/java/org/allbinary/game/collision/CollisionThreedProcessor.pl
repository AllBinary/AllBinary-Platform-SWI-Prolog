% Generated Code Do Not Modify

jclass('JcCollisionThreedProcessor', 'JcCollisionProcessor', [], [], [], 'org.allbinary.game.collision', class).

jmethod('JcCollisionThreedProcessor', s, jclinit, [],
    [nop,
        do(scall('JcCollisionProcessor', jclinit, []))]).

jmethod('JcCollisionThreedProcessor', s, jnew, [],
    [ret(alloc('JcCollisionThreedProcessor', jinit_JcCollisionThreedProcessor, [], false))]).

jmethod('JcCollisionThreedProcessor', i, jinit_JcCollisionThreedProcessor, [],
    [do(nv(this, 'JcCollisionProcessor', jinit_JcCollisionProcessor, []))]).

    
jmethod('JcCollisionThreedProcessor', i, jm_isCollision, [l_myLayer, l_myLayer2],
    [nop,
        if(any([and(ne(l_myLayer, null), not(inst(l_myLayer, 'JcAllBinaryLayer'))), and(ne(l_myLayer2, null), not(inst(l_myLayer2, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcCollisionProcessor', jm_isCollision, [l_myLayer, l_myLayer2]))], []),
        if(or(or(or(or(or(cmp(ge, send(l_myLayer2, jm_getXP, []), send(l_myLayer, jm_getX2, [])), cmp(ge, send(l_myLayer2, jm_getYP, []), send(l_myLayer, jm_getY2, []))), cmp(le, send(l_myLayer2, jm_getX2, []), send(l_myLayer, jm_getXP, []))), cmp(le, send(l_myLayer2, jm_getY2, []), send(l_myLayer, jm_getYP, []))), cmp(lt, send(l_myLayer2, jm_getZP, []), send(l_myLayer, jm_getZ2, []))), cmp(gt, send(l_myLayer2, jm_getZ2, []), send(l_myLayer, jm_getZP, []))), [
            ret(false)], [
            ret(true)])]).

