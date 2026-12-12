% Generated Code Do Not Modify

jclass('JcBasicTopViewGeographicMapStrings', 'JObject', [], [f_DEFAULT = null, f_OTHER = null, f_WALL = null, f_OFF_MAP = null, f_FLOOR = null, f_DOOR = null, f_STAIRS_UP = null, f_STAIRS_DOWN = null], ['instance' = null], 'org.allbinary.media.graphics.geography.map.topview', class).

jmethod('JcBasicTopViewGeographicMapStrings', s, jclinit, [],
    [nop,
        set(sf('JcBasicTopViewGeographicMapStrings', 'instance'), new('JcBasicTopViewGeographicMapStrings', []))]).

jmethod('JcBasicTopViewGeographicMapStrings', s, jnew, [],
    [ret(alloc('JcBasicTopViewGeographicMapStrings', jinit_JcBasicTopViewGeographicMapStrings, [], false))]).

jmethod('JcBasicTopViewGeographicMapStrings', i, jinit_JcBasicTopViewGeographicMapStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_DEFAULT), "Default"),
        set(fld(this, f_OTHER), "Other"),
        set(fld(this, f_WALL), "Wall"),
        set(fld(this, f_OFF_MAP), "OffMap"),
        set(fld(this, f_FLOOR), "Floor"),
        set(fld(this, f_DOOR), "Door"),
        set(fld(this, f_STAIRS_UP), "StairsUp"),
        set(fld(this, f_STAIRS_DOWN), "StairsDown")]).

    
jmethod('JcBasicTopViewGeographicMapStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicTopViewGeographicMapStrings', 'instance'))]).

