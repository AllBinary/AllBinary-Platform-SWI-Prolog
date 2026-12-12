% Generated Code Do Not Modify

jclass('JcSpriteFactory', 'JObject', ['JcSpriteFactoryInterface'], [f_logUtil = null], ['instance' = null], 'org.allbinary.game.layer', class).

jmethod('JcSpriteFactory', s, jclinit, [],
    [nop,
        set(sf('JcSpriteFactory', 'instance'), new('JcSpriteFactory', []))]).

jmethod('JcSpriteFactory', s, jnew, [],
    [ret(alloc('JcSpriteFactory', jinit_JcSpriteFactory, [], false))]).

jmethod('JcSpriteFactory', i, jinit_JcSpriteFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcSpriteFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSpriteFactory', 'instance'))]).

    
jmethod('JcSpriteFactory', i, jm_createSprite, [l_image, l_frameWidth, l_frameHeight],
    [nop,
        ret(new('JcSprite', [l_image, l_frameWidth, l_frameHeight, bin(i, div, send(l_image, jm_getWidth, []), l_frameWidth), bin(i, div, send(l_image, jm_getHeight, []), l_frameHeight)]))]).

