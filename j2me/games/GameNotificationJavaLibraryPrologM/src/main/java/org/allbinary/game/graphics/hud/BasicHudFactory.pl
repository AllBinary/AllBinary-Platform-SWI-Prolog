% Generated Code Do Not Modify

jclass('JcBasicHudFactory', 'JObject', [], [f_DIRECTION_EXCEPTION = null, f_VERTICAL = 0, f_HORIZONTAL = 0, f_BOTTOMLEFT = 0, f_BOTTOMRIGHT = 0, f_TOPLEFT = 0, f_TOPRIGHT = 0, f_BOTTOMCENTER = 0, f_TOPCENTER = 0, f_ABSOLUTE = 0], ['instance' = null], 'org.allbinary.game.graphics.hud', class).

jmethod('JcBasicHudFactory', s, jclinit, [],
    [nop,
        set(sf('JcBasicHudFactory', 'instance'), new('JcBasicHudFactory', []))]).

    
jmethod('JcBasicHudFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicHudFactory', 'instance'))]).

    
jmethod('JcBasicHudFactory', s, jnew, [],
    [ret(alloc('JcBasicHudFactory', jinit_JcBasicHudFactory, [], false))]).

jmethod('JcBasicHudFactory', i, jinit_JcBasicHudFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_DIRECTION_EXCEPTION), "Only Horizontal Direction is Allowed Currently"),
        set(fld(this, f_VERTICAL), 0),
        set(fld(this, f_HORIZONTAL), 1),
        set(fld(this, f_BOTTOMLEFT), 0),
        set(fld(this, f_BOTTOMRIGHT), 1),
        set(fld(this, f_TOPLEFT), 2),
        set(fld(this, f_TOPRIGHT), 3),
        set(fld(this, f_BOTTOMCENTER), 4),
        set(fld(this, f_TOPCENTER), 5),
        set(fld(this, f_ABSOLUTE), 6)]).

