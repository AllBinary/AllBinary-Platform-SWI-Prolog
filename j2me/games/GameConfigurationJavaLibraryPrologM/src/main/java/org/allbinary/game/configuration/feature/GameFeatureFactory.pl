% Generated Code Do Not Modify

jclass('JcGameFeatureFactory', 'JObject', [], [f_SOUND = null, f_MUSIC = null, f_SCREEN_SHAKE = null, f_POST_IMAGE_LOADING_MODIFICATION = null, f_HEALTH_BARS = null, f_DAMAGE_FLOATERS = null, f_GAME_INPUT_LAYER_PROCESSOR = null, f_ARTIFICIAL_INTELLEGENCE_PROCESSOR = null, f_COLLIDABLE_INTERFACE_LAYER_PROCESSOR = null, f_TICKABLE_LAYER_PROCESSOR = null, f_CHEATING = null, f_DROPPED_ITEMS = null, f_DROPPED_ITEMS_FROM_DEATH = null, f_TEST_DESTROYED_LAYER_PROCESSOR = null, f_COLLISIONS_WITH_SOURCE = null, f_COLLISIONS_FORCED_TWO_DIMENSIONAL = null], ['instance' = null], 'org.allbinary.game.configuration.feature', class).

jmethod('JcGameFeatureFactory', s, jclinit, [],
    [nop,
        set(sf('JcGameFeatureFactory', 'instance'), new('JcGameFeatureFactory', []))]).

    
jmethod('JcGameFeatureFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameFeatureFactory', 'instance'))]).

    
jmethod('JcGameFeatureFactory', s, jnew, [],
    [ret(alloc('JcGameFeatureFactory', jinit_JcGameFeatureFactory, [], false))]).

jmethod('JcGameFeatureFactory', i, jinit_JcGameFeatureFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_SOUND), new('JcGameFeature', ["Sound"])),
        set(fld(this, f_MUSIC), new('JcGameFeature', ["Music"])),
        set(fld(this, f_SCREEN_SHAKE), new('JcFeature', ["Screen Shake"])),
        set(fld(this, f_POST_IMAGE_LOADING_MODIFICATION), new('JcFeature', ["Post Image Loading Modification (Scaling, Rotation, or Other)"])),
        set(fld(this, f_HEALTH_BARS), new('JcGameFeature', ["Health Bars"])),
        set(fld(this, f_DAMAGE_FLOATERS), new('JcGameFeature', ["Damage Floaters"])),
        set(fld(this, f_GAME_INPUT_LAYER_PROCESSOR), new('JcGameFeature', ["Game Input Layer Processor"])),
        set(fld(this, f_ARTIFICIAL_INTELLEGENCE_PROCESSOR), new('JcGameFeature', ["Artificial Intelligence Layer Processor"])),
        set(fld(this, f_COLLIDABLE_INTERFACE_LAYER_PROCESSOR), new('JcGameFeature', ["Collidable Interface Layer Processor"])),
        set(fld(this, f_TICKABLE_LAYER_PROCESSOR), new('JcGameFeature', ["Tickable Layer Processor"])),
        set(fld(this, f_CHEATING), new('JcGameFeature', ["Cheating"])),
        set(fld(this, f_DROPPED_ITEMS), new('JcGameFeature', ["Drops"])),
        set(fld(this, f_DROPPED_ITEMS_FROM_DEATH), new('JcGameFeature', ["Drops from Dead"])),
        set(fld(this, f_TEST_DESTROYED_LAYER_PROCESSOR), new('JcGameFeature', ["Destroyed Layer Processor"])),
        set(fld(this, f_COLLISIONS_WITH_SOURCE), new('JcGameFeature', ["Allow Collisions With Source"])),
        set(fld(this, f_COLLISIONS_FORCED_TWO_DIMENSIONAL), new('JcGameFeature', ["Collisions Forced Two Dimensional"]))]).

