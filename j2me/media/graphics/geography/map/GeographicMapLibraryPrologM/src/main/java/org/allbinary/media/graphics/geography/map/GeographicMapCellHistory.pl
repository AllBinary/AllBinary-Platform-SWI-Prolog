% Generated Code Do Not Modify

jclass('JcGeographicMapCellHistory', 'JObject', ['JcUpdateMyFontInterface'], [f_logUtil = null, f_booleanFactory = null, f_list = null, f_visitedList = null, f_MISSED_INFO = null, f_animation = null, f_myFontProcessor = null, f_totalVisited = 0, f_halfWidth = 0, f_fontHeight = 0, f_RED = 0], ['NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY' = null], 'org.allbinary.media.graphics.geography.map', class).

jmethod('JcGeographicMapCellHistory', s, jclinit, [],
    [nop,
        set(sf('JcGeographicMapCellHistory', 'NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY'), newarr([0], null))]).

    
jmethod('JcGeographicMapCellHistory', s, jnew, [],
    [ret(alloc('JcGeographicMapCellHistory', jinit_JcGeographicMapCellHistory, [], false))]).

jmethod('JcGeographicMapCellHistory', i, jinit_JcGeographicMapCellHistory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_booleanFactory), scall('JcBooleanFactory', jm_getInstance, [])),
        set(fld(this, f_MISSED_INFO), "Missed"),
        set(fld(this, f_animation), new('JcTextAnimation', [fld(this, f_MISSED_INFO), scall('JcAnimationBehavior', jm_getInstance, [])])),
        set(fld(this, f_myFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_halfWidth), 0),
        set(fld(this, f_fontHeight), 0),
        set(fld(this, f_RED), send(fld(scall('JcBasicColorFactory', jm_getInstance, []), f_RED), jm_intValue, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_visitedList), new('JcBasicArrayListD', [])),
        do(send(this, jm_init, []))]).

    
jmethod('JcGeographicMapCellHistory', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_fontHeight), send(l_font, jm_getHeight, [])),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcGeographicMapCellHistory', i, jm_getTotalVisited, [],
    [nop,
        ret(fld(this, f_totalVisited))]).

    
jmethod('JcGeographicMapCellHistory', i, jm_getTotalNotVisited, [],
    [nop,
        ret(bin(i, sub, send(this, jm_getSize, []), fld(this, f_totalVisited)))]).

    
jmethod('JcGeographicMapCellHistory', i, jm_getSize, [],
    [nop,
        ret(send(fld(this, f_list), jm_size, []))]).

    
jmethod('JcGeographicMapCellHistory', i, jm_trackAll, [l_list],
    [nop,
        local(l_size, send(l_list, jm_size, [])),
        do(send(fld(this, f_list), jm_ensureCapacity, [l_size])),
        do(send(fld(this, f_visitedList), jm_ensureCapacity, [l_size])),
        local(l_geographicMapCellPosition, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_geographicMapCellPosition, send(l_list, jm_get, [l_index])),
            do(send(this, jm_track, [l_geographicMapCellPosition]))])]).

    
jmethod('JcGeographicMapCellHistory', i, jm_track, [l_geographicMapCellPosition],
    [nop,
        if(not(send(fld(this, f_list), jm_contains, [l_geographicMapCellPosition])), [
            do(send(fld(this, f_list), jm_add, [l_geographicMapCellPosition])),
            do(send(fld(this, f_visitedList), jm_add, [fld(fld(this, f_booleanFactory), f_FALSE)]))], [])]).

    
jmethod('JcGeographicMapCellHistory', i, jm_getTracked, [],
    [nop,
        ret(fld(this, f_list))]).

    
jmethod('JcGeographicMapCellHistory', i, jm_getVisited, [],
    [nop,
        ret(fld(this, f_visitedList))]).

    
jmethod('JcGeographicMapCellHistory', i, jm_getAfterIfNotLast, [l_geographicMapCellPosition],
    [nop,
        local(l_localList, fld(this, f_list)),
        local(l_index, send(l_localList, jm_indexOf, [l_geographicMapCellPosition])),
        if(cmp(gt, send(l_localList, jm_size, []), bin(i, add, l_index, 1)), [
            ret(send(l_localList, jm_get, [bin(i, add, l_index, 1)]))], []),
        ret(l_geographicMapCellPosition)]).

    
jmethod('JcGeographicMapCellHistory', i, jm_getFirstUnvisited, [],
    [nop,
        local(l_localList, fld(this, f_list)),
        local(l_localVisitedList, fld(this, f_visitedList)),
        local(l_size, send(l_localVisitedList, jm_size, [])),
        local(l_value, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_value, send(fld(this, f_visitedList), jm_get, [l_index])),
            if(eq(l_value, fld(fld(this, f_booleanFactory), f_FALSE)), [
                ret(send(l_localList, jm_get, [l_index]))], [])]),
        ret(send(l_localList, jm_get, [0]))]).

    
jmethod('JcGeographicMapCellHistory', i, jm_getFirstUnvisitedIndex, [],
    [nop,
        local(l_localVisitedList, fld(this, f_visitedList)),
        local(l_size, send(l_localVisitedList, jm_size, [])),
        local(l_value, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_value, send(fld(this, f_visitedList), jm_get, [l_index])),
            if(eq(l_value, fld(fld(this, f_booleanFactory), f_FALSE)), [
                ret(l_index)], [])]),
        ret(0)]).

    
jmethod('JcGeographicMapCellHistory', i, jm_getInPathButNotTracked, [l_pathList],
    [nop,
        local(l_inPathButNotTrackedList, new('JcBasicArrayListD', [])),
        local(l_localList, fld(this, f_list)),
        local(l_size, send(l_pathList, jm_size, [])),
        local(l_geographicMapCellPosition, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_geographicMapCellPosition, send(l_pathList, jm_get, [l_index])),
            if(not(send(l_localList, jm_contains, [l_geographicMapCellPosition])), [
                do(send(l_inPathButNotTrackedList, jm_add, [l_geographicMapCellPosition]))], [])]),
        ret(l_inPathButNotTrackedList)]).

    
jmethod('JcGeographicMapCellHistory', i, jm_isVisited, [l_geographicMapCellPosition],
    [nop,
        local(l_index, send(fld(this, f_list), jm_indexOf, [l_geographicMapCellPosition])),
        if(ne(l_index, neg(i, 1)), [
            local(l_value, send(fld(this, f_visitedList), jm_get, [l_index])),
            if(eq(l_value, fld(fld(this, f_booleanFactory), f_TRUE)), [
                ret(true)], [])], []),
        ret(false)]).

    
jmethod('JcGeographicMapCellHistory', i, jm_visit, [l_geographicMapCellPosition],
    [nop,
        local(l_index, send(fld(this, f_list), jm_indexOf, [l_geographicMapCellPosition])),
        local(l_value, null),
        if(ne(l_index, neg(i, 1)), [
            set(l_value, send(fld(this, f_visitedList), jm_get, [l_index])),
            local(l_TRUE, fld(fld(this, f_booleanFactory), f_TRUE)),
            if(ne(l_value, l_TRUE), [
                do(send(fld(this, f_visitedList), jm_set, [l_index, l_TRUE])),
                do(pre(fld(this, f_totalVisited), i, 1)),
                ret(true)], [])], []),
        ret(false)]).

    
jmethod('JcGeographicMapCellHistory', i, jm_isAllVisited, [],
    [nop,
        if(eq(fld(this, f_totalVisited), bin(i, sub, send(this, jm_getSize, []), 1)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcGeographicMapCellHistory', i, jm_isAllVisited2, [],
    [nop,
        if(eq(fld(this, f_totalVisited), send(this, jm_getSize, [])), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcGeographicMapCellHistory', i, jm_isPortionVisited, [l_basicDecimal],
    [nop,
        local(l_size, send(this, jm_getSize, [])),
        local(l_numberRequired, bin(i, div, bin(i, shl, l_size, send(l_basicDecimal, jm_getScaledFactor, [])), conv(i, send(l_basicDecimal, jm_getUnscaled, [])))),
        local(l_numberNotVisited, bin(i, sub, bin(i, sub, send(this, jm_getSize, []), 1), fld(this, f_totalVisited))),
        if(cmp(gt, bin(i, sub, l_size, l_numberNotVisited), l_numberRequired), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcGeographicMapCellHistory', i, jm_reset, [],
    [nop,
        local(l_localVisitedList, fld(this, f_visitedList)),
        local(l_localFalseBoolean, fld(fld(this, f_booleanFactory), f_FALSE)),
        local(l_size, send(l_localVisitedList, jm_size, [])),
        for([local(l_index, bin(i, sub, l_size, 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(l_localVisitedList, jm_set, [l_index, l_localFalseBoolean]))]),
        set(fld(this, f_totalVisited), 0)]).

    
jmethod('JcGeographicMapCellHistory', i, jm_paintNotVisitedRelativeToPoint, [l_graphics, l_tiledLayer, l_point],
    [nop,
        local(l_x, bin(i, sub, send(l_point, jm_getX, []), send(l_tiledLayer, jm_getXP, []))),
        local(l_y, bin(i, sub, send(l_point, jm_getY, []), send(l_tiledLayer, jm_getYP, []))),
        if(eq(fld(this, f_halfWidth), 0), [
            set(fld(this, f_halfWidth), bin(i, shr, send(send(l_graphics, jm_getFont, []), jm_stringWidth, [fld(this, f_MISSED_INFO)]), 1))], []),
        local(l_height, bin(i, mul, 2, fld(this, f_fontHeight))),
        do(send(fld(this, f_animation), jm_paintXY, [l_graphics, bin(i, add, l_x, fld(this, f_halfWidth)), bin(i, add, l_y, l_height)]))]).

    
jmethod('JcGeographicMapCellHistory', i, jm_paintNotVisited, [l_graphics, l_geographicMapInterface],
    [nop,
        try([
            do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
            do(send(l_graphics, jm_setColor, [fld(this, f_RED)])),
            local(l_localVisitedList, fld(this, f_visitedList)),
            local(l_size, send(l_localVisitedList, jm_size, [])),
            local(l_geographicMapCellPosition, null),
            local(l_isCellVisitedBoolean, null),
            for([local(l_index, l_size)], cmp(ge, pre(l_index, i, -1), 0), [], [
                set(l_geographicMapCellPosition, send(fld(this, f_list), jm_get, [l_index])),
                set(l_isCellVisitedBoolean, send(l_localVisitedList, jm_get, [l_index])),
                if(not(send(l_isCellVisitedBoolean, jm_booleanValue, [])), [
                    do(send(this, jm_paintNotVisitedRelativeToPoint, [l_graphics, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, []), send(l_geographicMapCellPosition, jm_getPoint, [])]))], [])])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "paintNotVisited", l_e]))])], none)]).

    
jmethod('JcGeographicMapCellHistory', i, jm_init, [],
    [nop,
        do(send(fld(this, f_list), jm_clear, [])),
        do(send(fld(this, f_visitedList), jm_clear, [])),
        set(fld(this, f_totalVisited), 0)]).

