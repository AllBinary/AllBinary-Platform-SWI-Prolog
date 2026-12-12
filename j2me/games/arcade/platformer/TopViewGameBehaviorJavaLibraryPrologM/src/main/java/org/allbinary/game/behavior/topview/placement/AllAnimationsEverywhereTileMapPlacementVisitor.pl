% Generated Code Do Not Modify

jclass('JcAllAnimationsEverywhereTileMapPlacementVisitor', 'JcTileMapPlacementVisitor', [], [], [], 'org.allbinary.game.behavior.topview.placement', class).

jmethod('JcAllAnimationsEverywhereTileMapPlacementVisitor', s, jclinit, [],
    [nop,
        do(scall('JcTileMapPlacementVisitor', jclinit, []))]).

jmethod('JcAllAnimationsEverywhereTileMapPlacementVisitor', s, jnew, [],
    [ret(alloc('JcAllAnimationsEverywhereTileMapPlacementVisitor', jinit_JcAllAnimationsEverywhereTileMapPlacementVisitor, [], false))]).

jmethod('JcAllAnimationsEverywhereTileMapPlacementVisitor', i, jinit_JcAllAnimationsEverywhereTileMapPlacementVisitor, [],
    [do(nv(this, 'JcTileMapPlacementVisitor', jinit_JcTileMapPlacementVisitor, []))]).

    
jmethod('JcAllAnimationsEverywhereTileMapPlacementVisitor', i, jm_visit, [l_lastMap, l_mapData],
    [nop,
        if(any([and(ne(l_lastMap, null), not(inst(l_lastMap, 'JcTiledMap')))]), [ret(sup(this, 'JcTileMapPlacementVisitor', jm_visit, [l_lastMap, l_mapData]))], []),
        local(l_size, alen(l_mapData)),
        local(l_size2, bin(i, sub, alen(idx(l_mapData, 0)), 7)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            for([local(l_index2, 0)], cmp(lt, l_index2, l_size2), [set(l_index2, bin(i, add, l_index2, 7))], [
                set(idx(idx(l_mapData, l_index), l_index2), 1),
                set(idx(idx(l_mapData, l_index), bin(i, add, l_index2, 1)), 17),
                set(idx(idx(l_mapData, l_index), bin(i, add, l_index2, 2)), 33),
                set(idx(idx(l_mapData, l_index), bin(i, add, l_index2, 3)), 49),
                set(idx(idx(l_mapData, l_index), bin(i, add, l_index2, 4)), 65),
                set(idx(idx(l_mapData, l_index), bin(i, add, l_index2, 5)), 81),
                set(idx(idx(l_mapData, l_index), bin(i, add, l_index2, 6)), 97)])])]).

