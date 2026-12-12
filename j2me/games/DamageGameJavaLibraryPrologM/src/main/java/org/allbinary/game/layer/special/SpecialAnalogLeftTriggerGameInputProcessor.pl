% Generated Code Do Not Modify

jclass('JcSpecialAnalogLeftTriggerGameInputProcessor', 'JcSpecialGameInputProcessor', [], [], [], 'org.allbinary.game.layer.special', class).

jmethod('JcSpecialAnalogLeftTriggerGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSpecialGameInputProcessor', jclinit, []))]).

    
jmethod('JcSpecialAnalogLeftTriggerGameInputProcessor', s, jnew, [l_collidableDestroyableDamageableLayer],
    [ret(alloc('JcSpecialAnalogLeftTriggerGameInputProcessor', jinit_JcSpecialAnalogLeftTriggerGameInputProcessor, [l_collidableDestroyableDamageableLayer], false))]).

jmethod('JcSpecialAnalogLeftTriggerGameInputProcessor', i, jinit_JcSpecialAnalogLeftTriggerGameInputProcessor, [l_collidableDestroyableDamageableLayer],
    [nop,
        do(nv(this, 'JcSpecialGameInputProcessor', jinit_JcSpecialGameInputProcessor, [l_collidableDestroyableDamageableLayer]))]).

    
jmethod('JcSpecialAnalogLeftTriggerGameInputProcessor', i, jm_processAnalog, [l_allbinaryLayerManager, l_gameKeyEvent, l_yAnalogValue],
    [nop,
        do(send(fld(this, f_collidableDestroyableDamageableLayer), jm_leftTrigger, [l_allbinaryLayerManager, l_gameKeyEvent, l_yAnalogValue]))]).

