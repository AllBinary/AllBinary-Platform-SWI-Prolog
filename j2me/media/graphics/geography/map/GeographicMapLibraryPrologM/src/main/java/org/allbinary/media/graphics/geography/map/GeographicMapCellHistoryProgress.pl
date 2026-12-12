% Generated Code Do Not Modify

jclass('JcGeographicMapCellHistoryProgress', 'JcGeographicMapCellHistoryProgressBase', [], [f_totalVisitedArray = null, f_geographicMapCellHistoryArray = null], [], 'org.allbinary.media.graphics.geography.map', class).

jmethod('JcGeographicMapCellHistoryProgress', s, jclinit, [],
    [nop,
        do(scall('JcGeographicMapCellHistoryProgressBase', jclinit, []))]).

    
jmethod('JcGeographicMapCellHistoryProgress', s, jnew, [l_geographicMapCellHistoryArray],
    [ret(alloc('JcGeographicMapCellHistoryProgress', jinit_JcGeographicMapCellHistoryProgress, [l_geographicMapCellHistoryArray], false))]).

jmethod('JcGeographicMapCellHistoryProgress', i, jinit_JcGeographicMapCellHistoryProgress, [l_geographicMapCellHistoryArray],
    [nop,
        do(nv(this, 'JcGeographicMapCellHistoryProgressBase', jinit_JcGeographicMapCellHistoryProgressBase, [])),
        set(fld(this, f_totalVisitedArray), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY)),
        set(fld(this, f_geographicMapCellHistoryArray), sf('JcGeographicMapCellHistory', 'NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY')),
        set(fld(this, f_geographicMapCellHistoryArray), l_geographicMapCellHistoryArray),
        do(send(this, jm_init, []))]).

    
jmethod('JcGeographicMapCellHistoryProgress', i, jm_init, [],
    [nop,
        set(fld(this, f_totalVisitedArray), newarr([alen(fld(this, f_geographicMapCellHistoryArray))], 0))]).

    
jmethod('JcGeographicMapCellHistoryProgress', i, jm_isAnyProgress, [],
    [nop,
        local(l_isProgressing, false),
        local(l_size, alen(fld(this, f_geographicMapCellHistoryArray))),
        local(l_currentTotalVisited, 0),
        local(l_totalVisited, 0),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_totalVisited, send(idx(fld(this, f_geographicMapCellHistoryArray), l_index), jm_getTotalVisited, [])),
            set(l_currentTotalVisited, idx(fld(this, f_totalVisitedArray), l_index)),
            if(cmp(lt, l_currentTotalVisited, l_totalVisited), [
                set(l_isProgressing, true),
                set(idx(fld(this, f_totalVisitedArray), l_index), l_totalVisited)], [])]),
        ret(l_isProgressing)]).

