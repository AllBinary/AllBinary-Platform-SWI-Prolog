% Generated Code Do Not Modify

jclass('JcIndexedAnimationToImageArrayUtil', 'JObject', [], [], [], 'org.allbinary.image', class).

jmethod('JcIndexedAnimationToImageArrayUtil', s, jclinit, [],
    [nop]).

jmethod('JcIndexedAnimationToImageArrayUtil', s, jnew, [],
    [ret(alloc('JcIndexedAnimationToImageArrayUtil', jinit_JcIndexedAnimationToImageArrayUtil, [], false))]).

jmethod('JcIndexedAnimationToImageArrayUtil', i, jinit_JcIndexedAnimationToImageArrayUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcIndexedAnimationToImageArrayUtil', s, jm_getInstance, [l_width, l_height, l_sequentialAnimationInterface],
    [nop,
        local(l_size, send(l_sequentialAnimationInterface, jm_getAnimationSize, [])),
        local(l_imageArray, newarr([l_size], null)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(l_sequentialAnimationInterface, jm_setFrame, [l_index])),
            set(idx(l_imageArray, l_index), send(scall('JcAnimationFrameToImageUtil', jm_getInstance, []), jm_getInstanceWH, [l_width, l_height, l_sequentialAnimationInterface]))]),
        ret(l_imageArray)]).

