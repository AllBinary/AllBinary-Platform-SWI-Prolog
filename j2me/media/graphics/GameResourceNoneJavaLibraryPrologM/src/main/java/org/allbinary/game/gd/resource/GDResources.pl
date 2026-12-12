% Generated Code Do Not Modify

jclass('JcGDResources', 'JObject', [], [f_resourceStringArray = null, f_currentLayoutRequiredTotal = 0], ['instance' = null], 'org.allbinary.game.gd.resource', class).

jmethod('JcGDResources', s, jclinit, [],
    [nop,
        set(sf('JcGDResources', 'instance'), new('JcGDResources', []))]).

jmethod('JcGDResources', s, jnew, [],
    [ret(alloc('JcGDResources', jinit_JcGDResources, [], false))]).

jmethod('JcGDResources', i, jinit_JcGDResources, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_resourceStringArray), arr([]))]).

    
jmethod('JcGDResources', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGDResources', 'instance'))]).

