% Generated Code Do Not Modify

jclass('JcRaceTrackGeographicMap', 'JcBaseRaceTrackGeographicMap', [], [f_customMapGenerator = null], [], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcRaceTrackGeographicMap', s, jclinit, [],
    [nop,
        do(scall('JcBaseRaceTrackGeographicMap', jclinit, []))]).

    
jmethod('JcRaceTrackGeographicMap', s, jnew, [l_raceTrackInfo, l_raceTrackData, l_tiledLayerFactoryInterface, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory, l_customMapGeneratorBaseFactory],
    [ret(alloc('JcRaceTrackGeographicMap', jinit_JcRaceTrackGeographicMap, [l_raceTrackInfo, l_raceTrackData, l_tiledLayerFactoryInterface, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory, l_customMapGeneratorBaseFactory], false))]).

jmethod('JcRaceTrackGeographicMap', i, jinit_JcRaceTrackGeographicMap, [l_raceTrackInfo, l_raceTrackData, l_tiledLayerFactoryInterface, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory, l_customMapGeneratorBaseFactory],
    [nop,
        do(nv(this, 'JcBaseRaceTrackGeographicMap', jinit_JcBaseRaceTrackGeographicMap, [l_raceTrackInfo, l_raceTrackData, send(l_tiledLayerFactoryInterface, jm_getInstance, [l_raceTrackInfo, l_raceTrackData]), send(new('JcBasicGeographicMapFactory', []), jm_getInstance, [l_raceTrackInfo, l_raceTrackData, l_tiledLayerFactoryInterface, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellTypeFactory]), l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory])),
        set(fld(this, f_customMapGenerator), send(l_customMapGeneratorBaseFactory, jm_create, [this]))]).

    
jmethod('JcRaceTrackGeographicMap', i, jm_getCustomMapGenerator, [],
    [nop,
        ret(fld(this, f_customMapGenerator))]).

    
jmethod('JcRaceTrackGeographicMap', i, jm_isValid, [l_geographicMapCellPosition],
    [nop,
        local(l_customMapArray, send(fld(this, f_customMapGenerator), jm_getCustomMapArray, [])),
        if(cmp(ge, send(l_geographicMapCellPosition, jm_getColumn, []), alen(idx(l_customMapArray, 0))), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Column: "])),
            do(send(l_stringBuffer, jm_appendint, [send(l_geographicMapCellPosition, jm_getColumn, [])])),
            do(send(l_stringBuffer, jm_append, [" not in: "])),
            do(send(l_stringBuffer, jm_appendint, [alen(idx(l_customMapArray, 0))])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_IS_VALID)])),
            if(eq(send(l_geographicMapCellPosition, jm_getColumn, []), alen(idx(l_customMapArray, 0))), [
                ret(true)], [
                ret(false)])], [
            if(cmp(gt, send(l_geographicMapCellPosition, jm_getRow, []), alen(l_customMapArray)), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Row: "])),
            do(send(l_stringBuffer, jm_appendint, [send(l_geographicMapCellPosition, jm_getRow, [])])),
            do(send(l_stringBuffer, jm_append, [" not in: "])),
            do(send(l_stringBuffer, jm_appendint, [alen(l_customMapArray)])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_IS_VALID)])),
            if(eq(send(l_geographicMapCellPosition, jm_getRow, []), alen(l_customMapArray)), [
                ret(true)], [
                ret(false)])], [])]),
        ret(true)]).

