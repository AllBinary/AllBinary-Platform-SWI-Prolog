% Generated Code Do Not Modify

jclass('JcTransformInfoProperties', 'JObject', [], [f_name = null, f_label = null, f_description = null, f_objectFileName = null, f_objectConfigFileName = null, f_templateFileName = null], [], 'org.allbinary.logic.visual.transform.info', class).

jmethod('JcTransformInfoProperties', s, jclinit, [],
    [nop]).

    
jmethod('JcTransformInfoProperties', s, jnew, [l_name, l_label, l_description, l_objectFileName, l_objectConfigFileName, l_templateFileName],
    [ret(alloc('JcTransformInfoProperties', jinit_JcTransformInfoProperties, [l_name, l_label, l_description, l_objectFileName, l_objectConfigFileName, l_templateFileName], false))]).

jmethod('JcTransformInfoProperties', i, jinit_JcTransformInfoProperties, [l_name, l_label, l_description, l_objectFileName, l_objectConfigFileName, l_templateFileName],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name),
        set(fld(this, f_label), l_label),
        set(fld(this, f_description), l_description),
        set(fld(this, f_objectFileName), l_objectFileName),
        set(fld(this, f_templateFileName), l_templateFileName),
        set(fld(this, f_objectConfigFileName), l_objectConfigFileName)]).

    
jmethod('JcTransformInfoProperties', i, jm_setName, [l_value],
    [nop,
        set(fld(this, f_name), l_value)]).

    
jmethod('JcTransformInfoProperties', i, jm_setDescription, [l_value],
    [nop,
        set(fld(this, f_description), l_value)]).

    
jmethod('JcTransformInfoProperties', i, jm_setViewFile, [l_value],
    [nop,
        set(fld(this, f_objectFileName), l_value)]).

    
jmethod('JcTransformInfoProperties', i, jm_setTemplateFile, [l_value],
    [nop,
        set(fld(this, f_templateFileName), l_value)]).

    
jmethod('JcTransformInfoProperties', i, jm_setObjectConfigFile, [l_value],
    [nop,
        set(fld(this, f_objectConfigFileName), l_value)]).

    
jmethod('JcTransformInfoProperties', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcTransformInfoProperties', i, jm_getLabel, [],
    [nop,
        ret(fld(this, f_label))]).

    
jmethod('JcTransformInfoProperties', i, jm_getDescription, [],
    [nop,
        ret(fld(this, f_description))]).

    
jmethod('JcTransformInfoProperties', i, jm_getViewFile, [],
    [nop,
        ret(fld(this, f_objectFileName))]).

    
jmethod('JcTransformInfoProperties', i, jm_getTemplateFile, [],
    [nop,
        ret(fld(this, f_templateFileName))]).

    
jmethod('JcTransformInfoProperties', i, jm_getObjectConfigFile, [],
    [nop,
        ret(fld(this, f_objectConfigFileName))]).

