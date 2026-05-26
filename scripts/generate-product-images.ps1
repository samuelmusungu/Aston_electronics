Add-Type -AssemblyName System.Drawing

$root = Split-Path -Parent $PSScriptRoot
$outDir = Join-Path $root "public\images"
New-Item -ItemType Directory -Force -Path $outDir | Out-Null

$products = @(
  @{ File = "powerbank-10k.jpg"; Name = "10000mAh Slim Power Bank"; Kind = "powerbank"; Color = "#111827"; Accent = "#22c55e" },
  @{ File = "charger-20w.jpg"; Name = "20W USB-C Fast Charger"; Kind = "charger"; Color = "#f8fafc"; Accent = "#0f172a" },
  @{ File = "strap-apple.jpg"; Name = "Apple Watch Sport Strap"; Kind = "strap"; Color = "#0f172a"; Accent = "#f97316" },
  @{ File = "cable-typec.jpg"; Name = "Braided Type-C Cable"; Kind = "cable"; Color = "#334155"; Accent = "#38bdf8" },
  @{ File = "case-tecno.jpg"; Name = "Clear Bumper Case"; Kind = "case"; Color = "#dbeafe"; Accent = "#2563eb" },
  @{ File = "headphones-jbl.jpg"; Name = "JBL Tune 510BT Headphones"; Kind = "headphones"; Color = "#111827"; Accent = "#ef4444" },
  @{ File = "cable-lightning.jpg"; Name = "Lightning Cable MFi"; Kind = "cable"; Color = "#e5e7eb"; Accent = "#64748b" },
  @{ File = "holder-car.jpg"; Name = "Magnetic Car Mount"; Kind = "mount"; Color = "#111827"; Accent = "#f59e0b" },
  @{ File = "powerbank-20k.jpg"; Name = "Oraimo 20000mAh Power Bank"; Kind = "powerbank"; Color = "#064e3b"; Accent = "#84cc16" },
  @{ File = "earbuds-oraimo.jpg"; Name = "Oraimo FreePods 4 TWS"; Kind = "earbuds"; Color = "#f8fafc"; Accent = "#16a34a" },
  @{ File = "speaker-oraimo.jpg"; Name = "Oraimo SoundGo 2 Speaker"; Kind = "speaker"; Color = "#111827"; Accent = "#22c55e" },
  @{ File = "case-samsung.jpg"; Name = "Silicone Case Samsung A54"; Kind = "case"; Color = "#0f766e"; Accent = "#99f6e4" },
  @{ File = "case-iphone.jpg"; Name = "Spigen Tough Armor iPhone 15"; Kind = "case"; Color = "#1f2937"; Accent = "#facc15" },
  @{ File = "glass-iphone.jpg"; Name = "Tempered Glass iPhone 15"; Kind = "glass"; Color = "#e0f2fe"; Accent = "#0284c7" },
  @{ File = "glass-samsung.jpg"; Name = "Tempered Glass Samsung"; Kind = "glass"; Color = "#ede9fe"; Accent = "#7c3aed" },
  @{ File = "earphones-wired.jpg"; Name = "Wired Earphones with Mic"; Kind = "earphones"; Color = "#f8fafc"; Accent = "#111827" }
)

function HexToColor($hex) {
  return [System.Drawing.ColorTranslator]::FromHtml($hex)
}

function New-Pen($hex, $width) {
  return New-Object System.Drawing.Pen (HexToColor $hex), $width
}

function New-Brush($hex) {
  return New-Object System.Drawing.SolidBrush (HexToColor $hex)
}

function Draw-RoundedRectangle($graphics, $pen, $brush, [float]$x, [float]$y, [float]$w, [float]$h, [float]$r) {
  $path = New-Object System.Drawing.Drawing2D.GraphicsPath
  $d = $r * 2
  $path.AddArc($x, $y, $d, $d, 180, 90)
  $path.AddArc($x + $w - $d, $y, $d, $d, 270, 90)
  $path.AddArc($x + $w - $d, $y + $h - $d, $d, $d, 0, 90)
  $path.AddArc($x, $y + $h - $d, $d, $d, 90, 90)
  $path.CloseFigure()
  if ($brush) { $graphics.FillPath($brush, $path) }
  if ($pen) { $graphics.DrawPath($pen, $path) }
  $path.Dispose()
}

function Draw-Product($g, $product) {
  $main = $product.Color
  $accent = $product.Accent
  $white = "#ffffff"
  $dark = "#111827"
  $muted = "#94a3b8"

  switch ($product.Kind) {
    "powerbank" {
      Draw-RoundedRectangle $g (New-Pen $dark 5) (New-Brush $main) 245 170 410 500 44
      Draw-RoundedRectangle $g $null (New-Brush $accent) 290 230 320 22 11
      Draw-RoundedRectangle $g $null (New-Brush "#e2e8f0") 310 300 280 28 14
      Draw-RoundedRectangle $g $null (New-Brush "#e2e8f0") 310 360 220 28 14
      Draw-RoundedRectangle $g $null (New-Brush $accent) 360 610 180 26 13
      $g.FillEllipse((New-Brush $accent), 570, 590, 34, 34)
    }
    "charger" {
      Draw-RoundedRectangle $g (New-Pen $dark 5) (New-Brush $main) 310 230 280 350 32
      $g.FillRectangle((New-Brush $dark), 360, 165, 35, 85)
      $g.FillRectangle((New-Brush $dark), 505, 165, 35, 85)
      Draw-RoundedRectangle $g $null (New-Brush $accent) 385 375 130 62 16
      Draw-RoundedRectangle $g $null (New-Brush "#e2e8f0") 420 394 60 22 8
    }
    "strap" {
      Draw-RoundedRectangle $g (New-Pen $dark 5) (New-Brush $accent) 385 130 130 220 44
      Draw-RoundedRectangle $g (New-Pen $dark 5) (New-Brush $accent) 385 550 130 220 44
      Draw-RoundedRectangle $g (New-Pen $dark 8) (New-Brush $main) 310 310 280 280 58
      Draw-RoundedRectangle $g (New-Pen $accent 6) (New-Brush "#020617") 345 345 210 210 40
      $g.DrawString("09:41", (New-Object System.Drawing.Font "Arial", 30, ([System.Drawing.FontStyle]::Bold)), (New-Brush $white), 392, 430)
    }
    "cable" {
      $pen = New-Pen $main 24
      $g.DrawBezier($pen, 180, 500, 250, 220, 610, 230, 700, 500)
      $g.DrawBezier($pen, 210, 540, 340, 710, 560, 690, 690, 540)
      Draw-RoundedRectangle $g (New-Pen $dark 4) (New-Brush $accent) 145 455 105 120 18
      Draw-RoundedRectangle $g (New-Pen $dark 4) (New-Brush $accent) 650 455 105 120 18
      Draw-RoundedRectangle $g $null (New-Brush $white) 176 492 42 48 10
      Draw-RoundedRectangle $g $null (New-Brush $white) 685 496 36 40 9
    }
    "case" {
      Draw-RoundedRectangle $g (New-Pen $dark 6) (New-Brush $main) 285 130 330 620 48
      Draw-RoundedRectangle $g (New-Pen $white 5) $null 330 190 240 500 32
      $g.FillEllipse((New-Brush $dark), 330, 175, 75, 75)
      $g.FillEllipse((New-Brush $accent), 350, 195, 35, 35)
      Draw-RoundedRectangle $g $null (New-Brush $accent) 380 650 140 18 9
    }
    "headphones" {
      $pen = New-Pen $main 34
      $g.DrawArc($pen, 270, 130, 360, 380, 200, 140)
      Draw-RoundedRectangle $g (New-Pen $dark 5) (New-Brush $main) 225 405 140 230 42
      Draw-RoundedRectangle $g (New-Pen $dark 5) (New-Brush $main) 535 405 140 230 42
      Draw-RoundedRectangle $g $null (New-Brush $accent) 262 462 66 120 26
      Draw-RoundedRectangle $g $null (New-Brush $accent) 572 462 66 120 26
    }
    "mount" {
      Draw-RoundedRectangle $g (New-Pen $dark 6) (New-Brush $main) 330 185 240 260 36
      $g.FillEllipse((New-Brush $accent), 390, 245, 120, 120)
      Draw-RoundedRectangle $g $null (New-Brush $dark) 420 435 60 190 18
      Draw-RoundedRectangle $g (New-Pen $dark 5) (New-Brush $accent) 290 620 320 56 28
    }
    "earbuds" {
      Draw-RoundedRectangle $g (New-Pen $dark 5) (New-Brush $main) 270 430 360 190 50
      Draw-RoundedRectangle $g $null (New-Brush $accent) 325 475 250 18 9
      Draw-RoundedRectangle $g (New-Pen $dark 5) (New-Brush $main) 315 200 90 240 42
      Draw-RoundedRectangle $g (New-Pen $dark 5) (New-Brush $main) 495 200 90 240 42
      $g.FillEllipse((New-Brush $accent), 340, 230, 40, 40)
      $g.FillEllipse((New-Brush $accent), 520, 230, 40, 40)
    }
    "speaker" {
      Draw-RoundedRectangle $g (New-Pen $dark 6) (New-Brush $main) 210 315 480 235 56
      $g.FillEllipse((New-Brush "#020617"), 260, 355, 150, 150)
      $g.FillEllipse((New-Brush "#020617"), 490, 355, 150, 150)
      $g.FillEllipse((New-Brush $accent), 310, 405, 50, 50)
      $g.FillEllipse((New-Brush $accent), 540, 405, 50, 50)
    }
    "glass" {
      Draw-RoundedRectangle $g (New-Pen $accent 7) (New-Brush "#eff6ff") 305 115 290 650 42
      Draw-RoundedRectangle $g (New-Pen $white 6) $null 335 160 230 560 30
      $g.DrawLine((New-Pen $white 10), 360, 205, 540, 620)
      $g.DrawLine((New-Pen $white 6), 420, 180, 555, 485)
    }
    "earphones" {
      $pen = New-Pen $accent 16
      $g.DrawBezier($pen, 350, 330, 210, 470, 320, 640, 450, 700)
      $g.DrawBezier($pen, 550, 330, 690, 470, 580, 640, 450, 700)
      Draw-RoundedRectangle $g (New-Pen $dark 4) (New-Brush $main) 285 220 120 135 40
      Draw-RoundedRectangle $g (New-Pen $dark 4) (New-Brush $main) 495 220 120 135 40
      $g.FillEllipse((New-Brush $accent), 335, 275, 40, 40)
      $g.FillEllipse((New-Brush $accent), 525, 275, 40, 40)
      Draw-RoundedRectangle $g $null (New-Brush $accent) 410 530 80 135 22
    }
  }
}

foreach ($product in $products) {
  $bitmap = New-Object System.Drawing.Bitmap 900, 900
  $g = [System.Drawing.Graphics]::FromImage($bitmap)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit

  $bg = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
    (New-Object System.Drawing.Rectangle 0, 0, 900, 900),
    (HexToColor "#f8fafc"),
    (HexToColor "#dbeafe"),
    35
  )
  $g.FillRectangle($bg, 0, 0, 900, 900)
  $g.FillEllipse((New-Brush "#ffffff"), 80, 90, 740, 740)
  $g.FillEllipse((New-Brush "#e2e8f0"), 260, 710, 380, 45)

  Draw-Product $g $product

  $titleFont = New-Object System.Drawing.Font "Arial", 25, ([System.Drawing.FontStyle]::Bold)
  $subFont = New-Object System.Drawing.Font "Arial", 16, ([System.Drawing.FontStyle]::Regular)
  $center = New-Object System.Drawing.StringFormat
  $center.Alignment = [System.Drawing.StringAlignment]::Center
  $g.DrawString($product.Name, $titleFont, (New-Brush "#0f172a"), (New-Object System.Drawing.RectangleF 90, 785, 720, 45), $center)
  $g.DrawString("Aston Electronics", $subFont, (New-Brush "#475569"), (New-Object System.Drawing.RectangleF 90, 830, 720, 30), $center)

  $path = Join-Path $outDir $product.File
  $bitmap.Save($path, [System.Drawing.Imaging.ImageFormat]::Jpeg)

  $center.Dispose()
  $titleFont.Dispose()
  $subFont.Dispose()
  $bg.Dispose()
  $g.Dispose()
  $bitmap.Dispose()
}
