autowatch = 1;
inlets = 2;
outlets = 1;

// Inlet 0: state messages - "state <looper_index_0based> <state_value>"
// Inlet 1: commands - "getconfig", "defaults", "startpoll", "stoppoll"
// Outlet 0: list [cc_value, cc_number, channel] for ctlout

var NUM_LOOPERS = 4;
var NUM_STATES = 4;

var matrix = [];
var poll_task = null;
var POLL_INTERVAL = 200;

function init_defaults() {
    matrix = [];
    for (var i = 0; i < NUM_LOOPERS; i++) {
        matrix[i] = [];
        for (var s = 0; s < NUM_STATES; s++) {
            matrix[i][s] = { value: 0, cc_num: 0, channel: 16 };
        }
    }
    matrix[0][0] = { value: 6, cc_num: 9, channel: 16 };
    matrix[0][1] = { value: 4, cc_num: 9, channel: 16 };
    matrix[0][2] = { value: 10, cc_num: 9, channel: 16 };
    matrix[0][3] = { value: 8, cc_num: 9, channel: 16 };

    matrix[1][0] = { value: 6, cc_num: 10, channel: 16 };
    matrix[1][1] = { value: 4, cc_num: 10, channel: 16 };
    matrix[1][2] = { value: 10, cc_num: 10, channel: 16 };
    matrix[1][3] = { value: 8, cc_num: 10, channel: 16 };

    matrix[2][0] = { value: 6, cc_num: 11, channel: 16 };
    matrix[2][1] = { value: 4, cc_num: 11, channel: 16 };
    matrix[2][2] = { value: 10, cc_num: 11, channel: 16 };
    matrix[2][3] = { value: 8, cc_num: 11, channel: 16 };

    matrix[3][0] = { value: 6, cc_num: 12, channel: 16 };
    matrix[3][1] = { value: 4, cc_num: 12, channel: 16 };
    matrix[3][2] = { value: 10, cc_num: 12, channel: 16 };
    matrix[3][3] = { value: 8, cc_num: 12, channel: 16 };
}

init_defaults();

function state(looper_idx, state_val) {
    if (inlet === 0) {
        if (looper_idx < 0 || looper_idx >= NUM_LOOPERS) return;
        if (state_val < 0 || state_val >= NUM_STATES) return;
        var cfg = matrix[looper_idx][state_val];
        outlet(0, cfg.value, cfg.cc_num, cfg.channel);
    }
}

function getconfig() {
    push_to_ui();
}

function defaults() {
    init_defaults();
    push_to_ui();
}

function startpoll() {
    if (!poll_task) {
        poll_task = new Task(poll_ui, this);
        poll_task.interval = POLL_INTERVAL;
    }
    poll_task.repeat();
}

function stoppoll() {
    if (poll_task) {
        poll_task.cancel();
    }
}

function poll_ui() {
    for (var i = 0; i < NUM_LOOPERS; i++) {
        var looper_1based = i + 1;
        for (var s = 0; s < NUM_STATES; s++) {
            var val_obj = this.patcher.getnamed("val_" + looper_1based + "_" + s);
            var cc_obj = this.patcher.getnamed("cc_" + looper_1based + "_" + s);
            var ch_obj = this.patcher.getnamed("ch_" + looper_1based + "_" + s);

            if (val_obj) {
                var v = val_obj.getvalueof();
                if (v !== matrix[i][s].value) matrix[i][s].value = v;
            }
            if (cc_obj) {
                var c = cc_obj.getvalueof();
                if (c !== matrix[i][s].cc_num) matrix[i][s].cc_num = c;
            }
            if (ch_obj) {
                var ch = ch_obj.getvalueof();
                if (ch !== matrix[i][s].channel) matrix[i][s].channel = ch;
            }
        }
    }
}

function push_to_ui() {
    for (var i = 0; i < NUM_LOOPERS; i++) {
        var looper_1based = i + 1;
        for (var s = 0; s < NUM_STATES; s++) {
            set_numbox("val_" + looper_1based + "_" + s, matrix[i][s].value);
            set_numbox("cc_" + looper_1based + "_" + s, matrix[i][s].cc_num);
            set_numbox("ch_" + looper_1based + "_" + s, matrix[i][s].channel);
        }
    }
}

function set_numbox(varname, value) {
    var obj = this.patcher.getnamed(varname);
    if (obj) {
        obj.message("set", value);
    }
}

function getvalueof() {
    var data = [];
    for (var i = 0; i < NUM_LOOPERS; i++) {
        for (var s = 0; s < NUM_STATES; s++) {
            data.push(matrix[i][s].value);
            data.push(matrix[i][s].cc_num);
            data.push(matrix[i][s].channel);
        }
    }
    return data;
}

function setvalueof(v) {
    if (v.length !== NUM_LOOPERS * NUM_STATES * 3) {
        init_defaults();
        return;
    }
    var idx = 0;
    for (var i = 0; i < NUM_LOOPERS; i++) {
        for (var s = 0; s < NUM_STATES; s++) {
            matrix[i][s].value = v[idx++];
            matrix[i][s].cc_num = v[idx++];
            matrix[i][s].channel = v[idx++];
        }
    }
    push_to_ui();
}

function loadbang() {
    push_to_ui();
    startpoll();
}
