# DroneSim

Стартовый проект Godot 4 на GDScript. В сцене `scenes/main.tscn` видны оранжевый куб с белыми метками X, Y, Z, плоскость и тень. Куб служит для проверки импорта из Blender. Логика симулятора пока отсутствует.

## Запуск из PowerShell

Выполните первый блок в новой сессии PowerShell. Переменные используются во всех командах ниже.

```powershell
Set-Location 'C:\Work\DroneSim'
$godot = 'C:\Users\Cubes\AppData\Local\Programs\Godot\4.8-stable\Godot_v4.8-stable_win64_console.exe'
$editor = 'C:\Users\Cubes\AppData\Local\Programs\Godot\4.8-stable\Godot_v4.8-stable_win64.exe'
$blender = 'C:\Program Files (x86)\Steam\steamapps\common\Blender\blender.exe'
```

Чтобы открыть проект в редакторе, выполните команду и нажмите **F5**. **F8** остановит запущенную сцену.

```powershell
& $editor --editor --path .
```

Для запуска без редактора выполните обе команды. Первая создаёт или обновляет локальный кэш импорта.

```powershell
& $godot --headless --path . --import
& $godot --path .
```

## Инструменты этой машины

| Инструмент | Версия и расположение |
| --- | --- |
| Godot Standard x64 | `4.8.stable.official.6b1d9928d` в `C:\Users\Cubes\AppData\Local\Programs\Godot\4.8-stable` |
| Шаблоны Windows x64 | Debug, Release и их консольные обёртки в `C:\Users\Cubes\AppData\Roaming\Godot\export_templates\4.8.stable` |
| Blender | 5.3.1, Steam, путь указан в переменной `$blender` |
| Git | 2.56.1.windows.2, `C:\Users\Cubes\AppData\Local\Microsoft\WinGet\Packages\Git.MinGit_Microsoft.Winget.Source_8wekyb3d8bbwe\cmd\git.exe` |

В проекте используется Forward+ с Vulkan. На этой машине Godot выбрал NVIDIA GeForce RTX 4070 Ti. При обновлении движка установите шаблоны соответствующей версии. Для текущей установки использованы [официальные файлы Godot 4.8 stable](https://github.com/godotengine/godot-builds/releases/tag/4.8-stable). Архивы редактора и шаблонов проверены по SHA-512.

## Модели и структура

- `scenes/` содержит сцены, `scripts/` — GDScript, `ui/` предназначена для интерфейса.
- `models/source/` хранит исходники Blender. В `models/` лежат экспортированные GLB и параметры импорта Godot.
- `docs/` предназначена для документации. Файлы `.gdignore` исключают документацию, исходники Blender и сборки из импорта Godot.
- `build/` содержит локальные результаты экспорта. Git игнорирует сборки, кэш `.godot/` и резервные копии Blender. Файлы `.import` и `.uid` хранятся в Git.

Открыть модель для редактирования можно так.

```powershell
& $blender '.\models\source\calibration_cube.blend'
```

После сохранения исходника экспортируйте **glTF 2.0** в формате **GLB** с включённой опцией **+Y Up** в `models/calibration_cube.glb`. Для цвета используйте вход **Base Color** узла **Principled BSDF**. Повторите импорт и проверку ниже.

## Проверка проекта и экспорт Windows x64

Пресет `Windows x64` хранится в `export_presets.cfg`. Из корня проекта выполните команды в том же окне PowerShell.

```powershell
& $godot --headless --path . --import
& $godot --headless --path . --quit-after 60 -- --smoke-test

New-Item -ItemType Directory -Force -Path build/windows,build/debug | Out-Null
& $godot --headless --path . --export-release 'Windows x64' 'build/windows/DroneSim.exe'
& $godot --headless --path . --export-debug 'Windows x64' 'build/debug/DroneSim.exe'
& .\build\debug\DroneSim.console.exe --headless --quit-after 60 -- --smoke-test
```

Проверка ищет активную камеру, геометрию куба и два материала с разными базовыми цветами. Успех подтверждают строка `DroneSim smoke test OK` и код выхода 0. Обычный запуск без `--smoke-test` оставляет окно сцены открытым.

Релизная сборка содержит ресурсы внутри EXE. Для запуска дважды щёлкните `build\windows\DroneSim.exe` или выполните команду.

```powershell
& .\build\windows\DroneSim.exe
```

## Локальный Git

Основная ветка — `main`. Удалённый репозиторий `origin` указывает на [приватный DroneSim](https://github.com/cubestalkertube-creator/DroneSim). Проект начат с нуля, история прежней версии хранится отдельно в [DroneSim-Legacy](https://github.com/cubestalkertube-creator/DroneSim-Legacy).

В этом репозитории задана локальная подпись `Cubes <Cubes@localhost>`. Изменить её можно командами `git config --local user.name` и `git config --local user.email`, указав нужные значения.
