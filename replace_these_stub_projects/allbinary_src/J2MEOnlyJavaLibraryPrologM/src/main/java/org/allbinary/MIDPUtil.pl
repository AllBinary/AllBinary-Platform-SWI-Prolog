% Generated Code Do Not Modify

jclass('JcMIDPUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary', class).

jmethod('JcMIDPUtil', s, jclinit, [],
    [nop,
        set(sf('JcMIDPUtil', 'instance'), new('JcMIDPUtil', []))]).

jmethod('JcMIDPUtil', s, jnew, [],
    [ret(alloc('JcMIDPUtil', jinit_JcMIDPUtil, [], false))]).

jmethod('JcMIDPUtil', i, jinit_JcMIDPUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMIDPUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMIDPUtil', 'instance'))]).

    
jmethod('JcMIDPUtil', i, jm_createImageWH, [l_width, l_height],
    [nop,
        ret(scall('JcImage', jm_createImageWH, [l_width, l_height]))]).

    
jmethod('JcMIDPUtil', i, jm_createImageFromByteArray, [l_imageData, l_imageOffset, l_imageLength],
    [nop,
        ret(scall('JcImage', jm_createImageFromByteArray, [l_imageData, l_imageOffset, l_imageLength]))]).

    
jmethod('JcMIDPUtil', i, jm_createImageFromInputStream, [l_inputStream],
    [nop,
        ret(scall('JcImage', jm_createImageFromInputStream, [l_inputStream]))]).

    
jmethod('JcMIDPUtil', i, jm_createPlayerFromInputStream, [l_inputStream, l_type],
    [nop,
        ret(scall('JcManager', jm_createPlayerFromInputStream, [l_inputStream, l_type]))]).

    
jmethod('JcMIDPUtil', i, jm_appendItem, [l_form, l_item],
    [nop,
        ret(send(l_form, jm_append, [l_item]))]).

