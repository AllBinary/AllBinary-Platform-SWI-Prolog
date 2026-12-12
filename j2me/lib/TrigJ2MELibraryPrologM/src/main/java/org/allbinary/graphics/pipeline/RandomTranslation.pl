% Generated Code Do Not Modify

jclass('JcRandomTranslation', 'JObject', [], [], [], 'org.allbinary.graphics.pipeline', class).

jmethod('JcRandomTranslation', s, jclinit, [],
    [nop]).

jmethod('JcRandomTranslation', s, jnew, [],
    [ret(alloc('JcRandomTranslation', jinit_JcRandomTranslation, [], false))]).

jmethod('JcRandomTranslation', i, jinit_JcRandomTranslation, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcRandomTranslation', s, jm_getInstance, [l_vector, l_howMuch],
    [nop,
        local(l_myRandomFactory, scall('JcMyRandomFactory', jm_getInstance, [])),
        local(l_x, neg(i, send(l_myRandomFactory, jm_getNextInt, [l_howMuch]))),
        local(l_y, send(l_myRandomFactory, jm_getNextInt, [l_howMuch])),
        local(l_graphicsPipe, new('JcBasicGraphicsPipeline', [l_vector])),
        do(send(l_graphicsPipe, jm_createMatrix, [])),
        do(send(l_graphicsPipe, jm_translate, [l_x, l_y])),
        ret(send(l_graphicsPipe, jm_getMatrix, []))]).

