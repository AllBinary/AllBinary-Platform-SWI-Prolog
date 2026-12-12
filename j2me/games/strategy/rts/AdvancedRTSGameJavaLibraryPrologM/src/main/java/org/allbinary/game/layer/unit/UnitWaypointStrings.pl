% Generated Code Do Not Modify

jclass('JcUnitWaypointStrings', 'JObject', [], [f_PATHING = null, f_WANDERING = null, f_THINKING = null, f_THINKING_ABOUT_TARGET = null, f_TARGET = null, f_KILL = null, f_STOP = null, f_WAYPOINT_DESTROYED_SHORT = null, f_WAYPOINT_DESTROYED = null, f_ALL_VISITED_SHORT = null, f_ALL_VISITED = null, f_ALREADY_THERE_SHORT = null, f_ALREADY_THERE = null, f_NEXT_PATH_NODE = null, f__ALL_VISITED_SHORT = null, f__ALREADY_THERE_SHORT = null, f_VISITED_MOST_OF_THE_PATH = null, f_RETURNING_AS_WAYPOINT_PATH_LIST = null], ['instance' = null], 'org.allbinary.game.layer.unit', class).

jmethod('JcUnitWaypointStrings', s, jclinit, [],
    [nop,
        set(sf('JcUnitWaypointStrings', 'instance'), new('JcUnitWaypointStrings', []))]).

jmethod('JcUnitWaypointStrings', s, jnew, [],
    [ret(alloc('JcUnitWaypointStrings', jinit_JcUnitWaypointStrings, [], false))]).

jmethod('JcUnitWaypointStrings', i, jinit_JcUnitWaypointStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_PATHING), "Pathing"),
        set(fld(this, f_WANDERING), "Order?"),
        set(fld(this, f_THINKING), "Thinking"),
        set(fld(this, f_THINKING_ABOUT_TARGET), "Hmmm"),
        set(fld(this, f_TARGET), "Target"),
        set(fld(this, f_KILL), "Kill!"),
        set(fld(this, f_STOP), "Stop"),
        set(fld(this, f_WAYPOINT_DESTROYED_SHORT), "Uh Oh"),
        set(fld(this, f_WAYPOINT_DESTROYED), "Waypoint Destroyed"),
        set(fld(this, f_ALL_VISITED_SHORT), "Arrived"),
        set(fld(this, f_ALL_VISITED), "All Visited"),
        set(fld(this, f_ALREADY_THERE_SHORT), "Again?"),
        set(fld(this, f_ALREADY_THERE), "Already There"),
        set(fld(this, f_NEXT_PATH_NODE), cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_NEXT)), str(" Path Node"))),
        set(fld(this, f__ALL_VISITED_SHORT), " Arrived"),
        set(fld(this, f__ALREADY_THERE_SHORT), " Again?"),
        set(fld(this, f_VISITED_MOST_OF_THE_PATH), " visited most of the path"),
        set(fld(this, f_RETURNING_AS_WAYPOINT_PATH_LIST), " returning as waypointPathsList was runningWaypointPathList")]).

    
jmethod('JcUnitWaypointStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcUnitWaypointStrings', 'instance'))]).

