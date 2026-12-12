% Generated Code Do Not Modify

jclass('JcScoreable', 'JObject', ['JcScoreableInterface'], [f_points = 0], ['ID' = null], 'org.allbinary.game.score', class).

jmethod('JcScoreable', s, jclinit, [],
    [nop,
        set(sf('JcScoreable', 'ID'), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [3]))]).

    
jmethod('JcScoreable', s, jnew, [l_points],
    [ret(alloc('JcScoreable', jinit_JcScoreable, [l_points], false))]).

jmethod('JcScoreable', i, jinit_JcScoreable, [l_points],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_points), l_points)]).

    
jmethod('JcScoreable', i, jm_addPoints, [l_points],
    [nop,
        set(fld(this, f_points), bin(i, add, fld(this, f_points), l_points))]).

    
jmethod('JcScoreable', i, jm_removePoints, [l_points],
    [nop,
        set(fld(this, f_points), bin(i, sub, fld(this, f_points), l_points))]).

    
jmethod('JcScoreable', i, jm_setPoints, [l_points],
    [nop,
        set(fld(this, f_points), l_points)]).

    
jmethod('JcScoreable', i, jm_getPoints, [],
    [nop,
        ret(fld(this, f_points))]).

