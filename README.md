ColorOS 17 For PUI Themed，该主题只为ColorOS 17服务，使用Overlay覆盖系统各类地方，刷入前请安装Meta模块

This theme is only for ColorOS 17 and uses overlay to cover various parts of the system. Please install the Meta module before flashing.

## 설치 파일 만들기 (KernelSU / Magisk / APatch)

GitHub의 **Code → Download ZIP** 파일은 폴더가 한 겹 더 들어가 있어서 KernelSU가 모듈로 인식하지 못합니다. 아래 방법 중 하나로 만든 zip을 설치하세요.

- **GitHub Actions**: main에 푸시하거나 Actions 탭에서 "모듈 zip 빌드"를 실행 → 실행 결과의 Artifacts에서 받기 (받은 파일을 한 번 풀면 설치용 zip이 나옵니다). `v*` 태그를 푸시하면 릴리스에도 첨부됩니다.
- **직접 빌드**: `./build.sh` → `dist/PUI-Theme-ColorOS17-<버전>.zip`

KernelSU는 `system/` 폴더를 마운트하려면 메타 모듈(예: meta-overlayfs)이 먼저 설치되어 있어야 합니다.
