% Generated Code Do Not Modify

jclass('JcColorFillPaintableFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.paint', class).

jmethod('JcColorFillPaintableFactory', s, jclinit, [],
    [nop,
        set(sf('JcColorFillPaintableFactory', 'instance'), new('JcColorFillPaintableFactory', []))]).

jmethod('JcColorFillPaintableFactory', s, jnew, [],
    [ret(alloc('JcColorFillPaintableFactory', jinit_JcColorFillPaintableFactory, [], false))]).

jmethod('JcColorFillPaintableFactory', i, jinit_JcColorFillPaintableFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcColorFillPaintableFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcColorFillPaintableFactory', 'instance'))]).

    
jmethod('JcColorFillPaintableFactory', i, jm_getInstance, [l_basicColor, l_forThreedCanvas],
    [nop,
        local(l_operatingSystem, send(scall('JcOperatingSystemFactory', jm_getInstance, []), jm_getOperatingSystemInstance, [])),
        if(send(l_operatingSystem, jm_isOverScan, []), [
            ret(new('JcOverScanColorFillPaintable', [l_basicColor]))], [
            ret(new('JcColorFillPaintable', [l_basicColor]))])]).

