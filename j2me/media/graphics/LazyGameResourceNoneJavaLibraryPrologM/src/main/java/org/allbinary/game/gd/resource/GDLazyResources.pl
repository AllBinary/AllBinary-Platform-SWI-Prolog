% Generated Code Do Not Modify

jclass('JcGDLazyResources', 'JObject', [], [f_imageResourceWidthArray = null, f_imageResourceHeightArray = null, f_requiredResourcesBeforeLoadingArray = null], ['instance' = null], 'org.allbinary.game.gd.resource', class).

jmethod('JcGDLazyResources', s, jclinit, [],
    [nop,
        set(sf('JcGDLazyResources', 'instance'), new('JcGDLazyResources', []))]).

jmethod('JcGDLazyResources', s, jnew, [],
    [ret(alloc('JcGDLazyResources', jinit_JcGDLazyResources, [], false))]).

jmethod('JcGDLazyResources', i, jinit_JcGDLazyResources, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_imageResourceWidthArray), arr([])),
        set(fld(this, f_imageResourceHeightArray), arr([])),
        set(fld(this, f_requiredResourcesBeforeLoadingArray), arr([]))]).

    
jmethod('JcGDLazyResources', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGDLazyResources', 'instance'))]).

