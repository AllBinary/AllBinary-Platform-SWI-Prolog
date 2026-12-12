% Generated Code Do Not Modify

jclass('JcRaceTrackFrictionProperties', 'JObject', [], [f_ROAD_FRICTION_NOMINATOR = 0, f_GROUND_FRICTION_NOMINATOR = 0], [], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcRaceTrackFrictionProperties', s, jclinit, [],
    [nop]).

    
jmethod('JcRaceTrackFrictionProperties', s, jnew, [l_roadFriction, l_groundFriction],
    [ret(alloc('JcRaceTrackFrictionProperties', jinit_JcRaceTrackFrictionProperties, [l_roadFriction, l_groundFriction], false))]).

jmethod('JcRaceTrackFrictionProperties', i, jinit_JcRaceTrackFrictionProperties, [l_roadFriction, l_groundFriction],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ROAD_FRICTION_NOMINATOR), bin(i, sub, scall('JcFrictionData', jm_getFrictionDenominator, []), l_roadFriction)),
        set(fld(this, f_GROUND_FRICTION_NOMINATOR), bin(i, sub, scall('JcFrictionData', jm_getFrictionDenominator, []), l_groundFriction))]).

    
jmethod('JcRaceTrackFrictionProperties', i, jm_getRoadFrictionNominator, [],
    [nop,
        ret(fld(this, f_ROAD_FRICTION_NOMINATOR))]).

    
jmethod('JcRaceTrackFrictionProperties', i, jm_getGroundFrictionNominator, [],
    [nop,
        ret(fld(this, f_GROUND_FRICTION_NOMINATOR))]).

