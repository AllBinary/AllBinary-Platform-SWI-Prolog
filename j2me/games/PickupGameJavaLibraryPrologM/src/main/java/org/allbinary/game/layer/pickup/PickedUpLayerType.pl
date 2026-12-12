% Generated Code Do Not Modify

jclass('JcPickedUpLayerType', 'JObject', [], [f_name = null], [], 'org.allbinary.game.layer.pickup', class).

jmethod('JcPickedUpLayerType', s, jclinit, [],
    [nop]).

    
jmethod('JcPickedUpLayerType', s, jnew, [l_name],
    [ret(alloc('JcPickedUpLayerType', jinit_JcPickedUpLayerType, [l_name], false))]).

jmethod('JcPickedUpLayerType', i, jinit_JcPickedUpLayerType, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name)]).

    
jmethod('JcPickedUpLayerType', i, jm_toString, [],
    [nop,
        ret(fld(this, f_name))]).

