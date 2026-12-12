% Generated Code Do Not Modify

jclass('JcMapSelectionGameInputProcessor', 'JcProcessor', ['JcGameInputProcessorInterface', 'JcPlayerGameInputCompositeInterface'], [f_logUtil = null, f_gameCanvas = null, f_raceTrackGeographicMapInterfaceFactoryInterface = null, f_preGameSelectorPaintable = null, f_inputTimeHelper = null, f_playerGameInput = null, f_lockedIndex = 0, f_abRunnable = null], [], 'org.allbinary.game.input', class).

jclass('JcMapSelectionGameInputProcessor_MapSelectionRunnable', 'JcABRunnable', [], [f_inputProcessor = null], [], 'org.allbinary.game.input', class).

jmethod('JcMapSelectionGameInputProcessor_MapSelectionRunnable', s, jclinit, [],
    [nop,
        do(scall('JcABRunnable', jclinit, []))]).

        
jmethod('JcMapSelectionGameInputProcessor_MapSelectionRunnable', s, jnew, [l_inputProcessor],
    [ret(alloc('JcMapSelectionGameInputProcessor_MapSelectionRunnable', jinit_JcMapSelectionGameInputProcessor_MapSelectionRunnable, [l_inputProcessor], true))]).

jmethod('JcMapSelectionGameInputProcessor_MapSelectionRunnable', i, jinit_JcMapSelectionGameInputProcessor_MapSelectionRunnable, [l_inputProcessor],
    [nop,
        do(nv(this, 'JcABRunnable', jinit_JcABRunnable, [])),
            set(fld(this, f_inputProcessor), l_inputProcessor)]).

        
jmethod('JcMapSelectionGameInputProcessor_MapSelectionRunnable', i, jm_run, [],
    [nop,
            try([
                do(send(this, jm_setRunning, [true])),
                do(send(scall('JcSecondaryPlayerQueueFactory', jm_getInstance, []), jm_add, [scall('JcSelectSound', jm_getInstance, [])])),
                local(l_track, bin(i, add, send(send(fld(fld(this, f_inputProcessor), f_preGameSelectorPaintable), jm_getPreGameSelectionForm, []), jm_getSelectedIndex, []), 1)),
                local(l_wave, send(fld(fld(this, f_inputProcessor), f_raceTrackGeographicMapInterfaceFactoryInterface), jm_getFirstWaveWithTrack, [l_track])),
                do(send(send(send(fld(fld(this, f_inputProcessor), f_gameCanvas), jm_getLayerManager, []), jm_getGameInfo, []), jm_setCurrentLevel, [l_wave])),
                do(send(fld(fld(this, f_inputProcessor), f_gameCanvas), jm_buildGameInit, [false])),
                do(send(scall('JcGameKeyEventHandler', jm_getInstance, []), jm_removeListener, [send(fld(this, f_inputProcessor), jm_getPlayerGameInput, [])])),
                do(send(this, jm_setRunning, [false]))], [c(['JcException'], l_e, [
                do(send(this, jm_setRunning, [false])),
                local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

jmethod('JcMapSelectionGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

    
jmethod('JcMapSelectionGameInputProcessor', s, jnew, [l_gameCanvas, l_raceTrackGeographicMapInterfaceFactoryInterface, l_mapSelectorPaintable, l_lockedIndex],
    [ret(alloc('JcMapSelectionGameInputProcessor', jinit_JcMapSelectionGameInputProcessor, [l_gameCanvas, l_raceTrackGeographicMapInterfaceFactoryInterface, l_mapSelectorPaintable, l_lockedIndex], false))]).

jmethod('JcMapSelectionGameInputProcessor', i, jinit_JcMapSelectionGameInputProcessor, [l_gameCanvas, l_raceTrackGeographicMapInterfaceFactoryInterface, l_mapSelectorPaintable, l_lockedIndex],
    [nop,
        do(nv(this, 'JcProcessor', jinit_JcProcessor, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_inputTimeHelper), new('JcTimeDelayHelper', [650])),
        set(fld(this, f_abRunnable), newouter(this, 'JcMapSelectionGameInputProcessor_MapSelectionRunnable', [this])),
        set(fld(this, f_gameCanvas), l_gameCanvas),
        set(fld(this, f_raceTrackGeographicMapInterfaceFactoryInterface), l_raceTrackGeographicMapInterfaceFactoryInterface),
        set(fld(this, f_preGameSelectorPaintable), l_mapSelectorPaintable),
        set(fld(this, f_playerGameInput), new('JcGameInputProcessorComposite', ["Map Selection", this])),
        set(fld(this, f_lockedIndex), l_lockedIndex)]).

    
jmethod('JcMapSelectionGameInputProcessor', i, jm_process, [],
    [nop,
        do(send(send(this, jm_getPlayerGameInput, []), jm_update, []))]).

    
jmethod('JcMapSelectionGameInputProcessor', i, jm_onInput, [l_list],
    [nop,
        local(l_size, send(l_list, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_anyType, send(l_list, jm_get, [l_index])),
            local(l_key, scall('JcGameKeyEventUtil', jm_getKey, [l_anyType])),
            if(or(or(or(eq(l_key, sf('JcCanvas', 'LEFT')), eq(l_key, sf('JcCanvas', 'RIGHT'))), eq(l_key, sf('JcCanvas', 'UP'))), eq(l_key, sf('JcCanvas', 'DOWN'))), [
                if(send(fld(this, f_inputTimeHelper), jm_isTimeTNT, []), [
                    do(send(scall('JcSecondaryPlayerQueueFactory', jm_getInstance, []), jm_add, [scall('JcSelectSound', jm_getInstance, [])])),
                    do(send(send(fld(this, f_preGameSelectorPaintable), jm_getPreGameSelectionForm, []), jm_processInputKey, [l_key])),
                    break], [])], [
                if(eq(l_key, sf('JcCanvas', 'KEY_NUM0')), [
                local(l_selectedIndex, send(send(fld(this, f_preGameSelectorPaintable), jm_getPreGameSelectionForm, []), jm_getSelectedIndex, [])),
                if(or(cmp(lt, l_selectedIndex, fld(this, f_lockedIndex)), not(send(scall('JcLockedUtil', jm_getInstance, []), jm_isLocked, []))), [
                    if(not(send(fld(this, f_abRunnable), jm_isRunning, [])), [
                        do(send(fld(this, f_abRunnable), jm_setRunning, [true])),
                        do(send(scall('JcThreadObjectUtil', jm_getInstance, []), jm_processThread, [fld(this, f_abRunnable)]))], []),
                    break], [
                    do(send(scall('JcLockedFeatureNotificationUtil', jm_getInstance, []), jm_fire, []))])], [])]),
            do(send(l_list, jm_clear, []))])]).

    
jmethod('JcMapSelectionGameInputProcessor', i, jm_processInput, [l_layerManager],
    [nop]).

    
jmethod('JcMapSelectionGameInputProcessor', i, jm_initInputProcessors, [],
    [nop]).

    
jmethod('JcMapSelectionGameInputProcessor', i, jm_getName, [],
    [nop,
        ret(send(this, jm_toString, []))]).

    
jmethod('JcMapSelectionGameInputProcessor', i, jm_getPlayerGameInput, [],
    [nop,
        ret(fld(this, f_playerGameInput))]).

