param([string]$DocJson, [string]$SpecPath, [string]$OutPath)
# Dung request Google Docs API (batchUpdate) thay chuoi theo regex trong tung doan.
# DocJson : file JSON ket qua read_doc (connector Google Docs) - {content:{tabs:[...]}}
# SpecPath: JSON UTF-8, mang cac phan tu:
#   {tab, p, re, n, repl, tail}
#     tab  = tabId (VD "t.0")
#     p    = startIndex cua doan van (lay tu DocJson)
#     re   = regex tim trong noi dung doan (VD "[…\\.]{2,}" = dong cham cho dien)
#     n    = lan khop thu n (mac dinh 1)
#     repl = chuoi thay the (co the chua \n de them dong)
#     tail = true: bo nghieng/dam phan sau dau xuong dong dau tien, dong cuoi in dam (dung cho o chu ky)
#   {tab, delrow:{table, row, rowStart}}  -> xoa dong bang (table = startIndex bang, rowStart = startIndex o dau dong)
# OutPath : file JSON mang requests -> dua vao update_doc kem writeControl.requiredRevisionId
$j = Get-Content $DocJson -Raw -Encoding UTF8 | ConvertFrom-Json
$spec = Get-Content $SpecPath -Raw -Encoding UTF8 | ConvertFrom-Json
$paras = @{}
function Walk($tab,$content){ foreach($el in $content){ if($el.paragraph){ $paras["$tab|$($el.startIndex)"] = (($el.paragraph.elements|%{$_.textRun.content}) -join '') } elseif($el.table){ foreach($r in $el.table.tableRows){ foreach($c in $r.tableCells){ Walk $tab $c.content } } } } }
foreach($t in $j.content.tabs){ Walk $t.tabProperties.tabId $t.documentTab.body.content }
$items = New-Object System.Collections.ArrayList
foreach($op in $spec){
  if($op.delrow){ [void]$items.Add([pscustomobject]@{tab=$op.tab; pos=[int]$op.delrow.rowStart; kind='row'; op=$op}); continue }
  $key = "$($op.tab)|$($op.p)"
  if(-not $paras.ContainsKey($key)){ throw "Khong thay doan $key" }
  $txt = $paras[$key]
  $ms = [regex]::Matches($txt, $op.re)
  $n = if($op.n){[int]$op.n}else{1}
  if($ms.Count -lt $n){ throw "Khong khop '$($op.re)' lan $n trong $key : $txt" }
  $m = $ms[$n-1]
  [void]$items.Add([pscustomobject]@{tab=$op.tab; pos=([int]$op.p + $m.Index); len=$m.Length; kind='rep'; op=$op; old=$m.Value})
}
$reqs = New-Object System.Collections.ArrayList
foreach($it in ($items | Sort-Object pos -Descending)){
  $tab=$it.tab
  if($it.kind -eq 'row'){
    [void]$reqs.Add(@{deleteTableRow=@{tableCellLocation=@{tableStartLocation=@{index=[int]$it.op.delrow.table;tabId=$tab};rowIndex=[int]$it.op.delrow.row;columnIndex=0}}}); continue
  }
  $r=[string]$it.op.repl; $L=$r.Length; $s=$it.pos
  if($L -gt 0){ [void]$reqs.Add(@{insertText=@{location=@{index=$s;tabId=$tab};text=$r}}) }
  if($it.len -gt 0){ [void]$reqs.Add(@{deleteContentRange=@{range=@{startIndex=$s+$L;endIndex=$s+$L+$it.len;tabId=$tab}}}) }
  if($it.op.tail){
    $nl = $r.IndexOf("`n"); $ln = $r.LastIndexOf("`n")
    [void]$reqs.Add(@{updateTextStyle=@{range=@{startIndex=$s+$nl+1;endIndex=$s+$L;tabId=$tab};textStyle=@{italic=$false;bold=$false};fields='italic,bold'}})
    if($ln -lt $L-1){ [void]$reqs.Add(@{updateTextStyle=@{range=@{startIndex=$s+$ln+1;endIndex=$s+$L;tabId=$tab};textStyle=@{bold=$true};fields='bold'}}) }
  }
  "{0} @{1}: '{2}' -> '{3}'" -f $tab,$s,$it.old,($r -replace "`n",' | ')
}
(ConvertTo-Json -InputObject $reqs -Depth 12 -Compress) | Out-File $OutPath -Encoding utf8
"requests: " + $reqs.Count
