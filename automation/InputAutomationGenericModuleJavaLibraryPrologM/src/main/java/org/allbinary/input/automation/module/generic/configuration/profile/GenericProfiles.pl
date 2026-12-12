% Generated Code Do Not Modify

jclass('JcGenericProfiles', 'JObject', ['JcDomNodeInterface', 'JcDomDocumentMappingInterface'], [f_logUtil = null, f_hashMap = null, f_profilesDefaultListModelHelper = null, f_fileName = null], ['DEFAULT_PROFILES_PATH' = null, 'DEFAULT_PROFILE_ACTIONS_PATH' = null, 'DEFAULT_FILE' = null], 'org.allbinary.input.automation.module.generic.configuration.profile', class).

jmethod('JcGenericProfiles', s, jclinit, [],
    [nop,
        set(sf('JcGenericProfiles', 'DEFAULT_PROFILES_PATH'), "./modules/configs/profiles/"),
        set(sf('JcGenericProfiles', 'DEFAULT_PROFILE_ACTIONS_PATH'), cat(str(sf('JcGenericProfiles', 'DEFAULT_PROFILES_PATH')), str("actions/"))),
        set(sf('JcGenericProfiles', 'DEFAULT_FILE'), cat(str(sf('JcGenericProfiles', 'DEFAULT_PROFILES_PATH')), str("profiles.xml")))]).

    
jmethod('JcGenericProfiles', s, jnew, [l_fileName],
    [ret(alloc('JcGenericProfiles', jinit_JcGenericProfiles, [l_fileName], false))]).

jmethod('JcGenericProfiles', i, jinit_JcGenericProfiles, [l_fileName],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_fileName), l_fileName),
        set(fld(this, f_profilesDefaultListModelHelper), new('JcDefaultListModelHelper', [])),
        set(fld(this, f_hashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        if(send(new('JcFile', [l_fileName]), jm_isFile, []), [
            local(l_bytes, newarr([100000], 0)),
            local(l_idFile, new('JcFileInputStream', [l_fileName])),
            local(l_length, send(l_idFile, jm_read, [l_bytes])),
            local(l_data, rt(newString, [l_bytes])),
            local(l_endIndex, sendh(l_data, jm_lastIndexOf, [62], ['C'])),
            local(l_document, scall('JcDomDocumentHelper', jm_create, [send(l_data, jm_substring, [0, bin(i, add, l_endIndex, 1)])])),
            local(l_nodeList, send(l_document, jm_getElementsByTagName, [sf('JcGenericProfilesData', 'NAME')])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Number Of Profiles Specified: "), str(send(l_nodeList, jm_getLength, []))), this, "Contructor"])),
            if(ne(l_nodeList, null), [
                do(send(this, jm_initProfiles, [send(l_nodeList, jm_item, [0])]))], [
                throw(new('JcException', [cat(str(sf('JcGenericProfileActionData', 'NAME')), str(" Name Node Node Children"))]))]),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str("Loaded: "), str(send(fld(this, f_hashMap), jm_size, [])))), str(" Configuration Profile Actions")), this, "Contructor"]))], [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("No Generic Profile: "), str(l_fileName)), this, "Contructor"]))]),
        do(send(send(this, jm_getDefaultListModelHelper, []), jm_initDefaultModelList, []))]).

    
jmethod('JcGenericProfiles', i, jm_initProfiles, [l_node],
    [nop,
        local(l_nodeList, send(l_node, jm_getChildNodes, [])),
        for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
            local(l_profileNameNode, send(l_nodeList, jm_item, [l_index])),
            if(eq(send(send(l_profileNameNode, jm_getNodeName, []), jm_compareTo, [sf('JcGenericProfileData', 'NAME')]), 0), [
                local(l_genericProfile, new('JcGenericProfile', [l_profileNameNode])),
                do(send(fld(this, f_hashMap), jm_put, [send(l_genericProfile, jm_getName, []), l_genericProfile])),
                do(send(send(this, jm_getDefaultListModelHelper, []), jm_add, [send(l_genericProfile, jm_getName, [])]))], [])])]).

    
jmethod('JcGenericProfiles', i, jm_getDefaultListModelHelper, [],
    [nop,
        ret(fld(this, f_profilesDefaultListModelHelper))]).

    
jmethod('JcGenericProfiles', i, jm_get, [l_name],
    [nop,
        local(l_genericProfile, send(fld(this, f_hashMap), jm_get, [l_name])),
        if(eq(l_genericProfile, null), [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str("No Generic Profile Named: "), str(l_name))), str(" availability was: "))), str(fld(this, f_hashMap))), this, fld(l_commonStrings, f_GET)]))], []),
        ret(l_genericProfile)]).

    
jmethod('JcGenericProfiles', i, jm_add, [l_name],
    [nop,
        do(send(fld(this, f_hashMap), jm_put, [l_name, new('JcGenericProfile', [l_name])])),
        do(send(send(this, jm_getDefaultListModelHelper, []), jm_add, [l_name])),
        do(send(send(this, jm_getDefaultListModelHelper, []), jm_initDefaultModelList, [])),
        do(send(this, jm_save, []))]).

    
jmethod('JcGenericProfiles', i, jm_remove, [l_name],
    [nop,
        do(send(fld(this, f_hashMap), jm_remove, [l_name])),
        do(send(send(this, jm_getDefaultListModelHelper, []), jm_remove, [l_name])),
        do(send(send(this, jm_getDefaultListModelHelper, []), jm_initDefaultModelList, [])),
        do(send(this, jm_save, []))]).

    
jmethod('JcGenericProfiles', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(l_document, jm_createElement, [sf('JcGenericProfilesData', 'NAME')])),
        local(l_set, send(fld(this, f_hashMap), jm_keySet, [])),
        local(l_nameArray, send(l_set, jm_toArray, [])),
        local(l_size, alen(l_nameArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_genericProfile, send(fld(this, f_hashMap), jm_get, [idx(l_nameArray, l_index)])),
            do(send(l_node, jm_appendChild, [send(l_genericProfile, jm_toXmlNode, [l_document])]))]),
        ret(l_node)]).

    
jmethod('JcGenericProfiles', i, jm_toXmlDoc, [],
    [nop,
        local(l_document, scall('JcDomDocumentHelper', jm_create, [])),
        local(l_node, send(this, jm_toXmlNode, [l_document])),
        do(send(l_document, jm_appendChild, [l_node])),
        ret(l_document)]).

    
jmethod('JcGenericProfiles', i, jm_save, [],
    [nop,
        local(l_idFile, new('JcFileOutputStream', [fld(this, f_fileName)])),
        local(l_idOutData, new('JcDataOutputStream', [l_idFile])),
        local(l_documentString, scall('JcXmlDocumentHelper', jm_toString, [send(this, jm_toXmlDoc, [])])),
        do(send(l_idOutData, jm_writeBytes, [l_documentString]))]).

