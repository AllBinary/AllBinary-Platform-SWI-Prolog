% Generated Code Do Not Modify

jclass('JcPropsTileMapPlacementVisitor', 'JcTileMapPlacementVisitor', [], [f_logUtil = null, f_randomFactory = null], [], 'org.allbinary.game.behavior.topview.placement', class).

jmethod('JcPropsTileMapPlacementVisitor', s, jclinit, [],
    [nop,
        do(scall('JcTileMapPlacementVisitor', jclinit, []))]).

jmethod('JcPropsTileMapPlacementVisitor', s, jnew, [],
    [ret(alloc('JcPropsTileMapPlacementVisitor', jinit_JcPropsTileMapPlacementVisitor, [], false))]).

jmethod('JcPropsTileMapPlacementVisitor', i, jinit_JcPropsTileMapPlacementVisitor, [],
    [do(nv(this, 'JcTileMapPlacementVisitor', jinit_JcTileMapPlacementVisitor, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_randomFactory), scall('JcMyRandomFactory', jm_getInstance, []))]).

    
jmethod('JcPropsTileMapPlacementVisitor', i, jm_visit, [l_lastMap, l_mapData],
    [nop,
        if(any([and(ne(l_lastMap, null), not(inst(l_lastMap, 'JcTiledMap')))]), [ret(sup(this, 'JcTileMapPlacementVisitor', jm_visit, [l_lastMap, l_mapData]))], []),
        local(l_layerIndex, 0),
        local(l_tileLayer, send(l_lastMap, jm_getLayer, [l_layerIndex])),
        local(l_mapArray, send(l_tileLayer, jm_getMapArray, [])),
        local(l_size, alen(l_mapData)),
        local(l_size2, alen(idx(l_mapData, 0))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            for([local(l_index2, 0)], cmp(lt, l_index2, l_size2), [do(pre(l_index2, i, 1))], [
                if(eq(idx(idx(l_mapArray, l_index), l_index2), 14), [], [
                    do(send(this, jm_visit2, [l_mapArray, l_mapData, l_index, l_index2]))]),
                if(eq(bin(i, rem, l_index, 7), 0), [
                    if(eq(idx(idx(l_mapArray, l_index), l_index2), 19), [
                        local(l_randomInt, send(fld(this, f_randomFactory), jm_getAbsoluteNextIntAllowZero, [3])),
                        if(eq(l_randomInt, 0), [
                            set(idx(idx(l_mapData, l_index), l_index2), 1)], [
                            if(eq(l_randomInt, 1), [
                            set(idx(idx(l_mapData, l_index), l_index2), 81)], [
                            if(eq(l_randomInt, 2), [
                            set(idx(idx(l_mapData, l_index), l_index2), 97)], [])])])], [
                        if(eq(idx(idx(l_mapArray, l_index), l_index2), 17), [
                        local(l_randomInt, send(fld(this, f_randomFactory), jm_getAbsoluteNextIntAllowZero, [3])),
                        if(eq(l_randomInt, 0), [
                            set(idx(idx(l_mapData, l_index), l_index2), 17)], [
                            if(eq(l_randomInt, 1), [
                            set(idx(idx(l_mapData, l_index), l_index2), 81)], [
                            if(eq(l_randomInt, 2), [
                            set(idx(idx(l_mapData, l_index), l_index2), 97)], [])])])], [])])], []),
                if(eq(bin(i, rem, l_index2, 7), 0), [
                    if(eq(idx(idx(l_mapArray, l_index), l_index2), 34), [
                        local(l_randomInt, send(fld(this, f_randomFactory), jm_getAbsoluteNextIntAllowZero, [4])),
                        if(eq(l_randomInt, 0), [
                            set(idx(idx(l_mapData, l_index), l_index2), 33)], [
                            if(eq(l_randomInt, 1), [
                            set(idx(idx(l_mapData, l_index), l_index2), 65)], [
                            if(eq(l_randomInt, 2), [
                            set(idx(idx(l_mapData, l_index), l_index2), 81)], [
                            if(eq(l_randomInt, 3), [
                            set(idx(idx(l_mapData, l_index), l_index2), 97)], [])])])])], [])], [])])])]).

    
jmethod('JcPropsTileMapPlacementVisitor', i, jm_visit2, [l_mapArray, l_mapData, l_index, l_index2],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_countX, 0),
        local(l_countY, 0),
        local(l_index3, bin(i, sub, l_index, 1)),
        for([local(l_index4, bin(i, sub, l_index2, 1))], cmp(gt, l_index4, 0), [do(pre(l_index4, i, -1))], [
            do(pre(l_index3, i, -1)),
            if(or(cmp(lt, l_index3, 0), cmp(lt, l_index4, 0)), [
                ret], []),
            if(or(ne(idx(idx(l_mapArray, l_index3), l_index4), 14), ne(idx(idx(l_mapData, l_index3), l_index4), 0)), [
                if(and(cmp(gt, l_countX, 10), cmp(gt, l_countY, 10)), [
                    for([local(l_index5, bin(i, add, l_index3, 1))], cmp(lt, l_index5, bin(i, sub, l_index, 1)), [do(pre(l_index5, i, 1))], [
                        for([local(l_index6, bin(i, add, l_index4, 1))], cmp(lt, l_index6, bin(i, sub, l_index2, 1)), [do(pre(l_index6, i, 1))], [
                            if(or(ne(idx(idx(l_mapArray, l_index5), l_index6), 14), ne(idx(idx(l_mapData, l_index5), l_index6), 0)), [
                                ret], [])])]),
                    local(l_x, bin(i, sub, l_index, bin(i, div, l_countX, 2))),
                    local(l_y, bin(i, sub, l_index2, bin(i, div, l_countY, 2))),
                    if(and(and(and(cmp(ge, l_x, 0), cmp(ge, l_y, 0)), cmp(lt, l_x, alen(l_mapData))), cmp(lt, l_y, alen(idx(l_mapData, 0)))), [], [])], []),
                ret], []),
            do(pre(l_countY, i, 1)),
            do(pre(l_countX, i, 1))])]).

