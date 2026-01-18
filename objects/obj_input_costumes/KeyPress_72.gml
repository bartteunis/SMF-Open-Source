/// @description Load an additional costume from file
var _costume_path = get_open_filename("*.smf", "costume");

if (_costume_path == "") { exit; }

var _model = edtSMFArray[edtSMFSel];
add_costume(_model, _costume_path, "Costume555");

// Educated guess that appears to work
buttons_update();

// Wireframe also needs to be updated it seems
modeleditor_update_wireframe();