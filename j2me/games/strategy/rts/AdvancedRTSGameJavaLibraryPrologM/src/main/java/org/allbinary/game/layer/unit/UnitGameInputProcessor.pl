% Generated Code Do Not Modify

jclass('JcUnitGameInputProcessor', 'JcGameInputProcessor', [], [f_unitLayer = null], [], 'org.allbinary.game.layer.unit', class).

jmethod('JcUnitGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcGameInputProcessor', jclinit, []))]).

    
jmethod('JcUnitGameInputProcessor', s, jnew, [l_unitLayer],
    [ret(alloc('JcUnitGameInputProcessor', jinit_JcUnitGameInputProcessor, [l_unitLayer], false))]).

jmethod('JcUnitGameInputProcessor', i, jinit_JcUnitGameInputProcessor, [l_unitLayer],
    [nop,
        do(nv(this, 'JcGameInputProcessor', jinit_JcGameInputProcessor, [])),
        set(fld(this, f_unitLayer), l_unitLayer)]).

