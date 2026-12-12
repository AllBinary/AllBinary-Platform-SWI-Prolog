% Generated Code Do Not Modify

jclass('JcRTSGameStrings', 'JObject', [], [f_DRAG_TO_SPOT = null, f_NOT_YOURS = null, f_NEW_UNIT = null, f_NEW_WAYPOINT = null, f_BUILDING = null, f_UPGRADE = null, f_DOWNGRADE = null, f_NO_MONEY = null, f_SPOT_TAKEN = null, f_BUILDING_COLLISION = null, f_STRUCTURE_TO_CLOSE = null, f_MAP_EDGE = null, f_ROAD_COLLISION = null, f_SELECT_BUILD_SPOT = null, f_BUILD_ON_PATH = null, f_DRAGGABLE = null], ['instance' = null], 'org.allbinary.game.layer', class).

jmethod('JcRTSGameStrings', s, jclinit, [],
    [nop,
        set(sf('JcRTSGameStrings', 'instance'), new('JcRTSGameStrings', []))]).

jmethod('JcRTSGameStrings', s, jnew, [],
    [ret(alloc('JcRTSGameStrings', jinit_JcRTSGameStrings, [], false))]).

jmethod('JcRTSGameStrings', i, jinit_JcRTSGameStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_DRAG_TO_SPOT), "Please Drag"),
        set(fld(this, f_NOT_YOURS), "Not Yours"),
        set(fld(this, f_NEW_UNIT), "New Unit"),
        set(fld(this, f_NEW_WAYPOINT), "New Waypoint"),
        set(fld(this, f_BUILDING), "Building"),
        set(fld(this, f_UPGRADE), "Upgrading"),
        set(fld(this, f_DOWNGRADE), "Downgrading"),
        set(fld(this, f_NO_MONEY), "Not Enough Money"),
        set(fld(this, f_SPOT_TAKEN), "Spot Taken"),
        set(fld(this, f_BUILDING_COLLISION), "Building Collision"),
        set(fld(this, f_STRUCTURE_TO_CLOSE), "Building To Close"),
        set(fld(this, f_MAP_EDGE), "Map Edge"),
        set(fld(this, f_ROAD_COLLISION), "Road Collision"),
        set(fld(this, f_SELECT_BUILD_SPOT), "Select Build Spot"),
        set(fld(this, f_BUILD_ON_PATH), "Not On Path"),
        set(fld(this, f_DRAGGABLE), "Draggable")]).

    
jmethod('JcRTSGameStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRTSGameStrings', 'instance'))]).

