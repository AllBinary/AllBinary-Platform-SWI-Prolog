% Generated Code Do Not Modify

jclass('JcPickedUpLayerTypeFactory', 'JObject', [], [f_NONE = null, f_BEAM = null, f_MINE = null, f_PROJECTILE = null, f_ENHANCEMENT = null, f_MORPH = null, f_PART = null, f_HEAL = null, f_LIFE = null, f_POINTS = null], ['instance' = null], 'org.allbinary.game.layer.pickup', class).

jmethod('JcPickedUpLayerTypeFactory', s, jclinit, [],
    [nop,
        set(sf('JcPickedUpLayerTypeFactory', 'instance'), new('JcPickedUpLayerTypeFactory', []))]).

jmethod('JcPickedUpLayerTypeFactory', s, jnew, [],
    [ret(alloc('JcPickedUpLayerTypeFactory', jinit_JcPickedUpLayerTypeFactory, [], false))]).

jmethod('JcPickedUpLayerTypeFactory', i, jinit_JcPickedUpLayerTypeFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NONE), new('JcPickedUpLayerType', [fld(scall('JcStringUtil', jm_getInstance, []), f_NULL_STRING)])),
        set(fld(this, f_BEAM), new('JcPickedUpLayerType', ["BEAM"])),
        set(fld(this, f_MINE), new('JcPickedUpLayerType', ["MINE"])),
        set(fld(this, f_PROJECTILE), new('JcPickedUpLayerType', ["PROJECTILE"])),
        set(fld(this, f_ENHANCEMENT), new('JcPickedUpLayerType', ["Enhancement"])),
        set(fld(this, f_MORPH), new('JcPickedUpLayerType', ["Morph"])),
        set(fld(this, f_PART), new('JcPickedUpLayerType', ["Part"])),
        set(fld(this, f_HEAL), new('JcPickedUpLayerType', ["Heal"])),
        set(fld(this, f_LIFE), new('JcPickedUpLayerType', ["Life"])),
        set(fld(this, f_POINTS), new('JcPickedUpLayerType', ["Points"]))]).

    
jmethod('JcPickedUpLayerTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPickedUpLayerTypeFactory', 'instance'))]).

