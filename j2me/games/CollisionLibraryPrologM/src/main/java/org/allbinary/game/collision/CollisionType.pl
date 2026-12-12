% Generated Code Do Not Modify

jclass('JcCollisionType', 'JObject', [], [f_name = null], [], 'org.allbinary.game.collision', class).

jmethod('JcCollisionType', s, jclinit, [],
    [nop]).

    
jmethod('JcCollisionType', s, jnew, [l_name],
    [ret(alloc('JcCollisionType', jinit_JcCollisionType, [l_name], false))]).

jmethod('JcCollisionType', i, jinit_JcCollisionType, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name)]).

    
jmethod('JcCollisionType', i, jm_toString, [],
    [nop,
        ret(fld(this, f_name))]).

