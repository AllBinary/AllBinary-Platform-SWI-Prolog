% Generated Code Do Not Modify

jclass('JcDynamicRaceTracksPathPrinter', 'JcRaceTracksPathPrinter', [], [f_logUtil = null], [], 'org.allbinary.game.media.graphics.geography.map.racetrack', class).

jmethod('JcDynamicRaceTracksPathPrinter', s, jclinit, [],
    [nop,
        do(scall('JcRaceTracksPathPrinter', jclinit, []))]).

jmethod('JcDynamicRaceTracksPathPrinter', s, jnew, [],
    [ret(alloc('JcDynamicRaceTracksPathPrinter', jinit_JcDynamicRaceTracksPathPrinter, [], false))]).

jmethod('JcDynamicRaceTracksPathPrinter', i, jinit_JcDynamicRaceTracksPathPrinter, [],
    [do(nv(this, 'JcRaceTracksPathPrinter', jinit_JcRaceTracksPathPrinter, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcDynamicRaceTracksPathPrinter', i, jm_printAllPaths, [l_raceTrackGeographicMapInterfaceFactoryInterface, l_pathFindingInfo, l_size],
    [nop,
        try([
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_geographicMapInterface, send(l_raceTrackGeographicMapInterfaceFactoryInterface, jm_getTrackInstance, [send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [l_index])])),
                local(l_list, send(scall('JcPathGenerator', jm_getInstance, []), jm_createList, [l_geographicMapInterface, scall('JcRaceTrackRoadsGeographicMapCellHistoryFactory', jm_getInstance, []), l_pathFindingInfo, 10])),
                do(rt(println, [str(cat(str("Track "), str(l_index)))])),
                do(send(this, jm_printPaths, [l_list]))])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_PROCESS), l_e]))])], none)]).

