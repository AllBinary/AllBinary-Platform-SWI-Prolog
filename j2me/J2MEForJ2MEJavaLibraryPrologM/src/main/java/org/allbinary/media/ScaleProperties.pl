% Generated Code Do Not Modify

jclass('JcScaleProperties', 'JObject', [], [f_scaleX = 0.0, f_scaleY = 0.0, f_scaleWidth = 0, f_scaleHeight = 0, f_shouldScale = false], ['instance' = null], 'org.allbinary.media', class).

jmethod('JcScaleProperties', s, jclinit, [],
    [nop,
        set(sf('JcScaleProperties', 'instance'), new('JcScaleProperties', []))]).

jmethod('JcScaleProperties', s, jnew, [],
    [ret(alloc('JcScaleProperties', jinit_JcScaleProperties, [], false))]).

jmethod('JcScaleProperties', i, jinit_JcScaleProperties, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_scaleX), 1.0),
        set(fld(this, f_scaleY), 1.0)]).

    
jmethod('JcScaleProperties', i, jm_toString, [],
    [nop,
        ret(send(send(send(send(send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_COLON_SEP)]), jm_appendboolean, [fld(this, f_shouldScale)]), jm_append, ["scaleX: "]), jm_appendfloat, [fld(this, f_scaleX)]), jm_append, ["scaleY: "]), jm_appendfloat, [fld(this, f_scaleY)]), jm_append, ["scaleWidth: "]), jm_appendint, [fld(this, f_scaleWidth)]), jm_append, ["scaleHeight: "]), jm_appendint, [fld(this, f_scaleHeight)]), jm_toString, []))]).

