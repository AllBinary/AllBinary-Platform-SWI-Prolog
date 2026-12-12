% Generated Code Do Not Modify

jclass('JcSpecialGameInputProcessor', 'JcGameInputProcessor', [], [f_collidableDestroyableDamageableLayer = null], [], 'org.allbinary.game.layer.special', class).

jmethod('JcSpecialGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcGameInputProcessor', jclinit, []))]).

    
jmethod('JcSpecialGameInputProcessor', s, jnew, [l_collidableDestroyableDamageableLayer],
    [ret(alloc('JcSpecialGameInputProcessor', jinit_JcSpecialGameInputProcessor, [l_collidableDestroyableDamageableLayer], false))]).

jmethod('JcSpecialGameInputProcessor', i, jinit_JcSpecialGameInputProcessor, [l_collidableDestroyableDamageableLayer],
    [nop,
        do(nv(this, 'JcGameInputProcessor', jinit_JcGameInputProcessor, [])),
        set(fld(this, f_collidableDestroyableDamageableLayer), l_collidableDestroyableDamageableLayer)]).

