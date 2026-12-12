% Generated Code Do Not Modify

jclass('JcSpecialGameInputInterfaceProcessor', 'JcGameInputProcessor', [], [f_specialGameInputInterface = null], [], 'org.allbinary.game.layer.special', class).

jmethod('JcSpecialGameInputInterfaceProcessor', s, jclinit, [],
    [nop,
        do(scall('JcGameInputProcessor', jclinit, []))]).

    
jmethod('JcSpecialGameInputInterfaceProcessor', s, jnew, [l_collidableDestroyableDamageableLayer],
    [ret(alloc('JcSpecialGameInputInterfaceProcessor', jinit_JcSpecialGameInputInterfaceProcessor, [l_collidableDestroyableDamageableLayer], false))]).

jmethod('JcSpecialGameInputInterfaceProcessor', i, jinit_JcSpecialGameInputInterfaceProcessor, [l_collidableDestroyableDamageableLayer],
    [nop,
        do(nv(this, 'JcGameInputProcessor', jinit_JcGameInputProcessor, [])),
        set(fld(this, f_specialGameInputInterface), l_collidableDestroyableDamageableLayer)]).

