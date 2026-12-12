% Generated Code Do Not Modify

jclass('JcGeologicalGeographicMapCellPositionFactoryInitVisitor', 'JObject', ['JcGeographicMapCellPositionFactoryInitVisitorInterface'], [], [], 'org.allbinary.game.layer.geological.resources', class).

jmethod('JcGeologicalGeographicMapCellPositionFactoryInitVisitor', s, jclinit, [],
    [nop]).

jmethod('JcGeologicalGeographicMapCellPositionFactoryInitVisitor', s, jnew, [],
    [ret(alloc('JcGeologicalGeographicMapCellPositionFactoryInitVisitor', jinit_JcGeologicalGeographicMapCellPositionFactoryInitVisitor, [], false))]).

jmethod('JcGeologicalGeographicMapCellPositionFactoryInitVisitor', i, jinit_JcGeologicalGeographicMapCellPositionFactoryInitVisitor, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcGeologicalGeographicMapCellPositionFactoryInitVisitor', i, jm_visit, [l_tiledLayer, l_cellPosition],
    [nop,
        local(l_geologicalGeographicMapCellPosition, l_cellPosition),
        do(send(send(l_geologicalGeographicMapCellPosition, jm_getGeologicalResource, []), jm_init, []))]).

