% Generated Code Do Not Modify

jclass('JcDestroyEventFactory', 'JObject', ['JcAllBinaryEventObjectFactoryInterface'], [f_combatGameCanvas = null], [], 'org.allbinary.game.combat.destroy.event', class).

jmethod('JcDestroyEventFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcDestroyEventFactory', s, jnew, [l_combatGameCanvas],
    [ret(alloc('JcDestroyEventFactory', jinit_JcDestroyEventFactory, [l_combatGameCanvas], false))]).

jmethod('JcDestroyEventFactory', i, jinit_JcDestroyEventFactory, [l_combatGameCanvas],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_combatGameCanvas), l_combatGameCanvas)]).

    
jmethod('JcDestroyEventFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcDestroyedEvent', [fld(this, f_combatGameCanvas)]))]).

