% Generated Code Do Not Modify

jclass('JcAllAnalogControllerVisitor', 'JcAnalogControllerVisitor', [], [], [], 'org.allbinary.android.input.motion', class).

jmethod('JcAllAnalogControllerVisitor', s, jclinit, [],
    [nop,
        do(scall('JcAnalogControllerVisitor', jclinit, []))]).

jmethod('JcAllAnalogControllerVisitor', s, jnew, [],
    [ret(alloc('JcAllAnalogControllerVisitor', jinit_JcAllAnalogControllerVisitor, [], false))]).

jmethod('JcAllAnalogControllerVisitor', i, jinit_JcAllAnalogControllerVisitor, [],
    [do(nv(this, 'JcAnalogControllerVisitor', jinit_JcAnalogControllerVisitor, []))]).

    
jmethod('JcAllAnalogControllerVisitor', i, jm_process, [l_allbinaryLayerManager, l_analogLocationInputProcessor],
    [nop,
        if(any([and(ne(l_allbinaryLayerManager, null), not(inst(l_allbinaryLayerManager, 'JcAllBinaryLayerManager'))), and(ne(l_analogLocationInputProcessor, null), not(inst(l_analogLocationInputProcessor, 'JcAnalogLocationInputProcessor')))]), [ret(sup(this, 'JcAnalogControllerVisitor', jm_process, [l_allbinaryLayerManager, l_analogLocationInputProcessor]))], []),
        local(l_analogLocationInputList, send(scall('JcAnalogLocationInputFactory', jm_getInstance, []), jm_getList, [])),
        local(l_analogLocationInput, null),
        for([local(l_index, bin(i, sub, send(l_analogLocationInputList, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_analogLocationInput, send(l_analogLocationInputList, jm_get, [l_index])),
            do(send(l_analogLocationInputProcessor, jm_process, [l_allbinaryLayerManager, l_analogLocationInput]))])]).

