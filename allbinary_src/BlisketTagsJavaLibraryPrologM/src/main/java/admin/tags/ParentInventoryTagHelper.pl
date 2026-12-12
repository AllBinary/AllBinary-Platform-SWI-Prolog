% Generated Code Do Not Modify

jclass('JcParentInventoryTagHelper', 'JObject', [], [], ['instance' = null], 'admin.tags', class).

jmethod('JcParentInventoryTagHelper', s, jclinit, [],
    [nop,
        set(sf('JcParentInventoryTagHelper', 'instance'), new('JcParentInventoryTagHelper', []))]).

jmethod('JcParentInventoryTagHelper', s, jnew, [],
    [ret(alloc('JcParentInventoryTagHelper', jinit_JcParentInventoryTagHelper, [], false))]).

jmethod('JcParentInventoryTagHelper', i, jinit_JcParentInventoryTagHelper, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcParentInventoryTagHelper', s, jm_getInstance, [],
    [nop,
        ret(sf('JcParentInventoryTagHelper', 'instance'))]).

    
jmethod('JcParentInventoryTagHelper', i, jm_isValid, [l_tagClass, l_parentTag],
    [nop,
        if(eq(l_parentTag, null), [
            throw(new('JcException', ["Must have parent tag."]))], [
            if(not(inst(l_parentTag, 'JcHelperTag')), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Must have at least a "])),
            do(send(l_stringBuffer, jm_append, ["tags.HelperTag"])),
            do(send(l_stringBuffer, jm_append, [" as parent"])),
            do(send(l_stringBuffer, jm_append, ["and not: "])),
            do(send(l_stringBuffer, jm_append, [send(send(l_parentTag, jm_getClass, []), jm_getName, [])])),
            throw(new('JcException', [send(l_stringBuffer, jm_toString, [])]))], [])])]).

