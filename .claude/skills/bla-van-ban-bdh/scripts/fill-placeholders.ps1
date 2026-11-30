param([string]$doc,[string]$spec='',[string]$out='',[int]$tabNo=0,[switch]$list)
$J = Get-Content -Raw -Encoding UTF8 $doc | ConvertFrom-Json
$tabsAll = $J.content.tabs
if($list){ foreach($t in $tabsAll){ "TAB " + $t.tabProperties.tabId + " = " + $t.tabProperties.title } }
$T = $tabsAll[$tabNo]
$tabIdStr = $T.tabProperties.tabId
$sb = New-Object System.Text.StringBuilder
$ix = New-Object System.Collections.Generic.List[int]
function Walk($els){
  foreach($e in $els){
    if($e.paragraph){ foreach($r in $e.paragraph.elements){ if($r.textRun){ $c=$r.textRun.content; $s=[int]$r.startIndex; for($k=0;$k -lt $c.Length;$k++){ [void]$sb.Append($c[$k]); $ix.Add($s+$k) } } } }
    elseif($e.table){ foreach($row in $e.table.tableRows){ foreach($cell in $row.tableCells){ Walk $cell.content } } }
  }
}
Walk $T.documentTab.body.content
$text = $sb.ToString()
if($list){
  $m=[regex]::Matches($text,'\[ *\]'); $n=0
  foreach($x in $m){ $a=[Math]::Max(0,$x.Index-40); "#$n @" + $ix[$x.Index] + " :: " + ($text.Substring($a,[Math]::Min(80,$text.Length-$a)) -replace "`n",' / '); $n++ }
  "REV " + $J.content.revisionId
  return
}
$S = Get-Content -Raw -Encoding UTF8 $spec | ConvertFrom-Json
$ops = @()
foreach($it in $S.items){
  $pos=@(); $p=0
  while(($p=$text.IndexOf($it.find,$p)) -ge 0){ $pos+=$p; $p+=$it.find.Length }
  if($pos.Count -le $it.nth){ throw "Not found: $($it.find) nth $($it.nth)" }
  $st=$pos[$it.nth]
  $ops += [pscustomobject]@{s=$ix[$st]; e=$ix[$st+$it.find.Length-1]+1; r=$it.repl}
}
$ops = $ops | Sort-Object s -Descending
$reqs=@()
foreach($o in $ops){
  $reqs += @{deleteContentRange=@{range=@{startIndex=$o.s;endIndex=$o.e;tabId=$tabIdStr}}}
  if($o.r -ne ''){ $reqs += @{insertText=@{location=@{index=$o.s;tabId=$tabIdStr};text=$o.r}} }
}
foreach($d in $S.deleteTabs){ $reqs += @{deleteTab=@{tabId=$d}} }
ConvertTo-Json -InputObject @($reqs) -Depth 10 | Out-File -Encoding utf8 $out
"ops=$($ops.Count) reqs=$($reqs.Count) rev=$($J.content.revisionId)"
