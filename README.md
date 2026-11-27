# TWRP Device Tree for Galaxy Z Flip 5G Korea (SM-F707N / bloomxq)

업로드하신 순정 `recovery.img.lz4` (`F707NKSS5KXH1`)에서 커널, DTB, Recovery DTBO, 파티션(`fstab`), 부트 이미지 헤더 정보를 추출하여 구성한 TWRP 빌드 패키지입니다.

## 1. GitHub Actions로 TWRP 빌드하기
1. GitHub에 **새 저장소(Public 또는 Private)**를 만듭니다.
2. 이 압축 파일 안의 모든 파일(`.github/`, `device/`, `README.md`)을 저장소 루트에 그대로 업로드(또는 `git push`)합니다.
   - 주의: `.github` 폴더가 숨김 폴더이므로 누락되지 않게 꼭 함께 올려야 합니다.
3. GitHub 저장소 상단 **Actions** 탭 → **Build TWRP for SM-F707N (bloomxq)** → **Run workflow** 버튼을 누릅니다.
4. 빌드가 완료되면(약 20~40분 소요) 하단 **Artifacts**에서 `twrp-bloomxq-F707N.zip`을 다운로드합니다. 안에 `recovery.img`와 Odin용 `twrp_bloomxq_F707N.tar`가 들어 있습니다.

## 2. 플래싱 및 GSI 설치 주의사항
- **부트로더 언락**이 먼저 되어 있어야 합니다.
- **VBMeta 비활성화 필요**: Odin에서 `AP` 슬롯에 `twrp_bloomxq_F707N.tar`를 넣을 때, `vbmeta` 검증을 끄기 위한 빈 `vbmeta_disabled` 이미지를 함께 플래싱하지 않으면 리커버리/GSI 부팅이 막힐 수 있습니다.
- **리커버리 진입**: Odin 플래싱 직후 자동 재부팅을 끄고, **USB 케이블을 PC에 연결한 상태에서 볼륨 상 + 전원**을 길게 눌러 바로 TWRP로 진입해야 순정 리커버리로 덮어씌워지는 것을 막을 수 있습니다.
- **GSI 설치**: TWRP 내 `Reboot > Fastboot` (`fastbootd`)로 진입한 뒤 PC에서 `fastboot flash system <gsi_system.img>`로 플래싱하고, 다시 TWRP에서 `Wipe > Format Data`(`yes` 입력)를 진행하세요.
