#!/bin/sh

# 첫 번째 인자(사용자가 입력한 URL)를 변수에 저장
IMAGE_URL="$1"

# URL이 비어있는지 확인
if [ -z "$IMAGE_URL" ]; then
  echo "========================================"
  echo " 오류: 이미지 URL을 입력해주세요."
  echo " 예: docker run <이미지이름> https://..."
  echo "========================================"
  exit 1
fi

# 과제 로그에서 파일명이 'input.jpg'인 것을 확인
# -q (quiet) 옵션으로 불필요한 다운로드 로그 생략
echo "Downloading image from URL..."
wget -q -O input.jpg "$IMAGE_URL"

# 다운로드 성공 여부 확인
if [ $? -ne 0 ]; then
  echo "========================================"
  echo " 오류: 이미지를 다운로드할 수 없습니다."
  echo " URL을 확인해주세요: $IMAGE_URL"
  echo "========================================"
  exit 1
fi

# Darknet YOLOv3 실행 (튜토리얼의 명령어)
# 이 명령어의 표준 출력이 그대로 터미널에 보이게 됩니다.
./darknet detector test cfg/coco.data cfg/yolov3.cfg yolov3.weights input.jpg
