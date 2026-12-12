% Generated Code Do Not Modify

jclass('JcDestroyableSimpleBehavior', 'JcDestroyableBaseBehavior', [], [f_ownerLayer = null, f_destroyed = false], [], 'org.allbinary.game.combat.destroy', class).

jmethod('JcDestroyableSimpleBehavior', s, jclinit, [],
    [nop,
        do(scall('JcDestroyableBaseBehavior', jclinit, []))]).

    
jmethod('JcDestroyableSimpleBehavior', s, jnew, [l_ownerLayer],
    [ret(alloc('JcDestroyableSimpleBehavior', jinit_JcDestroyableSimpleBehavior, [l_ownerLayer], false))]).

jmethod('JcDestroyableSimpleBehavior', i, jinit_JcDestroyableSimpleBehavior, [l_ownerLayer],
    [nop,
        do(nv(this, 'JcDestroyableBaseBehavior', jinit_JcDestroyableBaseBehavior, [])),
        set(fld(this, f_destroyed), false),
        set(fld(this, f_ownerLayer), l_ownerLayer)]).

    
jmethod('JcDestroyableSimpleBehavior', i, jm_isDestroyed, [],
    [nop,
        ret(fld(this, f_destroyed))]).

    
jmethod('JcDestroyableSimpleBehavior', i, jm_setDestroyed, [l_destroyed],
    [nop,
        set(fld(this, f_destroyed), l_destroyed),
        if(send(this, jm_isDestroyed, []), [
            do(send(scall('JcDestroyedLayerProcessor', jm_getInstance, []), jm_add, [fld(this, f_ownerLayer)]))], [])]).

