{
	"patcher" : 	{
		"fileversion" : 1,
		"appversion" : 		{
			"major" : 8,
			"minor" : 5,
			"revision" : 8,
			"architecture" : "x64",
			"modernui" : 1
		},
		"classnamespace" : "box",
		"rect" : [ 100.0, 100.0, 700.0, 430.0 ],
		"openrect" : [ 0.0, 0.0, 700.0, 430.0 ],
		"bglocked" : 0,
		"openinpresentation" : 1,
		"default_fontsize" : 10.0,
		"default_fontface" : 0,
		"default_fontname" : "Arial Bold",
		"gridonopen" : 1,
		"gridsize" : [ 8.0, 8.0 ],
		"gridsnaponopen" : 1,
		"objectsnaponopen" : 1,
		"statusbarvisible" : 2,
		"toolbarvisible" : 0,
		"lefttoolbarpinned" : 0,
		"toptoolbarpinned" : 0,
		"righttoolbarpinned" : 0,
		"bottomtoolbarpinned" : 0,
		"toolbars_unpinned_last_save" : 0,
		"tallnewobj" : 0,
		"boxanimatetime" : 200,
		"enablehscroll" : 0,
		"enablevscroll" : 0,
		"devicewidth" : 0.0,
		"description" : "CC Output Matrix Configuration",
		"digest" : "",
		"tags" : "",
		"style" : "",
		"subpatcher_template" : "",
		"assistshowspatchername" : 0,
		"boxes" : [
			{
				"box" : {
					"id" : "obj-inlet",
					"maxclass" : "inlet",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 30.0, 500.0, 25.0, 25.0 ],
					"comment" : "pcontrol inlet"
				}
			},
			{
				"box" : {
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-js",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 30.0, 600.0, 140.0, 20.0 ],
					"text" : "js looper_cc_config.js",
					"varname" : "ccconfig"
				}
			},
			{
				"box" : {
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-ctlout",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 0,
					"patching_rect" : [ 30.0, 630.0, 40.0, 20.0 ],
					"text" : "ctlout"
				}
			},
			{
				"box" : {
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-r1",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 30.0, 540.0, 103.0, 20.0 ],
					"text" : "r ---LooperStatus01"
				}
			},
			{
				"box" : {
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-r2",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 160.0, 540.0, 103.0, 20.0 ],
					"text" : "r ---LooperStatus02"
				}
			},
			{
				"box" : {
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-r3",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 290.0, 540.0, 103.0, 20.0 ],
					"text" : "r ---LooperStatus03"
				}
			},
			{
				"box" : {
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-r4",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 420.0, 540.0, 103.0, 20.0 ],
					"text" : "r ---LooperStatus04"
				}
			},
			{
				"box" : {
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-fmt1",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 30.0, 565.0, 70.0, 20.0 ],
					"text" : "state 0 $1"
				}
			},
			{
				"box" : {
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-fmt2",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 160.0, 565.0, 70.0, 20.0 ],
					"text" : "state 1 $1"
				}
			},
			{
				"box" : {
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-fmt3",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 290.0, 565.0, 70.0, 20.0 ],
					"text" : "state 2 $1"
				}
			},
			{
				"box" : {
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-fmt4",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 420.0, 565.0, 70.0, 20.0 ],
					"text" : "state 3 $1"
				}
			},
			{
				"box" : {
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-defaults",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 600.0, 600.0, 50.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 560.0, 395.0, 65.0, 20.0 ],
					"text" : "defaults"
				}
			},
			{
				"box" : {
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-autopattr",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 4,
					"outlettype" : [ "", "", "", "" ],
					"patching_rect" : [ 550.0, 650.0, 40.0, 20.0 ],
					"text" : "autopattr",
					"restore" : {
						"val_1_0" : 6, "cc_1_0" : 9, "ch_1_0" : 16,
						"val_1_1" : 4, "cc_1_1" : 9, "ch_1_1" : 16,
						"val_1_2" : 10, "cc_1_2" : 9, "ch_1_2" : 16,
						"val_1_3" : 8, "cc_1_3" : 9, "ch_1_3" : 16,
						"val_2_0" : 6, "cc_2_0" : 10, "ch_2_0" : 16,
						"val_2_1" : 4, "cc_2_1" : 10, "ch_2_1" : 16,
						"val_2_2" : 10, "cc_2_2" : 10, "ch_2_2" : 16,
						"val_2_3" : 8, "cc_2_3" : 10, "ch_2_3" : 16,
						"val_3_0" : 6, "cc_3_0" : 11, "ch_3_0" : 16,
						"val_3_1" : 4, "cc_3_1" : 11, "ch_3_1" : 16,
						"val_3_2" : 10, "cc_3_2" : 11, "ch_3_2" : 16,
						"val_3_3" : 8, "cc_3_3" : 11, "ch_3_3" : 16,
						"val_4_0" : 6, "cc_4_0" : 12, "ch_4_0" : 16,
						"val_4_1" : 4, "cc_4_1" : 12, "ch_4_1" : 16,
						"val_4_2" : 10, "cc_4_2" : 12, "ch_4_2" : 16,
						"val_4_3" : 8, "cc_4_3" : 12, "ch_4_3" : 16
					}
				}
			},
			{
				"box" : {
					"fontname" : "Arial Bold",
					"fontsize" : 14.0,
					"id" : "obj-title",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 10.0, 5.0, 350.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 10.0, 5.0, 350.0, 22.0 ],
					"text" : "MIDI CC Output Configuration Matrix"
				}
			},
			{
				"box" : {
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-hdr-stopped",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"presentation" : 1,
					"presentation_rect" : [ 108.0, 32.0, 60.0, 18.0 ],
					"patching_rect" : [ 108.0, 32.0, 60.0, 18.0 ],
					"text" : "Stopped"
				}
			},
			{
				"box" : {
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-hdr-rec",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"presentation" : 1,
					"presentation_rect" : [ 248.0, 32.0, 70.0, 18.0 ],
					"patching_rect" : [ 248.0, 32.0, 70.0, 18.0 ],
					"text" : "Recording"
				}
			},
			{
				"box" : {
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-hdr-play",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"presentation" : 1,
					"presentation_rect" : [ 395.0, 32.0, 55.0, 18.0 ],
					"patching_rect" : [ 395.0, 32.0, 55.0, 18.0 ],
					"text" : "Playing"
				}
			},
			{
				"box" : {
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-hdr-ovr",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"presentation" : 1,
					"presentation_rect" : [ 535.0, 32.0, 75.0, 18.0 ],
					"patching_rect" : [ 535.0, 32.0, 75.0, 18.0 ],
					"text" : "Overdub"
				}
			},
			{
				"box" : { "fontname" : "Arial", "fontsize" : 9.0, "id" : "obj-shdr-ch0", "maxclass" : "comment", "numinlets" : 1, "numoutlets" : 0, "presentation" : 1, "presentation_rect" : [ 95.0, 52.0, 30.0, 17.0 ], "patching_rect" : [ 95.0, 52.0, 30.0, 17.0 ], "text" : "Ch" }
			},
			{
				"box" : { "fontname" : "Arial", "fontsize" : 9.0, "id" : "obj-shdr-cc0", "maxclass" : "comment", "numinlets" : 1, "numoutlets" : 0, "presentation" : 1, "presentation_rect" : [ 133.0, 52.0, 35.0, 17.0 ], "patching_rect" : [ 133.0, 52.0, 35.0, 17.0 ], "text" : "CC#" }
			},
			{
				"box" : { "fontname" : "Arial", "fontsize" : 9.0, "id" : "obj-shdr-val0", "maxclass" : "comment", "numinlets" : 1, "numoutlets" : 0, "presentation" : 1, "presentation_rect" : [ 176.0, 52.0, 35.0, 17.0 ], "patching_rect" : [ 176.0, 52.0, 35.0, 17.0 ], "text" : "Val" }
			},
			{
				"box" : { "fontname" : "Arial", "fontsize" : 9.0, "id" : "obj-shdr-ch1", "maxclass" : "comment", "numinlets" : 1, "numoutlets" : 0, "presentation" : 1, "presentation_rect" : [ 235.0, 52.0, 30.0, 17.0 ], "patching_rect" : [ 235.0, 52.0, 30.0, 17.0 ], "text" : "Ch" }
			},
			{
				"box" : { "fontname" : "Arial", "fontsize" : 9.0, "id" : "obj-shdr-cc1", "maxclass" : "comment", "numinlets" : 1, "numoutlets" : 0, "presentation" : 1, "presentation_rect" : [ 273.0, 52.0, 35.0, 17.0 ], "patching_rect" : [ 273.0, 52.0, 35.0, 17.0 ], "text" : "CC#" }
			},
			{
				"box" : { "fontname" : "Arial", "fontsize" : 9.0, "id" : "obj-shdr-val1", "maxclass" : "comment", "numinlets" : 1, "numoutlets" : 0, "presentation" : 1, "presentation_rect" : [ 316.0, 52.0, 35.0, 17.0 ], "patching_rect" : [ 316.0, 52.0, 35.0, 17.0 ], "text" : "Val" }
			},
			{
				"box" : { "fontname" : "Arial", "fontsize" : 9.0, "id" : "obj-shdr-ch2", "maxclass" : "comment", "numinlets" : 1, "numoutlets" : 0, "presentation" : 1, "presentation_rect" : [ 375.0, 52.0, 30.0, 17.0 ], "patching_rect" : [ 375.0, 52.0, 30.0, 17.0 ], "text" : "Ch" }
			},
			{
				"box" : { "fontname" : "Arial", "fontsize" : 9.0, "id" : "obj-shdr-cc2", "maxclass" : "comment", "numinlets" : 1, "numoutlets" : 0, "presentation" : 1, "presentation_rect" : [ 413.0, 52.0, 35.0, 17.0 ], "patching_rect" : [ 413.0, 52.0, 35.0, 17.0 ], "text" : "CC#" }
			},
			{
				"box" : { "fontname" : "Arial", "fontsize" : 9.0, "id" : "obj-shdr-val2", "maxclass" : "comment", "numinlets" : 1, "numoutlets" : 0, "presentation" : 1, "presentation_rect" : [ 456.0, 52.0, 35.0, 17.0 ], "patching_rect" : [ 456.0, 52.0, 35.0, 17.0 ], "text" : "Val" }
			},
			{
				"box" : { "fontname" : "Arial", "fontsize" : 9.0, "id" : "obj-shdr-ch3", "maxclass" : "comment", "numinlets" : 1, "numoutlets" : 0, "presentation" : 1, "presentation_rect" : [ 515.0, 52.0, 30.0, 17.0 ], "patching_rect" : [ 515.0, 52.0, 30.0, 17.0 ], "text" : "Ch" }
			},
			{
				"box" : { "fontname" : "Arial", "fontsize" : 9.0, "id" : "obj-shdr-cc3", "maxclass" : "comment", "numinlets" : 1, "numoutlets" : 0, "presentation" : 1, "presentation_rect" : [ 553.0, 52.0, 35.0, 17.0 ], "patching_rect" : [ 553.0, 52.0, 35.0, 17.0 ], "text" : "CC#" }
			},
			{
				"box" : { "fontname" : "Arial", "fontsize" : 9.0, "id" : "obj-shdr-val3", "maxclass" : "comment", "numinlets" : 1, "numoutlets" : 0, "presentation" : 1, "presentation_rect" : [ 596.0, 52.0, 35.0, 17.0 ], "patching_rect" : [ 596.0, 52.0, 35.0, 17.0 ], "text" : "Val" }
			},
			{
				"box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-lbl-l1", "maxclass" : "comment", "numinlets" : 1, "numoutlets" : 0, "presentation" : 1, "presentation_rect" : [ 10.0, 70.0, 80.0, 18.0 ], "patching_rect" : [ 10.0, 70.0, 80.0, 18.0 ], "text" : "Looper 1:" }
			},
			{
				"box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-lbl-l2", "maxclass" : "comment", "numinlets" : 1, "numoutlets" : 0, "presentation" : 1, "presentation_rect" : [ 10.0, 160.0, 80.0, 18.0 ], "patching_rect" : [ 10.0, 160.0, 80.0, 18.0 ], "text" : "Looper 2:" }
			},
			{
				"box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-lbl-l3", "maxclass" : "comment", "numinlets" : 1, "numoutlets" : 0, "presentation" : 1, "presentation_rect" : [ 10.0, 250.0, 80.0, 18.0 ], "patching_rect" : [ 10.0, 250.0, 80.0, 18.0 ], "text" : "Looper 3:" }
			},
			{
				"box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-lbl-l4", "maxclass" : "comment", "numinlets" : 1, "numoutlets" : 0, "presentation" : 1, "presentation_rect" : [ 10.0, 340.0, 80.0, 18.0 ], "patching_rect" : [ 10.0, 340.0, 80.0, 18.0 ], "text" : "Looper 4:" }
			},

			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-ch-1-0", "maxclass" : "number", "minimum" : 1, "maximum" : 16, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 95.0, 70.0, 35.0, 20.0 ], "patching_rect" : [ 95.0, 70.0, 35.0, 20.0 ], "varname" : "ch_1_0" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-cc-1-0", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 133.0, 70.0, 40.0, 20.0 ], "patching_rect" : [ 133.0, 70.0, 40.0, 20.0 ], "varname" : "cc_1_0" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-val-1-0", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 176.0, 70.0, 40.0, 20.0 ], "patching_rect" : [ 176.0, 70.0, 40.0, 20.0 ], "varname" : "val_1_0" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-ch-1-1", "maxclass" : "number", "minimum" : 1, "maximum" : 16, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 235.0, 70.0, 35.0, 20.0 ], "patching_rect" : [ 235.0, 70.0, 35.0, 20.0 ], "varname" : "ch_1_1" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-cc-1-1", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 273.0, 70.0, 40.0, 20.0 ], "patching_rect" : [ 273.0, 70.0, 40.0, 20.0 ], "varname" : "cc_1_1" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-val-1-1", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 316.0, 70.0, 40.0, 20.0 ], "patching_rect" : [ 316.0, 70.0, 40.0, 20.0 ], "varname" : "val_1_1" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-ch-1-2", "maxclass" : "number", "minimum" : 1, "maximum" : 16, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 375.0, 70.0, 35.0, 20.0 ], "patching_rect" : [ 375.0, 70.0, 35.0, 20.0 ], "varname" : "ch_1_2" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-cc-1-2", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 413.0, 70.0, 40.0, 20.0 ], "patching_rect" : [ 413.0, 70.0, 40.0, 20.0 ], "varname" : "cc_1_2" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-val-1-2", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 456.0, 70.0, 40.0, 20.0 ], "patching_rect" : [ 456.0, 70.0, 40.0, 20.0 ], "varname" : "val_1_2" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-ch-1-3", "maxclass" : "number", "minimum" : 1, "maximum" : 16, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 515.0, 70.0, 35.0, 20.0 ], "patching_rect" : [ 515.0, 70.0, 35.0, 20.0 ], "varname" : "ch_1_3" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-cc-1-3", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 553.0, 70.0, 40.0, 20.0 ], "patching_rect" : [ 553.0, 70.0, 40.0, 20.0 ], "varname" : "cc_1_3" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-val-1-3", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 596.0, 70.0, 40.0, 20.0 ], "patching_rect" : [ 596.0, 70.0, 40.0, 20.0 ], "varname" : "val_1_3" } },

			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-ch-2-0", "maxclass" : "number", "minimum" : 1, "maximum" : 16, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 95.0, 160.0, 35.0, 20.0 ], "patching_rect" : [ 95.0, 160.0, 35.0, 20.0 ], "varname" : "ch_2_0" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-cc-2-0", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 133.0, 160.0, 40.0, 20.0 ], "patching_rect" : [ 133.0, 160.0, 40.0, 20.0 ], "varname" : "cc_2_0" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-val-2-0", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 176.0, 160.0, 40.0, 20.0 ], "patching_rect" : [ 176.0, 160.0, 40.0, 20.0 ], "varname" : "val_2_0" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-ch-2-1", "maxclass" : "number", "minimum" : 1, "maximum" : 16, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 235.0, 160.0, 35.0, 20.0 ], "patching_rect" : [ 235.0, 160.0, 35.0, 20.0 ], "varname" : "ch_2_1" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-cc-2-1", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 273.0, 160.0, 40.0, 20.0 ], "patching_rect" : [ 273.0, 160.0, 40.0, 20.0 ], "varname" : "cc_2_1" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-val-2-1", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 316.0, 160.0, 40.0, 20.0 ], "patching_rect" : [ 316.0, 160.0, 40.0, 20.0 ], "varname" : "val_2_1" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-ch-2-2", "maxclass" : "number", "minimum" : 1, "maximum" : 16, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 375.0, 160.0, 35.0, 20.0 ], "patching_rect" : [ 375.0, 160.0, 35.0, 20.0 ], "varname" : "ch_2_2" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-cc-2-2", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 413.0, 160.0, 40.0, 20.0 ], "patching_rect" : [ 413.0, 160.0, 40.0, 20.0 ], "varname" : "cc_2_2" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-val-2-2", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 456.0, 160.0, 40.0, 20.0 ], "patching_rect" : [ 456.0, 160.0, 40.0, 20.0 ], "varname" : "val_2_2" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-ch-2-3", "maxclass" : "number", "minimum" : 1, "maximum" : 16, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 515.0, 160.0, 35.0, 20.0 ], "patching_rect" : [ 515.0, 160.0, 35.0, 20.0 ], "varname" : "ch_2_3" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-cc-2-3", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 553.0, 160.0, 40.0, 20.0 ], "patching_rect" : [ 553.0, 160.0, 40.0, 20.0 ], "varname" : "cc_2_3" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-val-2-3", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 596.0, 160.0, 40.0, 20.0 ], "patching_rect" : [ 596.0, 160.0, 40.0, 20.0 ], "varname" : "val_2_3" } },

			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-ch-3-0", "maxclass" : "number", "minimum" : 1, "maximum" : 16, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 95.0, 250.0, 35.0, 20.0 ], "patching_rect" : [ 95.0, 250.0, 35.0, 20.0 ], "varname" : "ch_3_0" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-cc-3-0", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 133.0, 250.0, 40.0, 20.0 ], "patching_rect" : [ 133.0, 250.0, 40.0, 20.0 ], "varname" : "cc_3_0" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-val-3-0", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 176.0, 250.0, 40.0, 20.0 ], "patching_rect" : [ 176.0, 250.0, 40.0, 20.0 ], "varname" : "val_3_0" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-ch-3-1", "maxclass" : "number", "minimum" : 1, "maximum" : 16, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 235.0, 250.0, 35.0, 20.0 ], "patching_rect" : [ 235.0, 250.0, 35.0, 20.0 ], "varname" : "ch_3_1" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-cc-3-1", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 273.0, 250.0, 40.0, 20.0 ], "patching_rect" : [ 273.0, 250.0, 40.0, 20.0 ], "varname" : "cc_3_1" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-val-3-1", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 316.0, 250.0, 40.0, 20.0 ], "patching_rect" : [ 316.0, 250.0, 40.0, 20.0 ], "varname" : "val_3_1" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-ch-3-2", "maxclass" : "number", "minimum" : 1, "maximum" : 16, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 375.0, 250.0, 35.0, 20.0 ], "patching_rect" : [ 375.0, 250.0, 35.0, 20.0 ], "varname" : "ch_3_2" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-cc-3-2", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 413.0, 250.0, 40.0, 20.0 ], "patching_rect" : [ 413.0, 250.0, 40.0, 20.0 ], "varname" : "cc_3_2" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-val-3-2", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 456.0, 250.0, 40.0, 20.0 ], "patching_rect" : [ 456.0, 250.0, 40.0, 20.0 ], "varname" : "val_3_2" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-ch-3-3", "maxclass" : "number", "minimum" : 1, "maximum" : 16, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 515.0, 250.0, 35.0, 20.0 ], "patching_rect" : [ 515.0, 250.0, 35.0, 20.0 ], "varname" : "ch_3_3" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-cc-3-3", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 553.0, 250.0, 40.0, 20.0 ], "patching_rect" : [ 553.0, 250.0, 40.0, 20.0 ], "varname" : "cc_3_3" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-val-3-3", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 596.0, 250.0, 40.0, 20.0 ], "patching_rect" : [ 596.0, 250.0, 40.0, 20.0 ], "varname" : "val_3_3" } },

			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-ch-4-0", "maxclass" : "number", "minimum" : 1, "maximum" : 16, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 95.0, 340.0, 35.0, 20.0 ], "patching_rect" : [ 95.0, 340.0, 35.0, 20.0 ], "varname" : "ch_4_0" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-cc-4-0", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 133.0, 340.0, 40.0, 20.0 ], "patching_rect" : [ 133.0, 340.0, 40.0, 20.0 ], "varname" : "cc_4_0" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-val-4-0", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 176.0, 340.0, 40.0, 20.0 ], "patching_rect" : [ 176.0, 340.0, 40.0, 20.0 ], "varname" : "val_4_0" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-ch-4-1", "maxclass" : "number", "minimum" : 1, "maximum" : 16, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 235.0, 340.0, 35.0, 20.0 ], "patching_rect" : [ 235.0, 340.0, 35.0, 20.0 ], "varname" : "ch_4_1" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-cc-4-1", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 273.0, 340.0, 40.0, 20.0 ], "patching_rect" : [ 273.0, 340.0, 40.0, 20.0 ], "varname" : "cc_4_1" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-val-4-1", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 316.0, 340.0, 40.0, 20.0 ], "patching_rect" : [ 316.0, 340.0, 40.0, 20.0 ], "varname" : "val_4_1" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-ch-4-2", "maxclass" : "number", "minimum" : 1, "maximum" : 16, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 375.0, 340.0, 35.0, 20.0 ], "patching_rect" : [ 375.0, 340.0, 35.0, 20.0 ], "varname" : "ch_4_2" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-cc-4-2", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 413.0, 340.0, 40.0, 20.0 ], "patching_rect" : [ 413.0, 340.0, 40.0, 20.0 ], "varname" : "cc_4_2" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-val-4-2", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 456.0, 340.0, 40.0, 20.0 ], "patching_rect" : [ 456.0, 340.0, 40.0, 20.0 ], "varname" : "val_4_2" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-ch-4-3", "maxclass" : "number", "minimum" : 1, "maximum" : 16, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 515.0, 340.0, 35.0, 20.0 ], "patching_rect" : [ 515.0, 340.0, 35.0, 20.0 ], "varname" : "ch_4_3" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-cc-4-3", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 553.0, 340.0, 40.0, 20.0 ], "patching_rect" : [ 553.0, 340.0, 40.0, 20.0 ], "varname" : "cc_4_3" } },
			{ "box" : { "fontname" : "Arial Bold", "fontsize" : 10.0, "id" : "obj-val-4-3", "maxclass" : "number", "minimum" : 0, "maximum" : 127, "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "parameter_enable" : 0, "presentation" : 1, "presentation_rect" : [ 596.0, 340.0, 40.0, 20.0 ], "patching_rect" : [ 596.0, 340.0, 40.0, 20.0 ], "varname" : "val_4_3" } }
		],
		"lines" : [
			{ "patchline" : { "destination" : [ "obj-fmt1", 0 ], "source" : [ "obj-r1", 0 ] } },
			{ "patchline" : { "destination" : [ "obj-fmt2", 0 ], "source" : [ "obj-r2", 0 ] } },
			{ "patchline" : { "destination" : [ "obj-fmt3", 0 ], "source" : [ "obj-r3", 0 ] } },
			{ "patchline" : { "destination" : [ "obj-fmt4", 0 ], "source" : [ "obj-r4", 0 ] } },
			{ "patchline" : { "destination" : [ "obj-js", 0 ], "source" : [ "obj-fmt1", 0 ] } },
			{ "patchline" : { "destination" : [ "obj-js", 0 ], "source" : [ "obj-fmt2", 0 ] } },
			{ "patchline" : { "destination" : [ "obj-js", 0 ], "source" : [ "obj-fmt3", 0 ] } },
			{ "patchline" : { "destination" : [ "obj-js", 0 ], "source" : [ "obj-fmt4", 0 ] } },
			{ "patchline" : { "destination" : [ "obj-ctlout", 0 ], "source" : [ "obj-js", 0 ] } },
			{ "patchline" : { "destination" : [ "obj-js", 1 ], "source" : [ "obj-defaults", 0 ] } }
		]
	}
}
