% Generated Code Do Not Modify

jclass('JcAdConfiguration', 'JObject', [], [f_INNERACTIVE = null, f_LEADBOLT = null, f_ADMOB = null], [], 'org.allbinary.business.advertisement', class).

jmethod('JcAdConfiguration', s, jclinit, [],
    [nop]).

    
jmethod('JcAdConfiguration', s, jnew, [l_advertIdArray],
    [ret(alloc('JcAdConfiguration', jinit_JcAdConfiguration, [l_advertIdArray], false))]).

jmethod('JcAdConfiguration', i, jinit_JcAdConfiguration, [l_advertIdArray],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_INNERACTIVE), idx(l_advertIdArray, 0)),
        set(fld(this, f_ADMOB), idx(l_advertIdArray, 1)),
        set(fld(this, f_LEADBOLT), idx(l_advertIdArray, 2))]).

    
jmethod('JcAdConfiguration', i, jm_getValidAdSpots, [],
    [nop,
        ret(newarr([0], null))]).

    
jmethod('JcAdConfiguration', i, jm_process, [l_gameState],
    [nop]).

    
jmethod('JcAdConfiguration', i, jm_processDemo, [l_state],
    [nop]).

    
jmethod('JcAdConfiguration', i, jm_setShowAds, [],
    [nop]).

    
jmethod('JcAdConfiguration', i, jm_setToggleAds, [l_showAds],
    [nop]).

    
jmethod('JcAdConfiguration', i, jm_isShowAds, [],
    [nop,
        ret(true)]).

