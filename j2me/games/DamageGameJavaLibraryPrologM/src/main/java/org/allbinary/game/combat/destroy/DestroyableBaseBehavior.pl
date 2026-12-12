% Generated Code Do Not Modify

jclass('JcDestroyableBaseBehavior', 'JObject', ['JcDestroyableInterface'], [], ['instance' = null], 'org.allbinary.game.combat.destroy', class).

jmethod('JcDestroyableBaseBehavior', s, jclinit, [],
    [nop,
        set(sf('JcDestroyableBaseBehavior', 'instance'), new('JcDestroyableBaseBehavior', []))]).

jmethod('JcDestroyableBaseBehavior', s, jnew, [],
    [ret(alloc('JcDestroyableBaseBehavior', jinit_JcDestroyableBaseBehavior, [], false))]).

jmethod('JcDestroyableBaseBehavior', i, jinit_JcDestroyableBaseBehavior, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDestroyableBaseBehavior', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDestroyableBaseBehavior', 'instance'))]).

    
jmethod('JcDestroyableBaseBehavior', i, jm_getName, [],
    [nop,
        ret(send(send(this, jm_getClass, []), jm_getName, []))]).

    
jmethod('JcDestroyableBaseBehavior', i, jm_isDestroyed, [],
    [nop,
        throw(new('JcException', [fld(scall('JcCommonStrings', jm_getInstance, []), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcDestroyableBaseBehavior', i, jm_setDestroyed, [l_destroyed],
    [nop]).

