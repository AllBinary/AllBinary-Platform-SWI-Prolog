% Generated Code Do Not Modify

jclass('JcSpecialAnalogUpGameInputProcessor', 'JcSpecialGameInputProcessor', [], [], [], 'org.allbinary.game.layer.special', class).

jmethod('JcSpecialAnalogUpGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSpecialGameInputProcessor', jclinit, []))]).

    
jmethod('JcSpecialAnalogUpGameInputProcessor', s, jnew, [l_collidableDestroyableDamageableLayer],
    [ret(alloc('JcSpecialAnalogUpGameInputProcessor', jinit_JcSpecialAnalogUpGameInputProcessor, [l_collidableDestroyableDamageableLayer], false))]).

jmethod('JcSpecialAnalogUpGameInputProcessor', i, jinit_JcSpecialAnalogUpGameInputProcessor, [l_collidableDestroyableDamageableLayer],
    [nop,
        do(nv(this, 'JcSpecialGameInputProcessor', jinit_JcSpecialGameInputProcessor, [l_collidableDestroyableDamageableLayer]))]).

    
jmethod('JcSpecialAnalogUpGameInputProcessor', i, jm_processAnalog, [l_allbinaryLayerManager, l_gameKeyEvent, l_yAnalogValue],
    [nop,
        do(send(fld(this, f_collidableDestroyableDamageableLayer), jm_upAnalog, [l_yAnalogValue]))]).

