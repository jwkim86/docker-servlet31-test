# Tomcat 배포 경로와 Docker 볼륨 마운트 경로가 겹칠 때 테스트
## 목적
- Tomcat의 배포 경로(/usr/local/tomcat/webapps/ROOT/WEB-INF/classes/export)에 Docker 볼륨(./target/export)을 마운트할 때 발생할 수 있는 문제를 확인합니다.
## 테스트 시나리오
- 컨테이너 기동 전
  - ./target/export 폴더가 비어있는지 확인합니다.
  - target/*.war 파일이 정상적으로 빌드되어 있는지 확인합니다.
- 컨테이너 기동
  - docker-compose up --build 명령으로 컨테이너를 실행합니다.
- WAR 파일 배포 확인
  - Tomcat이 ROOT.war를 해제할 때, export 폴더가 볼륨 마운트로 인해 정상적으로 생성/복사되는지 확인합니다.
  - Tomcat 로그에 에러가 없는지 확인합니다.
- 파일 생성 테스트
  - WAS가 /usr/local/tomcat/webapps/ROOT/WEB-INF/classes/export 경로에 파일을 생성할 때, 호스트의 ./target/export에도 동일하게 파일이 생성되는지 확인합니다.
- 문제 상황 확인
  - WAR 해제 시 기존 export 폴더가 볼륨 마운트로 인해 덮어써지지 않아, WAR 내의 파일이 누락되거나 덮어써지지 않는 현상이 발생하는지 확인합니다.
  - Tomcat이 ROOT.war를 정상적으로 재배포하지 못하는 경우가 있는지 확인합니다.
## 참고 사항
- Tomcat 배포 경로와 볼륨 마운트 경로가 겹치면, WAR 파일 내의 동일 경로 파일이 호스트의 파일로 덮어써질 수 있습니다.
- 이로 인해 WAR 파일의 변경 사항이 반영되지 않거나, 파일이 누락될 수 있습니다.
- 가능하다면, 애플리케이션에서 외부 노출이 필요한 경로를 Tomcat 배포 경로와 분리하는 것이 권장됩니다.
