param(
    [string]$MissionDirectory = $PSScriptRoot
)

$ErrorActionPreference = "Stop"

$questSourceDirectory = Join-Path $MissionDirectory "quests"
$generatedDirectory = Join-Path $MissionDirectory "rpg\generated"
$generatedQuestDirectory = Join-Path $generatedDirectory "quests"

function ConvertTo-SqfString {
    param([string]$Value)

    return '"' + $Value.Replace('"', '""') + '"'
}

function ConvertTo-SqfInteger {
    param(
        [object]$Value,
        [string]$FieldName,
        [string]$ManifestPath
    )

    if ($Value -is [bool]) {
        throw "$ManifestPath`: '$FieldName' must be a non-negative integer."
    }

    $number = 0.0
    $parsed = [double]::TryParse(
        [string]$Value,
        [System.Globalization.NumberStyles]::Number,
        [System.Globalization.CultureInfo]::InvariantCulture,
        [ref]$number
    )

    if (-not $parsed -or $number -lt 0 -or $number -ne [Math]::Floor($number)) {
        throw "$ManifestPath`: '$FieldName' must be a non-negative integer."
    }

    return [long]$number
}

# Returns an exported Eden trigger as SQF: [position, area, activation, condition, timeout].
# It always repeats, because a world layer comes and goes.
function Get-WorldTrigger {
    param(
        [string]$QuestScript,
        [string]$TriggerName,
        [string]$ManifestPath
    )

    $assignment = [regex]::Match($QuestScript, '(?m)^\s*' + [regex]::Escape($TriggerName) + '\s*=\s*_this\s*;')
    $start = $QuestScript.LastIndexOf("createTrigger", $assignment.Index)
    if ($start -ge 0) {
        # The attributes stand before or after the variable name, up to the end of the block.
        $end = [regex]::Match($QuestScript.Substring($start), '(?m)^\};').Index
        $block = $QuestScript.Substring($start, [Math]::Max($end, $assignment.Index - $start))
        $sqfString = '"(?:[^"]|"")*"'
        $position = [regex]::Match($block, '^createTrigger\s*\[[^\[]*(\[[^\[\]]*\])', 'IgnoreCase')
        $area = [regex]::Match($block, 'setTriggerArea\s*(\[[^\[\]]*\])', 'IgnoreCase')
        if ($position.Success -and $area.Success) {
            $activation = '["NONE", "PRESENT", true]'
            $match = [regex]::Match($block, "setTriggerActivation\s*\[\s*($sqfString)\s*,\s*($sqfString)", 'IgnoreCase')
            if ($match.Success) {
                $activation = '[{0}, {1}, true]' -f $match.Groups[1].Value, $match.Groups[2].Value
            }
            $condition = '"this"'
            $match = [regex]::Match($block, "setTriggerStatements\s*\[\s*($sqfString)", 'IgnoreCase')
            if ($match.Success) {
                $condition = $match.Groups[1].Value
            }
            $timeout = '[0, 0, 0, false]'
            $match = [regex]::Match($block, 'setTriggerTimeout\s*(\[[^\[\]]*\])', 'IgnoreCase')
            if ($match.Success) {
                $timeout = $match.Groups[1].Value
            }
            return '[{0}, {1}, {2}, {3}, {4}]' -f $position.Groups[1].Value, $area.Groups[1].Value, $activation, $condition, $timeout
        }
    }
    throw "$ManifestPath`: could not read the area of trigger '$TriggerName' from the Eden export."
}

$quests = @()
if (Test-Path -LiteralPath $questSourceDirectory) {
    foreach ($directory in Get-ChildItem -LiteralPath $questSourceDirectory -Directory | Sort-Object Name) {
        $manifestPath = Join-Path $directory.FullName "quest.json"
        $scriptPath = Join-Path $directory.FullName "quest.sqf"
        $resumeScriptPath = Join-Path $directory.FullName "resume.sqf"

        if (-not (Test-Path -LiteralPath $manifestPath -PathType Leaf)) {
            throw "Missing quest manifest: $manifestPath"
        }
        if (-not (Test-Path -LiteralPath $scriptPath -PathType Leaf)) {
            throw "Missing quest script: $scriptPath"
        }

        $questScript = Get-Content -LiteralPath $scriptPath -Raw
        if ($questScript -match '\bselectPlayer\b') {
            throw "$scriptPath`: remove player units from the quest export; it contains 'selectPlayer', which would switch the local player when the quest starts."
        }

        $manifest = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json
        $properties = @($manifest.PSObject.Properties.Name)
        foreach ($requiredField in @("id", "name", "requires", "minProgress", "progressReward")) {
            if ($properties -notcontains $requiredField) {
                throw "$manifestPath`: missing required field '$requiredField'."
            }
        }

        $id = [string]$manifest.id
        if ($id -notmatch '^[a-z0-9][a-z0-9_-]*$') {
            throw "$manifestPath`: id must use lowercase letters, digits, underscores, or hyphens."
        }
        if ($id -ne $directory.Name) {
            throw "$manifestPath`: id '$id' must match its folder name '$($directory.Name)'."
        }
        if ([string]::IsNullOrWhiteSpace([string]$manifest.name) -or
            [string]$manifest.name -match '[\r\n]') {
            throw "$manifestPath`: name must be a non-empty single-line string."
        }
        if ($manifest.requires -isnot [System.Array]) {
            throw "$manifestPath`: 'requires' must be a JSON array of quest ids."
        }

        $requirements = @()
        foreach ($requirement in $manifest.requires) {
            $requiredId = [string]$requirement
            if ($requiredId -notmatch '^[a-z0-9][a-z0-9_-]*$') {
                throw "$manifestPath`: invalid prerequisite id '$requiredId'."
            }
            if ($requirements -contains $requiredId) {
                throw "$manifestPath`: duplicate prerequisite '$requiredId'."
            }
            if ($requiredId -eq $id) {
                throw "$manifestPath`: a quest cannot require itself."
            }
            $requirements += $requiredId
        }

        $spawnSets = @()
        if ($properties -contains "spawnSets") {
            if ($manifest.spawnSets -isnot [System.Array] -or $manifest.spawnSets.Count -eq 0) {
                throw "$manifestPath`: 'spawnSets' must be a non-empty JSON array."
            }

            $spawnSetIds = @()
            $spawnLayerNames = @()
            foreach ($spawnSet in $manifest.spawnSets) {
                $spawnSetProperties = @($spawnSet.PSObject.Properties.Name)
                foreach ($requiredField in @("id", "layer", "trigger")) {
                    if ($spawnSetProperties -notcontains $requiredField) {
                        throw "$manifestPath`: every spawn set needs '$requiredField'."
                    }
                }

                $spawnSetId = [string]$spawnSet.id
                if ($spawnSetId -notmatch '^[a-z0-9][a-z0-9_-]*$') {
                    throw "$manifestPath`: invalid spawn-set id '$spawnSetId'."
                }
                if ($spawnSetIds -contains $spawnSetId) {
                    throw "$manifestPath`: duplicate spawn-set id '$spawnSetId'."
                }
                $spawnSetIds += $spawnSetId

                if ($spawnSet.layer -isnot [string]) {
                    throw "$manifestPath`: 'spawnSets.layer' must be a non-empty exported Eden layer name."
                }
                $layerName = [string]$spawnSet.layer
                if ([string]::IsNullOrWhiteSpace($layerName)) {
                    throw "$manifestPath`: 'spawnSets.layer' must be a non-empty exported Eden layer name."
                }
                if ($spawnLayerNames -contains $layerName) {
                    throw "$manifestPath`: layer '$layerName' is assigned to more than one spawn set."
                }
                $spawnLayerNames += $layerName

                $layerWhitelistCheck = '"(' + [regex]::Escape($layerName) + ')"\s+in\s+_layerWhiteList\b'
                $layerMatch = [regex]::Match($questScript, $layerWhitelistCheck, 'IgnoreCase')
                if (-not $layerMatch.Success) {
                    throw "$manifestPath`: layer '$layerName' was not found in the Eden export's layer whitelist checks."
                }
                # The export compares names case-sensitively, so use its spelling.
                $layerName = $layerMatch.Groups[1].Value

                $triggerName = [string]$spawnSet.trigger
                if ($triggerName -notin @("", "manual")) {
                    $triggerPrefix = "RPG_quest_${id}_"
                    if ($triggerName -notmatch ('^' + [regex]::Escape($triggerPrefix) + '[A-Za-z0-9_]+$')) {
                        throw "$manifestPath`: trigger variables must start with '$triggerPrefix' to avoid cross-quest name collisions."
                    }

                    $triggerAssignment = '(?m)^\s*' + [regex]::Escape($triggerName) + '\s*=\s*_this\s*;'
                    if ($questScript -notmatch $triggerAssignment) {
                        throw "$manifestPath`: trigger variable '$triggerName' was not found in the Eden export."
                    }
                }

                # A world layer spawns through its trigger without the quest, before that trigger
                # exists, so the runtime gets a copy of it from the export.
                $worldTrigger = "[]"
                if ($spawnSetProperties -contains "world") {
                    if ($spawnSet.world -isnot [bool]) {
                        throw "$manifestPath`: 'spawnSets.world' must be a boolean."
                    }
                    if ($spawnSet.world) {
                        if ($triggerName -in @("", "manual")) {
                            throw "$manifestPath`: world layer '$layerName' needs a named trigger, which says when it appears."
                        }
                        $worldTrigger = Get-WorldTrigger $questScript $triggerName $manifestPath
                    }
                }

                $spawnSets += [pscustomobject]@{
                    Id           = $spawnSetId
                    Layer        = $layerName
                    Trigger      = $triggerName
                    WorldTrigger = $worldTrigger
                }
            }

            # Anything outside the declared layers never spawns, which is easy to miss in Eden.
            $exportedLayers = [regex]::Matches($questScript, '"([^"]+)"\s+in\s+_layerWhiteList\b', 'IgnoreCase') |
                ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique
            foreach ($exportedLayer in $exportedLayers) {
                if ($spawnLayerNames -notcontains $exportedLayer) {
                    Write-Warning "$manifestPath`: Eden layer '$exportedLayer' has no spawn set and will never spawn."
                }
            }
            if ($questScript -match 'if\s*\(_layerRoot\)') {
                Write-Warning "$scriptPath`: some Eden objects are not in any layer and will never spawn."
            }
        }
        else {
            $spawnSets += [pscustomobject]@{
                Id           = "all"
                Layer        = -1
                Trigger      = ""
                WorldTrigger = "[]"
            }
        }

        if (@($spawnSets | Where-Object { $_.Trigger -notin @("", "manual") }).Count -gt 0 -and
            @($spawnSets | Where-Object { $_.Trigger -eq "" }).Count -eq 0) {
            throw "$manifestPath`: trigger-bound spawn sets require at least one start-layer spawn set containing their trigger."
        }

        $xpReward = 0
        if ($properties -contains "xpReward") {
            $xpReward = ConvertTo-SqfInteger $manifest.xpReward "xpReward" $manifestPath
        }
        $moneyReward = 0
        if ($properties -contains "moneyReward") {
            $moneyReward = ConvertTo-SqfInteger $manifest.moneyReward "moneyReward" $manifestPath
        }
        if ($properties -contains "rewardPolicy") {
            throw "$manifestPath`: 'rewardPolicy' is no longer supported; all online players receive quest rewards."
        }
        $briefing = ""
        if ($properties -contains "briefing") {
            if ($manifest.briefing -isnot [string]) {
                throw "$manifestPath`: briefing must be a string."
            }
            $briefing = [string]$manifest.briefing
            if ($briefing -match '[\r\n]' -or $briefing.Length -gt 120) {
                throw "$manifestPath`: briefing must be a single line of at most 120 characters."
            }
        }
        $allowCancel = $false
        if ($properties -contains "allowCancel") {
            if ($manifest.allowCancel -isnot [bool]) {
                throw "$manifestPath`: allowCancel must be a boolean."
            }
            $allowCancel = [bool]$manifest.allowCancel
        }
        $completeOnClear = $false
        if ($properties -contains "completeOnClear") {
            if ($manifest.completeOnClear -isnot [bool]) {
                throw "$manifestPath`: completeOnClear must be a boolean."
            }
            $completeOnClear = [bool]$manifest.completeOnClear
            if ($completeOnClear -and @($spawnSets | Where-Object { $_.WorldTrigger -ne "[]" }).Count -eq 0) {
                throw "$manifestPath`: completeOnClear needs at least one spawn set with 'world': true."
            }
        }
        $initScriptPath = Join-Path $directory.FullName "init.sqf"
        $initScriptToBuild = ""
        if (Test-Path -LiteralPath $initScriptPath -PathType Leaf) {
            if ((Get-Content -LiteralPath $initScriptPath -Raw) -match 'selectPlayer') {
                throw "$initScriptPath`: remove player units from the init export; it contains 'selectPlayer'."
            }
            $initScriptToBuild = $initScriptPath
        }
        $stepsScriptPath = Join-Path $directory.FullName "steps.sqf"
        $stepsScriptToBuild = ""
        if (Test-Path -LiteralPath $stepsScriptPath -PathType Leaf) {
            $stepsScriptToBuild = $stepsScriptPath
        }
        $resumeScriptToBuild = ""
        if (Test-Path -LiteralPath $resumeScriptPath -PathType Leaf) {
            $resumeScriptToBuild = $resumeScriptPath
        }

        $audioDirectory = Join-Path $directory.FullName "audio"
        $audioToBuild = ""
        if (Test-Path -LiteralPath $audioDirectory -PathType Container) {
            $audioToBuild = $audioDirectory
        }

        $quests += [pscustomobject]@{
            Id             = $id
            AudioDirectory = $audioToBuild
            Name           = [string]$manifest.name
            Requires       = $requirements
            MinProgress    = ConvertTo-SqfInteger $manifest.minProgress "minProgress" $manifestPath
            ProgressReward = ConvertTo-SqfInteger $manifest.progressReward "progressReward" $manifestPath
            XpReward       = $xpReward
            MoneyReward    = $moneyReward
            Briefing       = $briefing
            AllowCancel    = $allowCancel
            CompleteOnClear = $completeOnClear
            SpawnSets      = $spawnSets
            ScriptPath     = $scriptPath
            ResumeScriptPath = $resumeScriptToBuild
            InitScriptPath = $initScriptToBuild
            StepsScriptPath = $stepsScriptToBuild
        }
    }
}

$questById = @{}
foreach ($quest in $quests) {
    if ($questById.ContainsKey($quest.Id)) {
        throw "Duplicate quest id '$($quest.Id)'."
    }
    $questById[$quest.Id] = $quest
}

foreach ($quest in $quests) {
    foreach ($requiredId in $quest.Requires) {
        if (-not $questById.ContainsKey($requiredId)) {
            throw "Quest '$($quest.Id)' requires unknown quest '$requiredId'."
        }
    }
}

function Visit-Quest {
    param(
        [string]$Id,
        [System.Collections.Generic.HashSet[string]]$Visiting,
        [System.Collections.Generic.HashSet[string]]$Visited
    )

    if ($Visited.Contains($Id)) {
        return
    }
    if (-not $Visiting.Add($Id)) {
        throw "Quest prerequisite cycle detected at '$Id'."
    }

    foreach ($requiredId in $questById[$Id].Requires) {
        Visit-Quest -Id $requiredId -Visiting $Visiting -Visited $Visited
    }

    [void]$Visiting.Remove($Id)
    [void]$Visited.Add($Id)
}

$visiting = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
$visited = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
foreach ($quest in $quests) {
    Visit-Quest -Id $quest.Id -Visiting $visiting -Visited $visited
}

New-Item -ItemType Directory -Force -Path $generatedQuestDirectory | Out-Null
$generatedAudioDirectory = Join-Path $generatedDirectory "audio"
if (Test-Path -LiteralPath $generatedAudioDirectory) {
    Remove-Item -LiteralPath $generatedAudioDirectory -Recurse -Force
}
foreach ($quest in $quests) {
    $questOutputDirectory = Join-Path $generatedQuestDirectory $quest.Id
    New-Item -ItemType Directory -Force -Path $questOutputDirectory | Out-Null
    if ($quest.AudioDirectory -ne "") {
        $audioOutputDirectory = Join-Path $generatedAudioDirectory $quest.Id
        New-Item -ItemType Directory -Force -Path $audioOutputDirectory | Out-Null
        Copy-Item -Path (Join-Path $quest.AudioDirectory "*") -Destination $audioOutputDirectory -Recurse -Force
    }
    Copy-Item -LiteralPath $quest.ScriptPath -Destination (Join-Path $questOutputDirectory "quest.sqf") -Force
    if ($quest.ResumeScriptPath -ne "") {
        Copy-Item -LiteralPath $quest.ResumeScriptPath -Destination (Join-Path $questOutputDirectory "resume.sqf") -Force
    }
    if ($quest.StepsScriptPath -ne "") {
        Copy-Item -LiteralPath $quest.StepsScriptPath -Destination (Join-Path $questOutputDirectory "steps.sqf") -Force
    }
            if ($quest.InitScriptPath -ne "") {
                Copy-Item -LiteralPath $quest.InitScriptPath -Destination (Join-Path $questOutputDirectory "init.sqf") -Force
            }
}

$registryLines = @(
    "// Generated by build.ps1. Edit quest manifests, not this file."
    "RPG_questDefinitions = ["
)
for ($index = 0; $index -lt $quests.Count; $index++) {
    $quest = $quests[$index]
    $sqfRequirements = (@($quest.Requires | ForEach-Object { ConvertTo-SqfString $_ }) -join ", ")
    $sqfSpawnSets = (@($quest.SpawnSets | ForEach-Object {
        $layerLiteral = $_.Layer
        if ($layerLiteral -is [string]) {
            $layerLiteral = ConvertTo-SqfString $layerLiteral
        }
        '[{0}, {1}, {2}, {3}]' -f `
            (ConvertTo-SqfString $_.Id), `
            $layerLiteral, `
            (ConvertTo-SqfString $_.Trigger), `
            $_.WorldTrigger
    }) -join ", ")
    $resumePath = ""
    if ($quest.ResumeScriptPath -ne "") {
        $resumePath = "rpg\generated\quests\$($quest.Id)\resume.sqf"
    }
    $initPath = ""
    if ($quest.InitScriptPath -ne "") {
        $initPath = "rpg\generated\quests\$($quest.Id)\init.sqf"
    }
    $stepsPath = ""
    if ($quest.StepsScriptPath -ne "") {
        $stepsPath = "rpg\generated\quests\$($quest.Id)\steps.sqf"
    }
    $allowCancelLiteral = "false"
    if ($quest.AllowCancel) {
        $allowCancelLiteral = "true"
    }
    $completeOnClearLiteral = "false"
    if ($quest.CompleteOnClear) {
        $completeOnClearLiteral = "true"
    }
    $questLine = '    [{0}, {1}, [{2}], {3}, {4}, {5}, {6}, {7}, [{8}], {9}, {10}, {11}, {12}, {13}, {14}]' -f `
        (ConvertTo-SqfString $quest.Id), `
        (ConvertTo-SqfString $quest.Name), `
        $sqfRequirements, `
        $quest.MinProgress, `
        $quest.ProgressReward, `
        $quest.XpReward, `
        $quest.MoneyReward, `
        (ConvertTo-SqfString "rpg\generated\quests\$($quest.Id)\quest.sqf"), `
        $sqfSpawnSets, `
        (ConvertTo-SqfString $resumePath), `
        (ConvertTo-SqfString $quest.Briefing), `
        (ConvertTo-SqfString $initPath), `
        $allowCancelLiteral, `
        (ConvertTo-SqfString $stepsPath), `
        $completeOnClearLiteral

    if ($index -lt $quests.Count - 1) {
        $questLine += ","
    }
    $registryLines += $questLine
}
$registryLines += "];"

$registryPath = Join-Path $generatedDirectory "questRegistry.sqf"
$utf8WithoutBom = New-Object System.Text.UTF8Encoding -ArgumentList $false
[System.IO.File]::WriteAllLines($registryPath, [string[]]$registryLines, $utf8WithoutBom)
Write-Host "Built $($quests.Count) quest(s). Registry: $registryPath"
