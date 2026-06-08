# Build script v4: Correct header/footer field calculations
# Key findings:
# - of32 = byte offset of JSON start, measured from byte 32
# - sz32 = JSON byte size + trailing separator size
# - header[44-47] BE = dlst byte position - 32
# - header[28-31] LE = total file size - 32

$originalAmxd = "d:\Ableton\User Library\User Library\Presets\MIDI Effects\Max MIDI Effect\Imported\LooperMonitor1.amxd"
$outputAmxd = "d:\Ableton\User Library\User Library\Presets\MIDI Effects\Max MIDI Effect\Imported\LooperStatusSender.amxd"
$projectDir = "c:\Users\Robert Parrott\Desktop\Cursor\Ableton Max4Live Looper Monitor"

$origBytes = [System.IO.File]::ReadAllBytes($originalAmxd)

# Find JSON boundaries
$depth = 0
$json1End = -1
for ($i = 48; $i -lt $origBytes.Length; $i++) {
    if ($origBytes[$i] -eq 0x7B) { $depth++ }
    elseif ($origBytes[$i] -eq 0x7D) { $depth--; if ($depth -eq 0) { $json1End = $i; break } }
}

$json2Start = -1
for ($i = $json1End + 1; $i -lt $origBytes.Length; $i++) { if ($origBytes[$i] -eq 0x7B) { $json2Start = $i; break } }
$sep1Size = $json2Start - $json1End - 1  # separator between json1 and json2

$depth = 0
$json2End = -1
for ($i = $json2Start; $i -lt $origBytes.Length; $i++) {
    if ($origBytes[$i] -eq 0x7B) { $depth++ }
    elseif ($origBytes[$i] -eq 0x7D) { $depth--; if ($depth -eq 0) { $json2End = $i; break } }
}

$json3Start = -1
for ($i = $json2End + 1; $i -lt $origBytes.Length; $i++) { if ($origBytes[$i] -eq 0x7B) { $json3Start = $i; break } }
$sep2Size = $json3Start - $json2End - 1

$depth = 0
$json3End = -1
for ($i = $json3Start; $i -lt $origBytes.Length; $i++) {
    if ($origBytes[$i] -eq 0x7B) { $depth++ }
    elseif ($origBytes[$i] -eq 0x7D) { $depth--; if ($depth -eq 0) { $json3End = $i; break } }
}

$dlstStart = -1
for ($i = $json3End + 1; $i -lt $origBytes.Length; $i++) {
    if ($origBytes[$i] -eq 0x64 -and $origBytes[$i+1] -eq 0x6C -and $origBytes[$i+2] -eq 0x73 -and $origBytes[$i+3] -eq 0x74) {
        $dlstStart = $i; break
    }
}
$sep3Size = $dlstStart - $json3End - 1  # between json3 end and dlst

$json1Size = $json1End - 48 + 1
$json2Size = $json2End - $json2Start + 1
$json3Size = $json3End - $json3Start + 1
$footerSize = $origBytes.Length - $dlstStart

Write-Host "JSON1: $json1Size bytes, sep1: $sep1Size, JSON2: $json2Size, sep2: $sep2Size, JSON3: $json3Size, sep3: $sep3Size, footer: $footerSize"

# Extract and modify first JSON
$firstJsonBytes = New-Object byte[] $json1Size
[Array]::Copy($origBytes, 48, $firstJsonBytes, 0, $json1Size)
$mainPatcher = [System.Text.Encoding]::UTF8.GetString($firstJsonBytes)

# Add bpatcher args so each selectTrack instance auto-selects a different track
# obj-36 (row 1, y=28) → args 0, obj-8 (row 2, y=54) → args 1,
# obj-16 (row 3, y=78) → args 2, obj-33 (row 4, y=103) → args 3
$modified = $mainPatcher
$modified = $modified -replace '("id"\s*:\s*"obj-36"[^}]*"name"\s*:\s*"selectTrack\.maxpat")', '$1,
					"args" : [ 0 ]'
$modified = $modified -replace '("id"\s*:\s*"obj-8"[^}]*"name"\s*:\s*"selectTrack\.maxpat")', '$1,
					"args" : [ 1 ]'
$modified = $modified -replace '("id"\s*:\s*"obj-16"[^}]*"name"\s*:\s*"selectTrack\.maxpat")', '$1,
					"args" : [ 2 ]'
$modified = $modified -replace '("id"\s*:\s*"obj-33"[^}]*"name"\s*:\s*"selectTrack\.maxpat")', '$1,
					"args" : [ 3 ]'

# Read CC Matrix content and add new objects
$ccMatrixContent = Get-Content "$projectDir\LooperCCMatrix.maxpat" -Raw

$newBoxes = @"
, 			{
				"box" : 				{
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-ccmatrix",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patcher" : $ccMatrixContent,
					"patching_rect" : [ 16.0, 560.0, 160.0, 20.0 ],
					"saved_object_attributes" : 					{
						"description" : "",
						"digest" : "",
						"globalpatchername" : "LooperCCMatrix",
						"tags" : ""
					},
					"text" : "patcher LooperCCMatrix"
				}

			}
, 			{
				"box" : 				{
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-ccpcontrol",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 16.0, 610.0, 50.0, 20.0 ],
					"text" : "pcontrol"
				}

			}
, 			{
				"box" : 				{
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-ccopen",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 16.0, 588.0, 34.0, 20.0 ],
					"text" : "open"
				}

			}
, 			{
				"box" : 				{
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-ccclose",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 56.0, 588.0, 40.0, 20.0 ],
					"text" : "wclose"
				}

			}
, 			{
				"box" : 				{
					"fontname" : "Arial Bold",
					"fontsize" : 10.0,
					"id" : "obj-ccroute",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "bang", "bang", "" ],
					"patching_rect" : [ 16.0, 566.0, 40.0, 20.0 ],
					"text" : "sel 1 0"
				}

			}
, 			{
				"box" : 				{
					"annotation" : "Show/Hide CC Configuration",
					"automation" : "CC Map",
					"automationon" : "Hide",
					"hint" : "",
					"id" : "obj-ccbtn",
					"maxclass" : "live.text",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 16.0, 540.0, 50.0, 15.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 70.0, 152.0, 50.0, 15.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_enum" : [ "CC Map", "Hide" ],
							"parameter_longname" : "CCMapToggle",
							"parameter_mmax" : 1,
							"parameter_shortname" : "CCMapToggle",
							"parameter_type" : 2
						}

					},
					"text" : "CC Map",
					"texton" : "Hide",
					"varname" : "CCMapToggle"
				}

			}
"@

$newPatchlines = @"
, 			{
				"patchline" : 				{
					"destination" : [ "obj-ccroute", 0 ],
					"source" : [ "obj-ccbtn", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-ccopen", 0 ],
					"source" : [ "obj-ccroute", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-ccclose", 0 ],
					"source" : [ "obj-ccroute", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-ccpcontrol", 0 ],
					"source" : [ "obj-ccopen", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-ccpcontrol", 0 ],
					"source" : [ "obj-ccclose", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-ccmatrix", 0 ],
					"source" : [ "obj-ccpcontrol", 0 ]
				}

			}
"@

# Insert boxes before end of top-level boxes array
# Use CR+LF+TAB+TAB prefix to find top-level "lines" (not nested ones)
$topLinesIdx = $modified.IndexOf("`r`n`t`t""lines""")
$boxesBracket = $modified.LastIndexOf("]", $topLinesIdx + 5)
$lastBoxEnd = $modified.LastIndexOf("}", $boxesBracket)
$modified = $modified.Insert($lastBoxEnd + 1, $newBoxes)

# Insert patchlines before end of top-level lines array
$topParamsIdx = $modified.IndexOf("`r`n`t`t""parameters""")
$linesBracket = $modified.LastIndexOf("]", $topParamsIdx + 5)
$lastLineEnd = $modified.LastIndexOf("}", $linesBracket)
$modified = $modified.Insert($lastLineEnd + 1, $newPatchlines)

# Add parameter
$modified = $modified -replace '("parameters"\s*:\s*\{)', ('$1' + "`n`t`t`t""obj-ccbtn"" : [ ""CCMapToggle"", ""CCMapToggle"", 0 ],")

# Add JS dependency
$jsDep = '{
				"name" : "looper_cc_config.js",
				"bootpath" : ".",
				"type" : "TEXT",
				"implicit" : 1
			}
, '
$modified = $modified -replace '("dependency_cache"\s*:\s*\[\s*)', ('$1' + $jsDep)

$modifiedBytes = [System.Text.Encoding]::UTF8.GetBytes($modified)
$newJson1Size = $modifiedBytes.Length
Write-Host "New JSON1 size: $newJson1Size bytes (was $json1Size)"

# Modify JSON2 (selectTrack.maxpat) to add auto-selection based on #1 argument
$json2Bytes = New-Object byte[] $json2Size
[Array]::Copy($origBytes, $json2Start, $json2Bytes, 0, $json2Size)
$json2Text = [System.Text.Encoding]::UTF8.GetString($json2Bytes)

# Add new boxes for auto-selection: loadbang → delay 1500 → message #1 → umenu (obj-78)
$autoSelBoxes = @'
, 			{
				"box" : 				{
					"maxclass" : "newobj",
					"text" : "loadbang",
					"patching_rect" : [ 500.0, 11.0, 52.0, 18.0 ],
					"fontsize" : 10.0,
					"id" : "obj-autosel-lb",
					"numinlets" : 1,
					"numoutlets" : 1,
					"fontname" : "Arial Bold",
					"outlettype" : [ "bang" ]
				}

			}
, 			{
				"box" : 				{
					"maxclass" : "newobj",
					"text" : "delay 1500",
					"patching_rect" : [ 500.0, 35.0, 64.0, 18.0 ],
					"fontsize" : 10.0,
					"id" : "obj-autosel-del",
					"numinlets" : 2,
					"numoutlets" : 1,
					"fontname" : "Arial Bold",
					"outlettype" : [ "bang" ]
				}

			}
, 			{
				"box" : 				{
					"maxclass" : "message",
					"text" : "#1",
					"patching_rect" : [ 500.0, 59.0, 32.5, 16.0 ],
					"fontsize" : 10.0,
					"id" : "obj-autosel-msg",
					"numinlets" : 2,
					"numoutlets" : 1,
					"fontname" : "Arial Bold",
					"outlettype" : [ "" ]
				}

			}
'@

$autoSelLines = @'
, 			{
				"patchline" : 				{
					"source" : [ "obj-autosel-lb", 0 ],
					"destination" : [ "obj-autosel-del", 0 ],
					"hidden" : 0,
					"midpoints" : [  ]
				}

			}
, 			{
				"patchline" : 				{
					"source" : [ "obj-autosel-del", 0 ],
					"destination" : [ "obj-autosel-msg", 0 ],
					"hidden" : 0,
					"midpoints" : [  ]
				}

			}
, 			{
				"patchline" : 				{
					"source" : [ "obj-autosel-msg", 0 ],
					"destination" : [ "obj-78", 0 ],
					"hidden" : 0,
					"midpoints" : [ 509.5, 734.0, 396.5, 734.0 ]
				}

			}
'@

# Insert boxes before end of boxes array in selectTrack
$linesIdx2 = $json2Text.IndexOf("`r`n`t`t""lines""")
if ($linesIdx2 -lt 0) { $linesIdx2 = $json2Text.IndexOf("`n`t`t""lines""") }
$boxesBracket2 = $json2Text.LastIndexOf("]", $linesIdx2)
$lastBoxEnd2 = $json2Text.LastIndexOf("}", $boxesBracket2)
$json2Text = $json2Text.Insert($lastBoxEnd2 + 1, $autoSelBoxes)

# Insert patchlines before end of lines array in selectTrack
$endOfPatcher2 = $json2Text.LastIndexOf("]")
$lastLineEnd2 = $json2Text.LastIndexOf("}", $endOfPatcher2)
$json2Text = $json2Text.Insert($lastLineEnd2 + 1, $autoSelLines)

$json2Modified = [System.Text.Encoding]::UTF8.GetBytes($json2Text)
$newJson2Size = $json2Modified.Length
Write-Host "New JSON2 size: $newJson2Size bytes (was $json2Size)"

# Assemble output
$outputList = New-Object System.Collections.Generic.List[byte]
# Header
for ($i = 0; $i -lt 48; $i++) { $outputList.Add($origBytes[$i]) }
# Modified JSON1
$outputList.AddRange($modifiedBytes)
# Sep1 (original bytes)
for ($i = $json1End + 1; $i -lt $json2Start; $i++) { $outputList.Add($origBytes[$i]) }
# JSON2 (modified with auto-select)
$outputList.AddRange($json2Modified)
# Sep2 (original bytes)
for ($i = $json2End + 1; $i -lt $json3Start; $i++) { $outputList.Add($origBytes[$i]) }
# JSON3 (fix overdub color: orange → aquamarine)
$json3Bytes = New-Object byte[] $json3Size
[Array]::Copy($origBytes, $json3Start, $json3Bytes, 0, $json3Size)
$json3Text = [System.Text.Encoding]::UTF8.GetString($json3Bytes)
$json3Text = $json3Text -replace "240 104 0", "0 210 200"
$json3Modified = [System.Text.Encoding]::UTF8.GetBytes($json3Text)
$outputList.AddRange($json3Modified)
$json3Size = $json3Modified.Length
# Sep3 + footer (everything from json3End+1 to end of original, but we need to fix footer)
for ($i = $json3End + 1; $i -lt $dlstStart; $i++) { $outputList.Add($origBytes[$i]) }
# Footer (copy from original, then fix fields)
for ($i = $dlstStart; $i -lt $origBytes.Length; $i++) { $outputList.Add($origBytes[$i]) }

$output = $outputList.ToArray()
Write-Host "Output size: $($output.Length) bytes"

# Calculate correct values
$newJson2StartByte = 48 + $newJson1Size + $sep1Size
$newJson3StartByte = $newJson2StartByte + $newJson2Size + $sep2Size
$newDlstByte = $newJson3StartByte + $json3Size + $sep3Size

# Fix header[28-31] LE: total file size - 32
$ptchSize = [uint32]($output.Length - 32)
[Array]::Copy([BitConverter]::GetBytes($ptchSize), 0, $output, 28, 4)
Write-Host "header[28-31] ptch size: $ptchSize"

# Fix header[44-47] BE: dlst byte position - 32
$dlstFromByte32 = [uint32]($newDlstByte - 32)
$output[44] = [byte](($dlstFromByte32 -shr 24) -band 0xFF)
$output[45] = [byte](($dlstFromByte32 -shr 16) -band 0xFF)
$output[46] = [byte](($dlstFromByte32 -shr 8) -band 0xFF)
$output[47] = [byte]($dlstFromByte32 -band 0xFF)
Write-Host "header[44-47] dlst offset: $dlstFromByte32"

# Fix footer sz32 and of32 fields
# Find footer start in output
$footerStartInOutput = $newDlstByte

# sz32 values: JSON size + trailing separator
$sz32Values = @(
    [uint32]($newJson1Size + $sep1Size),   # json1 + sep1
    [uint32]($newJson2Size + $sep2Size),   # json2 + sep2  
    [uint32]($json3Size + $sep3Size)        # json3 + sep3
)

# of32 values: byte position from byte 32
$of32Values = @(
    [uint32](48 - 32),                      # json1 starts at byte 48, from 32 = 16
    [uint32]($newJson2StartByte - 32),      # json2 start from byte 32
    [uint32]($newJson3StartByte - 32)       # json3 start from byte 32
)

Write-Host "sz32: $($sz32Values -join ', ')"
Write-Host "of32: $($of32Values -join ', ')"

# Update sz32 entries in footer
$sz32Count = 0
for ($i = $footerStartInOutput; $i -lt $output.Length - 12; $i++) {
    if ($output[$i] -eq 0x73 -and $output[$i+1] -eq 0x7A -and $output[$i+2] -eq 0x33 -and $output[$i+3] -eq 0x32) {
        if ($sz32Count -lt 3) {
            $val = $sz32Values[$sz32Count]
            $output[$i+8] = [byte](($val -shr 24) -band 0xFF)
            $output[$i+9] = [byte](($val -shr 16) -band 0xFF)
            $output[$i+10] = [byte](($val -shr 8) -band 0xFF)
            $output[$i+11] = [byte]($val -band 0xFF)
        }
        $sz32Count++
    }
}

# Update of32 entries in footer
$of32Count = 0
for ($i = $footerStartInOutput; $i -lt $output.Length - 12; $i++) {
    if ($output[$i] -eq 0x6F -and $output[$i+1] -eq 0x66 -and $output[$i+2] -eq 0x33 -and $output[$i+3] -eq 0x32) {
        if ($of32Count -lt 3) {
            $val = $of32Values[$of32Count]
            $output[$i+8] = [byte](($val -shr 24) -band 0xFF)
            $output[$i+9] = [byte](($val -shr 16) -band 0xFF)
            $output[$i+10] = [byte](($val -shr 8) -band 0xFF)
            $output[$i+11] = [byte]($val -band 0xFF)
        }
        $of32Count++
    }
}

[System.IO.File]::WriteAllBytes($outputAmxd, $output)
Write-Host ""
Write-Host "SUCCESS: $outputAmxd ($($output.Length) bytes)"
Copy-Item "$projectDir\looper_cc_config.js" "d:\Ableton\User Library\User Library\Presets\MIDI Effects\Max MIDI Effect\Imported\looper_cc_config.js" -Force
Write-Host "JS copied."

# Verify
Write-Host ""
Write-Host "=== VERIFICATION ==="
Write-Host "Expected dlst at byte: $newDlstByte"
$verifyDlst = -1
for ($i = $output.Length - 400; $i -lt $output.Length - 4; $i++) {
    if ($output[$i] -eq 0x64 -and $output[$i+1] -eq 0x6C -and $output[$i+2] -eq 0x73 -and $output[$i+3] -eq 0x74) {
        $verifyDlst = $i; break
    }
}
Write-Host "Actual dlst at byte: $verifyDlst (match: $($verifyDlst -eq $newDlstByte))"
