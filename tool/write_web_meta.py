# -*- coding: utf-8 -*-
from pathlib import Path

index = """<!DOCTYPE html>
<html lang="ko">
<head>
  <base href="$FLUTTER_BASE_HREF">
  <meta charset="UTF-8">
  <meta content="IE=Edge" http-equiv="X-UA-Compatible">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="description" content="자동차와 농기계의 점검주기, 소모품, 정비이력, 고장증상과 계절별 관리를 제공하는 통합 관리 플랫폼">
  <meta name="theme-color" content="#1E5AA8">
  <meta property="og:title" content="SotongCar 자동차·농기계 관리정보">
  <meta property="og:description" content="자동차와 농기계의 점검주기, 소모품, 정비이력, 고장증상과 계절별 관리를 제공하는 통합 관리 플랫폼">
  <meta property="og:type" content="website">
  <meta name="mobile-web-app-capable" content="yes">
  <meta name="apple-mobile-web-app-status-bar-style" content="black">
  <meta name="apple-mobile-web-app-title" content="SotongCar">
  <link rel="apple-touch-icon" href="icons/sotong-car-apple-180.png">
  <link rel="icon" type="image/png" sizes="32x32" href="sotong-car-favicon.png"/>
  <link rel="icon" type="image/svg+xml" href="icons/sotong-car-icon.svg"/>
  <title>SotongCar 자동차·농기계 관리정보</title>
  <link rel="manifest" href="manifest.json">
  <style>
    body { margin: 0; background: #0B1F3A; }
  </style>
</head>
<body>
  <script src="flutter_bootstrap.js" async></script>
</body>
</html>
"""

manifest = """{
  "name": "SotongCar 자동차·농기계 관리정보",
  "short_name": "SotongCar",
  "start_url": ".",
  "display": "standalone",
  "background_color": "#0B1F3A",
  "theme_color": "#1E5AA8",
  "description": "자동차와 농기계의 점검주기, 소모품, 정비이력, 고장증상과 계절별 관리를 제공하는 통합 관리 플랫폼",
  "orientation": "any",
  "prefer_related_applications": false,
  "icons": [
    {"src": "icons/sotong-car-192.png", "sizes": "192x192", "type": "image/png", "purpose": "any"},
    {"src": "icons/sotong-car-512.png", "sizes": "512x512", "type": "image/png", "purpose": "any"},
    {"src": "icons/sotong-car-maskable-192.png", "sizes": "192x192", "type": "image/png", "purpose": "maskable"},
    {"src": "icons/sotong-car-maskable-512.png", "sizes": "512x512", "type": "image/png", "purpose": "maskable"}
  ]
}
"""

root = Path(__file__).resolve().parents[1]
(root / "web" / "index.html").write_text(index, encoding="utf-8")
(root / "web" / "manifest.json").write_text(manifest, encoding="utf-8")
print("ok")
