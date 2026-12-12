% Generated Code Do Not Modify

jclass('JcImageFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.image', class).

jmethod('JcImageFactory', s, jclinit, [],
    [nop,
        set(sf('JcImageFactory', 'instance'), new('JcImageFactory', []))]).

jmethod('JcImageFactory', s, jnew, [],
    [ret(alloc('JcImageFactory', jinit_JcImageFactory, [], false))]).

jmethod('JcImageFactory', i, jinit_JcImageFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcImageFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageFactory', 'instance'))]).

    
jmethod('JcImageFactory', i, jm_createImageUrl, [l_url],
    [nop,
        ret(scall('JcImage', jm_createImage, [l_url]))]).

    
jmethod('JcImageFactory', i, jm_createImage, [l_caller, l_width, l_height],
    [nop,
        ret(scall('JcImage', jm_createImageWH, [l_width, l_height]))]).

    
jmethod('JcImageFactory', i, jm_createImageFromInputStream, [l_key, l_inputStream],
    [nop,
        local(l_image, scall('JcImage', jm_createImageFromInputStream, [l_inputStream])),
        ret(l_image)]).

    
jmethod('JcImageFactory', i, jm_createImageFromInputStream, [l_inputStream],
    [nop,
        ret(scall('JcImage', jm_createImageFromInputStream, [l_inputStream]))]).

