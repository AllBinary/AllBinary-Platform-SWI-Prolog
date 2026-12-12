% Generated Code Do Not Modify

jclass('JcWaypointInfoHudPaintableSingleton', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.layer.waypoint', class).

jmethod('JcWaypointInfoHudPaintableSingleton', s, jclinit, [],
    [nop,
        set(sf('JcWaypointInfoHudPaintableSingleton', 'instance'), new('JcWaypointInfoHudPaintable', []))]).

jmethod('JcWaypointInfoHudPaintableSingleton', s, jnew, [],
    [ret(alloc('JcWaypointInfoHudPaintableSingleton', jinit_JcWaypointInfoHudPaintableSingleton, [], false))]).

jmethod('JcWaypointInfoHudPaintableSingleton', i, jinit_JcWaypointInfoHudPaintableSingleton, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcWaypointInfoHudPaintableSingleton', s, jm_getInstance, [],
    [nop,
        ret(sf('JcWaypointInfoHudPaintableSingleton', 'instance'))]).

