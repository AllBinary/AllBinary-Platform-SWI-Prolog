% Generated Code Do Not Modify

jclass('JcSpecialAnalogRightGameInputProcessor', 'JcSpecialGameInputProcessor', [], [], [], 'org.allbinary.game.layer.special', class).

jmethod('JcSpecialAnalogRightGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSpecialGameInputProcessor', jclinit, []))]).

    
jmethod('JcSpecialAnalogRightGameInputProcessor', s, jnew, [l_collidableDestroyableDamageableLayer],
    [ret(alloc('JcSpecialAnalogRightGameInputProcessor', jinit_JcSpecialAnalogRightGameInputProcessor, [l_collidableDestroyableDamageableLayer], false))]).

jmethod('JcSpecialAnalogRightGameInputProcessor', i, jinit_JcSpecialAnalogRightGameInputProcessor, [l_collidableDestroyableDamageableLayer],
    [nop,
        do(nv(this, 'JcSpecialGameInputProcessor', jinit_JcSpecialGameInputProcessor, [l_collidableDestroyableDamageableLayer]))]).

    
jmethod('JcSpecialAnalogRightGameInputProcessor', i, jm_processAnalog, [l_allbinaryLayerManager, l_gameKeyEvent, l_xAnalogValue],
    [nop,
        do(send(fld(this, f_collidableDestroyableDamageableLayer), jm_rightAnalog, [l_xAnalogValue]))]).

