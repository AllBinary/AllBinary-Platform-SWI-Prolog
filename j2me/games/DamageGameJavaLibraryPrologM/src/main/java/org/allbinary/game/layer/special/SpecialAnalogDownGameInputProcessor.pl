% Generated Code Do Not Modify

jclass('JcSpecialAnalogDownGameInputProcessor', 'JcSpecialGameInputProcessor', [], [], [], 'org.allbinary.game.layer.special', class).

jmethod('JcSpecialAnalogDownGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSpecialGameInputProcessor', jclinit, []))]).

    
jmethod('JcSpecialAnalogDownGameInputProcessor', s, jnew, [l_collidableDestroyableDamageableLayer],
    [ret(alloc('JcSpecialAnalogDownGameInputProcessor', jinit_JcSpecialAnalogDownGameInputProcessor, [l_collidableDestroyableDamageableLayer], false))]).

jmethod('JcSpecialAnalogDownGameInputProcessor', i, jinit_JcSpecialAnalogDownGameInputProcessor, [l_collidableDestroyableDamageableLayer],
    [nop,
        do(nv(this, 'JcSpecialGameInputProcessor', jinit_JcSpecialGameInputProcessor, [l_collidableDestroyableDamageableLayer]))]).

    
jmethod('JcSpecialAnalogDownGameInputProcessor', i, jm_processAnalog, [l_allbinaryLayerManager, l_gameKeyEvent, l_yAnalogValue],
    [nop,
        do(send(fld(this, f_collidableDestroyableDamageableLayer), jm_downAnalog, [l_yAnalogValue]))]).

