% Generated Code Do Not Modify

jclass('JcBasicGeographicMapFactory', 'JObject', [], [], [], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcBasicGeographicMapFactory', s, jclinit, [],
    [nop]).

jmethod('JcBasicGeographicMapFactory', s, jnew, [],
    [ret(alloc('JcBasicGeographicMapFactory', jinit_JcBasicGeographicMapFactory, [], false))]).

jmethod('JcBasicGeographicMapFactory', i, jinit_JcBasicGeographicMapFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasicGeographicMapFactory', i, jm_getInstance, [l_raceTrackInfo, l_raceTrackData, l_tiledLayerFactoryInterface, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellTypeFactory],
    [nop,
        ret(new('JcBasicGeographicMap', [send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [bin(i, add, bin(i, add, send(send(l_raceTrackInfo, jm_getId, []), jm_intValue, []), 100), 1)]), send(l_raceTrackInfo, jm_getName, []), send(l_raceTrackData, jm_getCellTypeIdToGeographicMapCellTypeArray, []), send(l_tiledLayerFactoryInterface, jm_getMiniInstance, [l_raceTrackData]), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_CLEAR_COLOR), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_CLEAR_COLOR), l_geographicMapCellPositionFactoryInterface, new('JcGeographicMapCellPositionBaseFactory', []), l_geographicMapCellTypeFactory]))]).

