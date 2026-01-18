/// TESTING functionality for costumes ("visibility groups")
/// 
/// 

/// @func set_costume()
/// @desc Sets the model's costume to the given costume
/// 
function set_costume(_smf_model, _costume="") {
    // Set all to visible if no costume name is provided
    if (_costume == "") {
        for(var i = 0;i < array_length(_smf_model.vis);i++) {
            _smf_model.vis[i] = true;
        }
        return;
    }
    
    // Set all to invisible
    for(var i = 0;i < array_length(_smf_model.vis);i++) {
        _smf_model.vis[i] = false;
    }
    
    // Set all models of the given costume visible
    var _costume_indices = _smf_model.costumes[? _costume];
    for(var i = 0;i < array_length(_costume_indices);i++) {
        var _index = _costume_indices[i];
        _smf_model.vis[_index] = true;
    }
}

/// @func add_costume(smf_model, costume_file, costume_name)
/// @desc Adds a costume from the given SMF file to the given model
/// 
/// @param {struct} _smf_model The model to add the costume to
/// @param {string} _costume_smf_file Path to the SMF file containing the costume
/// @param {string} _costume_name The costume name as defined in the costume SMF file
/// 
/// NOTE: New models are added to SMF model and assigned as indices belonging to the new costume.
///       Contrary 
/// 
/// IMPORTANT: The rig in the costume SMF file must be identical to that of the model!
///            (this is not checked in the code at the moment)
/// 
function add_costume(_smf_model, _costume_smf_file, _costume_name="") {
    // Load the model containing the costume
    var _costume_model = smf_model_load(_costume_smf_file);
    
    // TODO Is this model of a format that supports costumes?
    // (otherwise, just add all models?)
    
    // Early out if costume cannot be found
    if (!ds_map_exists(_costume_model.costumes, _costume_name)) {
        smf_model_destroy(_costume_model, true);
        return;
    }
    
    // TODO Handle possible duplicate name
    
    
    // Copy model data from the costume model to the SMF model
    var _num_original_models = array_length(_smf_model.vBuff);
    var _costume_indices = _costume_model.costumes[? _costume_name];
    var _num_costume_models = array_length(_costume_indices);
    var _costume_indices_copy = array_create(_num_costume_models);
    
    for(var i = 0;i < _num_costume_models;i++) {
        var _index = _costume_indices[i];
        var _new_index = _num_original_models + _index;
        var _buff = _costume_model.mBuff[_index];
        
        // Copy geometry
        var _size = buffer_get_size(_buff);
        var _mbuff = buffer_create(_size, buffer_fixed, 1);
        buffer_copy(_buff, 0, _size, _mbuff, 0);
        var _vbuff = vertex_create_buffer_from_buffer(_mbuff, global.mBuffFormat);
        vertex_freeze(_vbuff);
         
        // Assign to the model's variables
        _smf_model.mBuff[_new_index] = _mbuff;
        _smf_model.vBuff[_new_index] = _vbuff;
        _smf_model.vis[_new_index] = false;
        _smf_model.texPack[_new_index] = -1;
        
        // Copy offset indices
        _costume_indices_copy[i] = _new_index;
    }
    _smf_model.costumes[? _costume_name] = _costume_indices_copy;
    
    // Free the temporary model
    smf_model_destroy(_costume_model, true);
}

/// @func remove_costume()
/// @desc Removes the costume with the given name from the given model.
///       Also removes all models used by the costume (if not shared with other costumes).
/// 
/// @param {struct} _smf_model The model from which to remove the costume
/// @param {string} _costume_name The name of the costume to remove
/// 
function remove_costume(_smf_model, _costume_name) {
    
}