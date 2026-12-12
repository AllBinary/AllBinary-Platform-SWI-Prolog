% Generated Code Do Not Modify

jclass('JcGameFeatureEvent', 'JcAllBinaryEventObject', [], [f_whatChanged = null], [], 'org.allbinary.game.configuration.event', class).

jmethod('JcGameFeatureEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcGameFeatureEvent', s, jnew, [l_anyType, l_whatChanged],
    [ret(alloc('JcGameFeatureEvent', jinit_JcGameFeatureEvent, [l_anyType, l_whatChanged], false))]).

jmethod('JcGameFeatureEvent', i, jinit_JcGameFeatureEvent, [l_anyType, l_whatChanged],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_anyType])),
        set(fld(this, f_whatChanged), l_whatChanged)]).

    
jmethod('JcGameFeatureEvent', i, jm_getWhatChanged, [],
    [nop,
        ret(fld(this, f_whatChanged))]).

    
jmethod('JcGameFeatureEvent', i, jm_getGameOption, [],
    [nop,
        ret(send(this, jm_getSource, []))]).

