param([string]$Python = 'python')
$ErrorActionPreference='Stop'
Set-Location $PSScriptRoot
@"
from pathlib import Path
s=Path('fig.py').read_text(encoding='utf-8-sig').replace('def txt(x,y,s,b=False):','def txt(x,y,s,b=False):\n if y in (60,960):return').replace('gain.png','gain-base.png')
exec(s)
exec(Path('fig2.py').read_text(encoding='utf-8-sig').replace("s=Path('fig.py').read_text(encoding='utf-8-sig')","").replace("gain.png","gain-base.png").replace("compare.png","compare-base.png"))
"@ | & $Python -
if($LASTEXITCODE -ne 0){throw 'Check the analysis files and Python dependencies'}
Add-Type -AssemblyName System.Drawing
foreach($name in 'gain','compare'){
 $im=[Drawing.Bitmap]::new((Resolve-Path "$name-base.png").Path)
 $g=[Drawing.Graphics]::FromImage($im)
 $g.TextRenderingHint=[Drawing.Text.TextRenderingHint]::AntiAliasGridFit
 $fmt=[Drawing.StringFormat]::new();$fmt.Alignment='Center';$fmt.LineAlignment='Center';$fmt.FormatFlags='DirectionRightToLeft'
 $font=[Drawing.Font]::new('B Nazanin',72,[Drawing.FontStyle]::Bold,[Drawing.GraphicsUnit]::Pixel)
 if($name -eq 'gain'){$title='تغییر امتیاز ‎F1‏ (واحد درصد)';$a='مستطیلی';$b='هان'}else{$title='اختلاف امتیاز ‎F1‏ (‎SUMO − A7‎‏) برحسب واحد درصد';$a='ارزیاب دوم';$b='ارزیاب اول'}
 $g.DrawString($title,$font,[Drawing.Brushes]::Black,[Drawing.PointF]::new(900,57),$fmt)
 $g.DrawString($a,$font,[Drawing.Brushes]::Black,[Drawing.PointF]::new(750,955),$fmt)
 $g.DrawString($b,$font,[Drawing.Brushes]::Black,[Drawing.PointF]::new(1310,955),$fmt)
 $g.Dispose();$im.Save((Join-Path $PWD ($name+'7.png')),[Drawing.Imaging.ImageFormat]::Png);$im.Dispose()
}
