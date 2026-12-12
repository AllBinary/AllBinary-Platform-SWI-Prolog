% Generated Code Do Not Modify

jclass('JcFinalPositionRaceTrackFactory', 'JObject', [], [], ['FIRST_POSITION' = 0, 'index' = 0], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcFinalPositionRaceTrackFactory', s, jclinit, [],
    [nop,
        set(sf('JcFinalPositionRaceTrackFactory', 'FIRST_POSITION'), 1),
        set(sf('JcFinalPositionRaceTrackFactory', 'index'), sf('JcFinalPositionRaceTrackFactory', 'FIRST_POSITION'))]).

    
jmethod('JcFinalPositionRaceTrackFactory', s, jnew, [],
    [ret(alloc('JcFinalPositionRaceTrackFactory', jinit_JcFinalPositionRaceTrackFactory, [], false))]).

jmethod('JcFinalPositionRaceTrackFactory', i, jinit_JcFinalPositionRaceTrackFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcFinalPositionRaceTrackFactory', s, jm_getInstance, [],
    [nop,
        ret(post(sf('JcFinalPositionRaceTrackFactory', 'index'), i, 1))]).

    
jmethod('JcFinalPositionRaceTrackFactory', s, jm_reset, [],
    [nop,
        set(sf('JcFinalPositionRaceTrackFactory', 'index'), sf('JcFinalPositionRaceTrackFactory', 'FIRST_POSITION'))]).

