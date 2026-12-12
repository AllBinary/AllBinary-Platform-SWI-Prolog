% Generated Code Do Not Modify

jclass('JcCapital', 'JObject', [], [f_value = 0], [], 'org.allbinary.game.layer.capital', class).

jmethod('JcCapital', s, jclinit, [],
    [nop]).

    
jmethod('JcCapital', s, jnew, [],
    [ret(alloc('JcCapital', jinit_JcCapital, [], false))]).

jmethod('JcCapital', i, jinit_JcCapital, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCapital', i, jm_getTotalMoney, [],
    [nop,
        ret(fld(this, f_value))]).

    
jmethod('JcCapital', i, jm_removeMoney, [l_points],
    [nop,
        set(fld(this, f_value), bin(i, sub, fld(this, f_value), l_points))]).

    
jmethod('JcCapital', i, jm_addMoney, [l_points],
    [nop,
        set(fld(this, f_value), bin(i, add, fld(this, f_value), l_points))]).

