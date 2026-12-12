% Generated Code Do Not Modify

jclass('JcGameInitializationUtil', 'JObject', [], [f_EVENT = null], ['instance' = null], 'org.allbinary.game.init', class).

jmethod('JcGameInitializationUtil', s, jclinit, [],
    [nop,
        set(sf('JcGameInitializationUtil', 'instance'), new('JcGameInitializationUtil', []))]).

jmethod('JcGameInitializationUtil', s, jnew, [],
    [ret(alloc('JcGameInitializationUtil', jinit_JcGameInitializationUtil, [], false))]).

jmethod('JcGameInitializationUtil', i, jinit_JcGameInitializationUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_EVENT), new('JcGameInitializedEvent', [this]))]).

    
jmethod('JcGameInitializationUtil', i, jm_initDemo, [l_abeClientInformation, l_canvas, l_gameInitializationInterfaceFactoryInterface],
    [nop,
        local(l_mainFeatureFactory, scall('JcMainFeatureFactory', jm_getInstance, [])),
        if(send(scall('JcChangedGameFeatureListener', jm_getInstance, []), jm_isChangedFeature, [fld(l_mainFeatureFactory, f_STATIC)]), [
            local(l_gameInitializationInterface, send(l_gameInitializationInterfaceFactoryInterface, jm_getInstance, [])),
            local(l_features, scall('JcFeatures', jm_getInstance, [])),
            if(send(l_features, jm_isFeature, [fld(l_mainFeatureFactory, f_LOAD_ALL)]), [
                do(send(this, jm_initGame, [l_abeClientInformation, l_canvas, l_gameInitializationInterfaceFactoryInterface]))], [
                if(send(l_features, jm_isFeature, [fld(l_mainFeatureFactory, f_LOAD_ONDEMAND)]), [
                local(l_resourceLoadingLevelFactory, scall('JcResourceLoadingLevelFactory', jm_getInstance, [])),
                do(send(l_gameInitializationInterface, jm_init, [l_abeClientInformation, send(l_canvas, jm_getCustomCommandListener, []), send(fld(l_resourceLoadingLevelFactory, f_LOAD_EARLY), jm_getLevel, [])])),
                do(send(fld(this, f_EVENT), jm_setResourceLoadingLevel, [fld(l_resourceLoadingLevelFactory, f_LOAD_EARLY)]))], [
                throw(new('JcException', ["No Loading Feature Available"]))])]),
            do(send(scall('JcGameInitializedEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_EVENT)]))], [])]).

    
jmethod('JcGameInitializationUtil', i, jm_initGame, [l_abeClientInformation, l_canvas, l_gameInitializationInterfaceFactoryInterface],
    [nop,
        if(send(scall('JcChangedGameFeatureListener', jm_getInstance, []), jm_isChangedFeature, [fld(scall('JcMainFeatureFactory', jm_getInstance, []), f_STATIC)]), [
            local(l_gameInitializationInterface, send(l_gameInitializationInterfaceFactoryInterface, jm_getInstance, [])),
            local(l_resourceLoadingLevelFactory, scall('JcResourceLoadingLevelFactory', jm_getInstance, [])),
            do(send(l_gameInitializationInterface, jm_init, [l_abeClientInformation, send(l_canvas, jm_getCustomCommandListener, []), send(fld(l_resourceLoadingLevelFactory, f_LOAD_ALL), jm_getLevel, [])])),
            do(send(fld(this, f_EVENT), jm_setResourceLoadingLevel, [fld(l_resourceLoadingLevelFactory, f_LOAD_ALL)])),
            do(send(scall('JcGameInitializedEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_EVENT)])),
            do(send(scall('JcChangedGameFeatureListener', jm_getInstance, []), jm_remove, [fld(scall('JcMainFeatureFactory', jm_getInstance, []), f_STATIC)]))], [])]).

    
jmethod('JcGameInitializationUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameInitializationUtil', 'instance'))]).

