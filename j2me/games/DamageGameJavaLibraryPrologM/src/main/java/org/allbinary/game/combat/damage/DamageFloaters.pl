% Generated Code Do Not Modify

jclass('JcDamageFloaters', 'JcPaintable', [], [], ['SINGLETON' = null], 'org.allbinary.game.combat.damage', class).

jmethod('JcDamageFloaters', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, [])),
        set(sf('JcDamageFloaters', 'SINGLETON'), new('JcDamageFloaters', []))]).

jmethod('JcDamageFloaters', s, jnew, [],
    [ret(alloc('JcDamageFloaters', jinit_JcDamageFloaters, [], false))]).

jmethod('JcDamageFloaters', i, jinit_JcDamageFloaters, [],
    [do(nv(this, 'JcPaintable', jinit_JcPaintable, []))]).

    
jmethod('JcDamageFloaters', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDamageFloaters', 'SINGLETON'))]).

    
jmethod('JcDamageFloaters', i, jm_add, [l_damage],
    [nop]).

