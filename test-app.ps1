# 测试PotionCraft应用的脚本

Write-Host "🧪 测试PotionCraft应用..." -ForegroundColor Green

# 测试前端
Write-Host "`n📱 测试前端页面..." -ForegroundColor Yellow
try {
    $frontendResponse = Invoke-WebRequest -Uri "http://localhost:8080" -Method GET -TimeoutSec 10
    if ($frontendResponse.StatusCode -eq 200) {
        Write-Host "✅ 前端页面正常 (状态码: $($frontendResponse.StatusCode))" -ForegroundColor Green
    } else {
        Write-Host "❌ 前端页面异常 (状态码: $($frontendResponse.StatusCode))" -ForegroundColor Red
    }
} catch {
    Write-Host "❌ 前端页面无法访问: $($_.Exception.Message)" -ForegroundColor Red
}

# 测试API
Write-Host "`n🔌 测试API端点..." -ForegroundColor Yellow
try {
    $apiResponse = Invoke-WebRequest -Uri "http://localhost:8081/potions" -Method GET -TimeoutSec 10
    if ($apiResponse.StatusCode -eq 200) {
        Write-Host "✅ API端点正常 (状态码: $($apiResponse.StatusCode))" -ForegroundColor Green
        $potions = $apiResponse.Content | ConvertFrom-Json
        Write-Host "📦 找到 $($potions.Count) 个默认药水" -ForegroundColor Cyan
    } else {
        Write-Host "❌ API端点异常 (状态码: $($apiResponse.StatusCode))" -ForegroundColor Red
    }
} catch {
    Write-Host "❌ API端点无法访问: $($_.Exception.Message)" -ForegroundColor Red
}

# 显示容器状态
Write-Host "`n🐳 Docker容器状态:" -ForegroundColor Yellow
docker-compose ps

Write-Host "`n🎯 手动测试建议:" -ForegroundColor Cyan
Write-Host "1. 打开浏览器访问: http://localhost:8080" -ForegroundColor White
Write-Host "2. 如果看到PotionCraft页面，说明前端正常" -ForegroundColor White
Write-Host "3. 尝试添加新药水测试功能" -ForegroundColor White
Write-Host "4. 如果API有问题，检查浏览器开发者工具的网络标签" -ForegroundColor White
