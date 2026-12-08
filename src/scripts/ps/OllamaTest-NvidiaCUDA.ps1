
Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;

public static class CudaDiagnostic
{
    [DllImport("nvcuda.dll")]
    public static extern int cuInit(uint flags);

    [DllImport("nvcuda.dll")]
    public static extern int cuDeviceGet(
        out int device, int ordinal);

    [DllImport("nvcuda.dll")]
    public static extern int cuDevicePrimaryCtxRetain(
        out IntPtr context, int device);

    [DllImport("nvcuda.dll")]
    public static extern int cuCtxSetCurrent(
        IntPtr context);

    [DllImport("nvcuda.dll")]
    public static extern int cuMemGetInfo_v2(
        out UIntPtr free, out UIntPtr total);

    [DllImport("nvcuda.dll")]
    public static extern int cuDevicePrimaryCtxRelease_v2(
        int device);
}
"@

Write-Host "=== NVIDIA CUDA Driver Test ===" -ForegroundColor Cyan

function Test-CudaResult($operation, $result) {
    if ($result -ne 0) {
        throw "$operation failed. CUDA error code: $result"
    }

    Write-Host "$operation : SUCCESS" -ForegroundColor Green
}

Test-CudaResult "Initialize CUDA" ([CudaDiagnostic]::cuInit(0))

[int]$device = 0

Test-CudaResult "Get GPU" (
    [CudaDiagnostic]::cuDeviceGet([ref]$device, 0)
)

[IntPtr]$context = [IntPtr]::Zero

Test-CudaResult "Create CUDA context" (
    [CudaDiagnostic]::cuDevicePrimaryCtxRetain(
        [ref]$context, $device
    )
)

try {
    Test-CudaResult "Set CUDA context" (
        [CudaDiagnostic]::cuCtxSetCurrent($context)
    )

    [UIntPtr]$free = [UIntPtr]::Zero
    [UIntPtr]$total = [UIntPtr]::Zero

    Test-CudaResult "Read GPU memory" (
        [CudaDiagnostic]::cuMemGetInfo_v2(
            [ref]$free, [ref]$total
        )
    )

    Write-Host "`n=== GPU Memory ===" -ForegroundColor Cyan

    Write-Host "Total VRAM: $([math]::Round($total.ToUInt64() / 1MB)) MB"
    Write-Host "Free VRAM:  $([math]::Round($free.ToUInt64() / 1MB)) MB"
}
finally {
    [CudaDiagnostic]::cuCtxSetCurrent([IntPtr]::Zero) | Out-Null
    [CudaDiagnostic]::cuDevicePrimaryCtxRelease_v2($device) | Out-Null
}
