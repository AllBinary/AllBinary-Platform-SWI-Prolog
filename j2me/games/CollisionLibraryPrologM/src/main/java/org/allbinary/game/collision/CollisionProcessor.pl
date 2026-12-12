% Generated Code Do Not Modify

jclass('JcCollisionProcessor', 'JObject', [], [], [], 'org.allbinary.game.collision', class).

jmethod('JcCollisionProcessor', s, jclinit, [],
    [nop]).

jmethod('JcCollisionProcessor', s, jnew, [],
    [ret(alloc('JcCollisionProcessor', jinit_JcCollisionProcessor, [], false))]).

jmethod('JcCollisionProcessor', i, jinit_JcCollisionProcessor, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCollisionProcessor', i, jm_isCollision, [l_myLayer, l_myLayer2],
    [nop,
        ret(false)]).

