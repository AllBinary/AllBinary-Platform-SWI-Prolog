% Generated Code Do Not Modify

jclass('JcGraphicsFeatureFactory', 'JObject', [], [f_NONE = null, f_TRANSPARENT_IMAGE_CREATION = null, f_IMAGE_GRAPHICS = null, f_IMAGE_ROTATION_ON_THE_FLY = null, f_IMAGE_TO_ARRAY_GRAPHICS = null, f_SPRITE_QUARTER_ROTATION_GRAPHICS = null, f_SPRITE_FULL_GRAPHICS = null, f_VECTOR_GRAPHICS = null, f_VECTOR_TO_IMAGE_GRAPHICS = null], ['instance' = null], 'org.allbinary.game.configuration.feature', class).

jmethod('JcGraphicsFeatureFactory', s, jclinit, [],
    [nop,
        set(sf('JcGraphicsFeatureFactory', 'instance'), new('JcGraphicsFeatureFactory', []))]).

    
jmethod('JcGraphicsFeatureFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGraphicsFeatureFactory', 'instance'))]).

    
jmethod('JcGraphicsFeatureFactory', s, jnew, [],
    [ret(alloc('JcGraphicsFeatureFactory', jinit_JcGraphicsFeatureFactory, [], false))]).

jmethod('JcGraphicsFeatureFactory', i, jinit_JcGraphicsFeatureFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NONE), new('JcGraphicsFeature', [fld(scall('JcStringUtil', jm_getInstance, []), f_NULL_STRING)])),
        set(fld(this, f_TRANSPARENT_IMAGE_CREATION), new('JcGraphicsFeature', ["Transparent Image Creation"])),
        set(fld(this, f_IMAGE_GRAPHICS), new('JcGraphicsFeature', ["Image Graphics"])),
        set(fld(this, f_IMAGE_ROTATION_ON_THE_FLY), new('JcGraphicsFeature', ["Image Rotated On The Fly"])),
        set(fld(this, f_IMAGE_TO_ARRAY_GRAPHICS), new('JcGraphicsFeature', ["Image To Array Graphics"])),
        set(fld(this, f_SPRITE_QUARTER_ROTATION_GRAPHICS), new('JcGraphicsFeature', ["Sprite Quarter Rotation Graphics"])),
        set(fld(this, f_SPRITE_FULL_GRAPHICS), new('JcGraphicsFeature', ["Sprite Full Rotation Graphics"])),
        set(fld(this, f_VECTOR_GRAPHICS), new('JcGraphicsFeature', ["BasicArrayList Graphics"])),
        set(fld(this, f_VECTOR_TO_IMAGE_GRAPHICS), new('JcGraphicsFeature', ["BasicArrayList To Image Graphics"]))]).

