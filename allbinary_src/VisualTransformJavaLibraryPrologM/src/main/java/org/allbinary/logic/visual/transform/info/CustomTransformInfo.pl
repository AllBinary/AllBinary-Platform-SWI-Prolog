% Generated Code Do Not Modify

jclass('JcCustomTransformInfo', 'JcTransformInfo', ['JcTransformInfoInterface'], [], [], 'org.allbinary.logic.visual.transform.info', class).

jmethod('JcCustomTransformInfo', s, jclinit, [],
    [nop,
        do(scall('JcTransformInfo', jclinit, []))]).

    
jmethod('JcCustomTransformInfo', s, jnew, [l_outputTypeName, l_inputOutputTypeName, l_inputOutputTypeFile, l_name, l_objectFileName, l_objectConfigFileName, l_templateFileName, l_dataFileName],
    [ret(alloc('JcCustomTransformInfo', jinit_JcCustomTransformInfo, [l_outputTypeName, l_inputOutputTypeName, l_inputOutputTypeFile, l_name, l_objectFileName, l_objectConfigFileName, l_templateFileName, l_dataFileName], false))]).

jmethod('JcCustomTransformInfo', i, jinit_JcCustomTransformInfo, [l_outputTypeName, l_inputOutputTypeName, l_inputOutputTypeFile, l_name, l_objectFileName, l_objectConfigFileName, l_templateFileName, l_dataFileName],
    [nop,
        do(nv(this, 'JcTransformInfo', jinit_JcTransformInfo, []))]).

