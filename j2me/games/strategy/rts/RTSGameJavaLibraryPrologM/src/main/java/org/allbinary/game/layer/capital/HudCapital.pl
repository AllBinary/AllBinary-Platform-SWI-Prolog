% Generated Code Do Not Modify

jclass('JcHudCapital', 'JcCapital', [], [f_capitalGraphic = null], [], 'org.allbinary.game.layer.capital', class).

jmethod('JcHudCapital', s, jclinit, [],
    [nop,
        do(scall('JcCapital', jclinit, []))]).

    
jmethod('JcHudCapital', s, jnew, [l_moneyGraphic],
    [ret(alloc('JcHudCapital', jinit_JcHudCapital, [l_moneyGraphic], false))]).

jmethod('JcHudCapital', i, jinit_JcHudCapital, [l_moneyGraphic],
    [nop,
        do(nv(this, 'JcCapital', jinit_JcCapital, [])),
        set(fld(this, f_capitalGraphic), l_moneyGraphic)]).

    
jmethod('JcHudCapital', i, jm_removeMoney, [l_points],
    [nop,
        do(sup(this, 'JcCapital', jm_removeMoney, [l_points])),
        do(send(fld(this, f_capitalGraphic), jm_reduce, [l_points]))]).

    
jmethod('JcHudCapital', i, jm_getTotalMoney, [],
    [nop,
        ret(send(fld(this, f_capitalGraphic), jm_get, []))]).

    
jmethod('JcHudCapital', i, jm_addMoney, [l_points],
    [nop,
        do(sup(this, 'JcCapital', jm_addMoney, [l_points])),
        do(send(fld(this, f_capitalGraphic), jm_add, [l_points]))]).

