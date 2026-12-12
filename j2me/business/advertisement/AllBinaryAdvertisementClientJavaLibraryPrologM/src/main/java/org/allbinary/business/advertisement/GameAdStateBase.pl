% Generated Code Do Not Modify

jclass('JcGameAdStateBase', 'JObject', [], [f_adConfigurationP = null, f_advertisementsP = null, f_okayToShowAdsP = false], [], 'org.allbinary.business.advertisement', class).

jmethod('JcGameAdStateBase', s, jclinit, [],
    [nop]).

    
jmethod('JcGameAdStateBase', s, jnew, [l_adConfiguration],
    [ret(alloc('JcGameAdStateBase', jinit_JcGameAdStateBase, [l_adConfiguration], false))]).

jmethod('JcGameAdStateBase', i, jinit_JcGameAdStateBase, [l_adConfiguration],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_advertisementsP), new('JcAdvertisements', [])),
        set(fld(this, f_adConfigurationP), l_adConfiguration)]).

    
jmethod('JcGameAdStateBase', i, jm_initViewArray, [l_viewArray],
    [nop]).

    
jmethod('JcGameAdStateBase', i, jm_onStart, [l_anyType],
    [nop,
        do(send(this, jm_init, []))]).

    
jmethod('JcGameAdStateBase', i, jm_init, [],
    [nop]).

    
jmethod('JcGameAdStateBase', i, jm_isShowingAtLocation, [l_location],
    [nop,
        ret(false)]).

    
jmethod('JcGameAdStateBase', i, jm_isShowingAt, [],
    [nop,
        ret(false)]).

    
jmethod('JcGameAdStateBase', i, jm_show, [],
    [nop]).

    
jmethod('JcGameAdStateBase', i, jm_hide, [],
    [nop]).

    
jmethod('JcGameAdStateBase', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcGameAdStateBase', i, jm_processAdState, [l_gameState, l_gameType],
    [nop]).

    
jmethod('JcGameAdStateBase', i, jm_processPageAdState, [],
    [nop]).

    
jmethod('JcGameAdStateBase', i, jm_playingAdState, [],
    [nop]).

    
jmethod('JcGameAdStateBase', i, jm_playingAdStateWH, [l_width, l_height],
    [nop]).

    
jmethod('JcGameAdStateBase', i, jm_notPlayingAdState, [],
    [nop]).

    
jmethod('JcGameAdStateBase', i, jm_setGameIsReady, [l_gameIsReady],
    [nop]).

    
jmethod('JcGameAdStateBase', i, jm_isGameIsReady, [],
    [nop,
        ret(false)]).

    
jmethod('JcGameAdStateBase', i, jm_getAdvertisements, [],
    [nop,
        ret(fld(this, f_advertisementsP))]).

    
jmethod('JcGameAdStateBase', i, jm_getAdConfiguration, [],
    [nop,
        ret(fld(this, f_adConfigurationP))]).

    
jmethod('JcGameAdStateBase', i, jm_isOkayToShowPageAd, [],
    [nop,
        ret(false)]).

    
jmethod('JcGameAdStateBase', i, jm_setOkayToShowAds, [l_okayToShowAds],
    [nop,
        set(fld(this, f_okayToShowAdsP), l_okayToShowAds)]).

    
jmethod('JcGameAdStateBase', i, jm_isOkayToShowAds, [],
    [nop,
        ret(fld(this, f_okayToShowAdsP))]).

    
jmethod('JcGameAdStateBase', i, jm_isEnabled, [],
    [nop,
        ret(false)]).

