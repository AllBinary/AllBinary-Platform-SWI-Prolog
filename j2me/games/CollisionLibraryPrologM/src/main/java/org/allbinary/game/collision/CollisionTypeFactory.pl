% Generated Code Do Not Modify

jclass('JcCollisionTypeFactory', 'JObject', [], [f_NONE = null, f_DAMAGE = null, f_PICKUP = null, f_COLLISION = null], ['SINGLETON' = null], 'org.allbinary.game.collision', class).

jmethod('JcCollisionTypeFactory', s, jclinit, [],
    [nop,
        set(sf('JcCollisionTypeFactory', 'SINGLETON'), new('JcCollisionTypeFactory', []))]).

jmethod('JcCollisionTypeFactory', s, jnew, [],
    [ret(alloc('JcCollisionTypeFactory', jinit_JcCollisionTypeFactory, [], false))]).

jmethod('JcCollisionTypeFactory', i, jinit_JcCollisionTypeFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NONE), new('JcCollisionType', ["None"])),
        set(fld(this, f_DAMAGE), new('JcCollisionType', ["Damage"])),
        set(fld(this, f_PICKUP), new('JcCollisionType', ["Pickup"])),
        set(fld(this, f_COLLISION), new('JcCollisionType', ["Collision"]))]).

    
jmethod('JcCollisionTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCollisionTypeFactory', 'SINGLETON'))]).

