% Generated Code Do Not Modify

jclass('JcNoTimeDelayHelper', 'JcTimeDelayHelper', [], [], ['SINGLETON' = null], 'org.allbinary.time', class).

jmethod('JcNoTimeDelayHelper', s, jclinit, [],
    [nop,
        do(scall('JcTimeDelayHelper', jclinit, [])),
        set(sf('JcNoTimeDelayHelper', 'SINGLETON'), new('JcNoTimeDelayHelper', []))]).

    
jmethod('JcNoTimeDelayHelper', s, jnew, [],
    [ret(alloc('JcNoTimeDelayHelper', jinit_JcNoTimeDelayHelper, [], false))]).

jmethod('JcNoTimeDelayHelper', i, jinit_JcNoTimeDelayHelper, [],
    [nop,
        do(nv(this, 'JcTimeDelayHelper', jinit_JcTimeDelayHelper, [0]))]).

    
jmethod('JcNoTimeDelayHelper', i, jm_isTimeTNT, [],
    [nop,
        ret(true)]).

    
jmethod('JcNoTimeDelayHelper', i, jm_isTimeSinceTNT, [l_delay],
    [nop,
        ret(true)]).

    
jmethod('JcNoTimeDelayHelper', i, jm_isTime, [l_currentTime],
    [nop,
        ret(true)]).

    
jmethod('JcNoTimeDelayHelper', i, jm_isTimeSince, [l_delay, l_currentTime],
    [nop,
        ret(true)]).

