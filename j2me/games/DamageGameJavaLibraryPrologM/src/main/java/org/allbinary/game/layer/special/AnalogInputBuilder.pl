% Generated Code Do Not Modify

jclass('JcAnalogInputBuilder', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.layer.special', class).

jmethod('JcAnalogInputBuilder', s, jclinit, [],
    [nop,
        set(sf('JcAnalogInputBuilder', 'instance'), new('JcAnalogInputBuilder', []))]).

jmethod('JcAnalogInputBuilder', s, jnew, [],
    [ret(alloc('JcAnalogInputBuilder', jinit_JcAnalogInputBuilder, [], false))]).

jmethod('JcAnalogInputBuilder', i, jinit_JcAnalogInputBuilder, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAnalogInputBuilder', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAnalogInputBuilder', 'instance'))]).

    
jmethod('JcAnalogInputBuilder', i, jm_disable, [l_inputProcessorArray, l_collidableDestroyableDamageableLayer],
    [nop,
        set(idx(l_inputProcessorArray, sf('JcCanvas', 'UP')), new('JcSpecialUpGameInputProcessor', [l_collidableDestroyableDamageableLayer])),
        set(idx(l_inputProcessorArray, sf('JcCanvas', 'DOWN')), new('JcSpecialDownGameInputProcessor', [l_collidableDestroyableDamageableLayer])),
        set(idx(l_inputProcessorArray, sf('JcCanvas', 'RIGHT')), new('JcSpecialRightGameInputProcessor', [l_collidableDestroyableDamageableLayer])),
        set(idx(l_inputProcessorArray, sf('JcCanvas', 'LEFT')), new('JcSpecialLeftGameInputProcessor', [l_collidableDestroyableDamageableLayer])),
        set(idx(l_inputProcessorArray, sf('JcCanvas', 'KEY_NUM0')), new('JcSpecial1GameInputProcessor', [l_collidableDestroyableDamageableLayer])),
        set(idx(l_inputProcessorArray, sf('JcCanvas', 'KEY_NUM5')), new('JcSpecial3GameInputProcessor', [l_collidableDestroyableDamageableLayer]))]).

    
jmethod('JcAnalogInputBuilder', i, jm_enable, [l_inputProcessorArray, l_collidableDestroyableDamageableLayer],
    [nop,
        set(idx(l_inputProcessorArray, sf('JcCanvas', 'UP')), new('JcSpecialAnalogUpGameInputProcessor', [l_collidableDestroyableDamageableLayer])),
        set(idx(l_inputProcessorArray, sf('JcCanvas', 'DOWN')), new('JcSpecialAnalogDownGameInputProcessor', [l_collidableDestroyableDamageableLayer])),
        set(idx(l_inputProcessorArray, sf('JcCanvas', 'RIGHT')), new('JcSpecialAnalogRightGameInputProcessor', [l_collidableDestroyableDamageableLayer])),
        set(idx(l_inputProcessorArray, sf('JcCanvas', 'LEFT')), new('JcSpecialAnalogLeftGameInputProcessor', [l_collidableDestroyableDamageableLayer])),
        set(idx(l_inputProcessorArray, sf('JcCanvas', 'KEY_NUM0')), new('JcSpecialAnalogLeftTriggerGameInputProcessor', [l_collidableDestroyableDamageableLayer])),
        set(idx(l_inputProcessorArray, sf('JcCanvas', 'KEY_NUM5')), new('JcSpecialAnalogRightTriggerGameInputProcessor', [l_collidableDestroyableDamageableLayer]))]).

