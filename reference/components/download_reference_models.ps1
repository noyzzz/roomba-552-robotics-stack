$ErrorActionPreference = 'Stop'

$componentDirectory = Split-Path -Parent $MyInvocation.MyCommand.Path

$downloads = @(
    @{
        Name = 'raspberry-pi-5-official-step'
        Uri = 'https://pip-assets.raspberrypi.com/categories/892-raspberry-pi-5/documents/RP-010083-CA-1-rpi-5%203D%20STEP%20-%20No%20Graphics%20small%20file.zip'
    },
    @{
        Name = 'waveshare-ups-module-3s-step'
        Uri = 'https://www.waveshare.com/w/upload/3/38/UPS_Module_3Sstep.zip'
    },
    @{
        Name = 'realsense-d400-depth-cameras-cad'
        Uri = 'https://dev.realsenseai.com/download/41950/'
    }
)

foreach ($download in $downloads) {
    $archivePath = Join-Path $componentDirectory ($download.Name + '.zip')
    $extractPath = Join-Path $componentDirectory $download.Name

    Write-Host "Downloading $($download.Name)..."
    Invoke-WebRequest -Uri $download.Uri -OutFile $archivePath
    Expand-Archive -LiteralPath $archivePath -DestinationPath $extractPath -Force
}

Write-Host 'Reference models downloaded successfully.'

