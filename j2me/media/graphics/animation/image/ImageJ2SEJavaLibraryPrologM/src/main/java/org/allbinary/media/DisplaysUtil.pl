% Generated Code Do Not Modify

jclass('JcDisplaysUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.media', class).

jmethod('JcDisplaysUtil', s, jclinit, [],
    [nop,
        set(sf('JcDisplaysUtil', 'instance'), new('JcDisplaysUtil', []))]).

jmethod('JcDisplaysUtil', s, jnew, [],
    [ret(alloc('JcDisplaysUtil', jinit_JcDisplaysUtil, [], false))]).

jmethod('JcDisplaysUtil', i, jinit_JcDisplaysUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDisplaysUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDisplaysUtil', 'instance'))]).

    
jmethod('JcDisplaysUtil', i, jm_getPrimaryScreenSize, [],
    [nop,
        local(l_dimension, send(scall('JcToolkit', jm_getDefaultToolkit, []), jm_getScreenSize, [])),
        ret(new('JcRectangle', [fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO), fld(l_dimension, f_width), fld(l_dimension, f_height)]))]).

    
jmethod('JcDisplaysUtil', i, jm_getScreenSizesAsRectangleArray, [],
    [nop,
        local(l_graphicsEnvironment, scall('JcGraphicsEnvironment', jm_getLocalGraphicsEnvironment, [])),
        local(l_graphicsDeviceArray, send(l_graphicsEnvironment, jm_getScreenDevices, [])),
        local(l_graphicsDevice, null),
        local(l_displayMode, null),
        local(l_rectangle, null),
        local(l_size, alen(l_graphicsDeviceArray)),
        local(l_rectangleArray, newarr([l_size], null)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_graphicsDevice, idx(l_graphicsDeviceArray, l_index)),
            set(l_displayMode, send(l_graphicsDevice, jm_getDisplayMode, [])),
            set(l_rectangle, new('JcRectangle', [fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO), send(l_displayMode, jm_getWidth, []), send(l_displayMode, jm_getHeight, [])])),
            set(idx(l_rectangleArray, l_index), l_rectangle)]),
        ret(l_rectangleArray)]).

