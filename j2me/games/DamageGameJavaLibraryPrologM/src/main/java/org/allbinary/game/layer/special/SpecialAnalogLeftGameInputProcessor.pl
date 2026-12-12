% Generated Code Do Not Modify

jclass('JcSpecialAnalogLeftGameInputProcessor', 'JcSpecialGameInputProcessor', [], [], [], 'org.allbinary.game.layer.special', class).

jmethod('JcSpecialAnalogLeftGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSpecialGameInputProcessor', jclinit, []))]).

    
jmethod('JcSpecialAnalogLeftGameInputProcessor', s, jnew, [l_collidableDestroyableDamageableLayer],
    [ret(alloc('JcSpecialAnalogLeftGameInputProcessor', jinit_JcSpecialAnalogLeftGameInputProcessor, [l_collidableDestroyableDamageableLayer], false))]).

jmethod('JcSpecialAnalogLeftGameInputProcessor', i, jinit_JcSpecialAnalogLeftGameInputProcessor, [l_collidableDestroyableDamageableLayer],
    [nop,
        do(nv(this, 'JcSpecialGameInputProcessor', jinit_JcSpecialGameInputProcessor, [l_collidableDestroyableDamageableLayer]))]).

    
jmethod('JcSpecialAnalogLeftGameInputProcessor', i, jm_processAnalog, [l_allbinaryLayerManager, l_gameKeyEvent, l_xAnalogValue],
    [nop,
        do(send(fld(this, f_collidableDestroyableDamageableLayer), jm_leftAnalog, [l_xAnalogValue]))]).

