% Generated Code Do Not Modify

jclass('JcChangedGameFeatureListener', 'JcBaseChangedGameFeatureListener', [], [], ['gameFeatureListener' = null], 'org.allbinary.game.configuration.event', class).

jmethod('JcChangedGameFeatureListener', s, jclinit, [],
    [nop,
        do(scall('JcBaseChangedGameFeatureListener', jclinit, [])),
        set(sf('JcChangedGameFeatureListener', 'gameFeatureListener'), new('JcChangedGameFeatureListener', []))]).

jmethod('JcChangedGameFeatureListener', s, jnew, [],
    [ret(alloc('JcChangedGameFeatureListener', jinit_JcChangedGameFeatureListener, [], false))]).

jmethod('JcChangedGameFeatureListener', i, jinit_JcChangedGameFeatureListener, [],
    [do(nv(this, 'JcBaseChangedGameFeatureListener', jinit_JcBaseChangedGameFeatureListener, []))]).

    
jmethod('JcChangedGameFeatureListener', s, jm_getInstance, [],
    [nop,
        ret(sf('JcChangedGameFeatureListener', 'gameFeatureListener'))]).

    
jmethod('JcChangedGameFeatureListener', i, jm_isChangedGameConfiguration, [l_gameConfiguration],
    [nop,
        ret(send(fld(this, f_list), jm_contains, [l_gameConfiguration]))]).

