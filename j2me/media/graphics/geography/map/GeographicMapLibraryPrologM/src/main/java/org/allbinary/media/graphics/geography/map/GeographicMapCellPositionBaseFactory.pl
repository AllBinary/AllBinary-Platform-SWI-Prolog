% Generated Code Do Not Modify

jclass('JcGeographicMapCellPositionBaseFactory', 'JObject', [], [], [], 'org.allbinary.media.graphics.geography.map', class).

jmethod('JcGeographicMapCellPositionBaseFactory', s, jclinit, [],
    [nop]).

jmethod('JcGeographicMapCellPositionBaseFactory', s, jnew, [],
    [ret(alloc('JcGeographicMapCellPositionBaseFactory', jinit_JcGeographicMapCellPositionBaseFactory, [], false))]).

jmethod('JcGeographicMapCellPositionBaseFactory', i, jinit_JcGeographicMapCellPositionBaseFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcGeographicMapCellPositionBaseFactory', i, jm_getInstance, [l_geographicMapInterface],
    [nop,
        ret(new('JcBasicGeographicMapCellPositionFactory', [l_geographicMapInterface]))]).

