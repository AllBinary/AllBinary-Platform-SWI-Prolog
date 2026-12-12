% Generated Code Do Not Modify

jclass('JcSensorActionFactory', 'JObject', [], [f_ATTACK = null, f_EVADE = null], ['instance' = null], 'org.allbinary.game.layer', class).

jmethod('JcSensorActionFactory', s, jclinit, [],
    [nop,
        set(sf('JcSensorActionFactory', 'instance'), new('JcSensorActionFactory', []))]).

    
jmethod('JcSensorActionFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSensorActionFactory', 'instance'))]).

    
jmethod('JcSensorActionFactory', s, jnew, [],
    [ret(alloc('JcSensorActionFactory', jinit_JcSensorActionFactory, [], false))]).

jmethod('JcSensorActionFactory', i, jinit_JcSensorActionFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ATTACK), new('JcSensorAction', ["Attack"])),
        set(fld(this, f_EVADE), new('JcSensorAction', ["Evade"]))]).

