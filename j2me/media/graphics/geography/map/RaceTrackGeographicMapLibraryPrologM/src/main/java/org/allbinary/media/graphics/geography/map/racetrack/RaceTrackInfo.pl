% Generated Code Do Not Modify

jclass('JcRaceTrackInfo', 'JObject', [], [f_id = null, f_name = null, f_raceTrackFrictionProperties = null, f_foregroundBasicColor = null, f_backgroundBasicColor = null, f_qualifyTime = 0, f_worstContinuePosition = 0, f_totalLaps = 0], [], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcRaceTrackInfo', s, jclinit, [],
    [nop]).

    
jmethod('JcRaceTrackInfo', s, jnew, [l_id, l_name, l_raceTrackFrictionProperties, l_foregroundBasicColor, l_backgroundBasicColor, l_qualifyTime, l_worstContinuePosition, l_totalLaps],
    [ret(alloc('JcRaceTrackInfo', jinit_JcRaceTrackInfo, [l_id, l_name, l_raceTrackFrictionProperties, l_foregroundBasicColor, l_backgroundBasicColor, l_qualifyTime, l_worstContinuePosition, l_totalLaps], false))]).

jmethod('JcRaceTrackInfo', i, jinit_JcRaceTrackInfo, [l_id, l_name, l_raceTrackFrictionProperties, l_foregroundBasicColor, l_backgroundBasicColor, l_qualifyTime, l_worstContinuePosition, l_totalLaps],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_id), l_id),
        set(fld(this, f_name), l_name),
        set(fld(this, f_raceTrackFrictionProperties), l_raceTrackFrictionProperties),
        set(fld(this, f_backgroundBasicColor), l_backgroundBasicColor),
        set(fld(this, f_foregroundBasicColor), l_foregroundBasicColor),
        set(fld(this, f_qualifyTime), l_qualifyTime),
        set(fld(this, f_worstContinuePosition), l_worstContinuePosition),
        set(fld(this, f_totalLaps), l_totalLaps)]).

    
jmethod('JcRaceTrackInfo', i, jm_getId, [],
    [nop,
        ret(fld(this, f_id))]).

    
jmethod('JcRaceTrackInfo', i, jm_setId, [l_id],
    [nop,
        set(fld(this, f_id), l_id)]).

    
jmethod('JcRaceTrackInfo', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcRaceTrackInfo', i, jm_setName, [l_name],
    [nop,
        set(fld(this, f_name), l_name)]).

    
jmethod('JcRaceTrackInfo', i, jm_getQualifyTime, [],
    [nop,
        ret(fld(this, f_qualifyTime))]).

    
jmethod('JcRaceTrackInfo', i, jm_setQualifyTime, [l_qualifyTime],
    [nop,
        set(fld(this, f_qualifyTime), l_qualifyTime)]).

    
jmethod('JcRaceTrackInfo', i, jm_getWorstContinuePosition, [],
    [nop,
        ret(fld(this, f_worstContinuePosition))]).

    
jmethod('JcRaceTrackInfo', i, jm_setWorstContinuePosition, [l_worstContinuePosition],
    [nop,
        set(fld(this, f_worstContinuePosition), l_worstContinuePosition)]).

    
jmethod('JcRaceTrackInfo', i, jm_getTotalLaps, [],
    [nop,
        ret(fld(this, f_totalLaps))]).

    
jmethod('JcRaceTrackInfo', i, jm_setTotalLaps, [l_totalLaps],
    [nop,
        set(fld(this, f_totalLaps), l_totalLaps)]).

    
jmethod('JcRaceTrackInfo', i, jm_getForegroundBasicColor, [],
    [nop,
        ret(fld(this, f_foregroundBasicColor))]).

    
jmethod('JcRaceTrackInfo', i, jm_setForegroundBasicColor, [l_foregroundBasicColor],
    [nop,
        set(fld(this, f_foregroundBasicColor), l_foregroundBasicColor)]).

    
jmethod('JcRaceTrackInfo', i, jm_getBackgroundBasicColor, [],
    [nop,
        ret(fld(this, f_backgroundBasicColor))]).

    
jmethod('JcRaceTrackInfo', i, jm_setBackgroundBasicColor, [l_backgroundBasicColor],
    [nop,
        set(fld(this, f_backgroundBasicColor), l_backgroundBasicColor)]).

    
jmethod('JcRaceTrackInfo', i, jm_getRaceTrackFrictionProperties, [],
    [nop,
        ret(fld(this, f_raceTrackFrictionProperties))]).

    
jmethod('JcRaceTrackInfo', i, jm_setRaceTrackFrictionProperties, [l_raceTrackFrictionProperties],
    [nop,
        set(fld(this, f_raceTrackFrictionProperties), l_raceTrackFrictionProperties)]).

