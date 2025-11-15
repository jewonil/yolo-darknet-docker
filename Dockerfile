# 1. 베이스 이미지 설정 (Ubuntu 20.04)
FROM ubuntu:22.04

# 2. apt가 사용자 입력을 기다리지 않도록 환경 변수 설정
ENV DEBIAN_FRONTEND=noninteractive

# 3. 필수 패키지 설치 (git, wget, 컴파일 도구)
RUN apt-get update && apt-get install -y \
    git \
    wget \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# 4. 작업 디렉터리 설정
WORKDIR /app

# 5. Darknet 소스 코드 클론
RUN git clone https://github.com/pjreddie/darknet

# 6. Darknet 디렉터리로 이동
WORKDIR /app/darknet

# 7. Darknet 컴파일 (make)
# (참고: CPU 버전으로 컴파일됩니다. GPU/OpenCV는 추가 설정이 필요하나 과제 범위는 아닌 것으로 보입니다.)
RUN make

# 8. YOLOv3 가중치 파일 다운로드
RUN wget https://data.pjreddie.com/files/yolov3.weights

# 9. 실행 스크립트 복사 (아래에서 만들 run_detector.sh)
COPY run_detector.sh .

# 10. 스크립트에 실행 권한 부여
RUN chmod +x ./run_detector.sh

# 11. 컨테이너가 시작될 때 이 스크립트를 실행
ENTRYPOINT ["./run_detector.sh"]

# 12. docker run 명령의 인자(URL)를 받기 위해 CMD를 비워둠
CMD ["]
