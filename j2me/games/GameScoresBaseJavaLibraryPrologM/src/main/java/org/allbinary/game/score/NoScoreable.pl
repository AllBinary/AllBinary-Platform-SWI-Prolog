% Generated Code Do Not Modify

jclass('JcNoScoreable', 'JcScoreable', [], [], ['SINGLETON' = null], 'org.allbinary.game.score', class).

jmethod('JcNoScoreable', s, jclinit, [],
    [nop,
        do(scall('JcScoreable', jclinit, [])),
        set(sf('JcNoScoreable', 'SINGLETON'), new('JcNoScoreable', []))]).

    
jmethod('JcNoScoreable', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNoScoreable', 'SINGLETON'))]).

    
jmethod('JcNoScoreable', s, jnew, [],
    [ret(alloc('JcNoScoreable', jinit_JcNoScoreable, [], false))]).

jmethod('JcNoScoreable', i, jinit_JcNoScoreable, [],
    [nop,
        do(nv(this, 'JcScoreable', jinit_JcScoreable, [0]))]).

    
jmethod('JcNoScoreable', i, jm_addPoints, [l_points],
    [nop]).

    
jmethod('JcNoScoreable', i, jm_removePoints, [l_points],
    [nop]).

