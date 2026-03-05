#!/bin/bash

# AWS EC2 인스턴스 생성 스크립트
# AWS CLI가 설치되어 있어야 합니다

echo "🚀 AWS EC2 인스턴스 생성 시작..."

# 변수 설정 (수정 필요)
INSTANCE_NAME="fate49-api-server"
KEY_NAME="fate49-key"
SECURITY_GROUP_NAME="fate49-sg"
AMI_ID="ami-0c9c942bd7bf113a2"  # Ubuntu 22.04 LTS (ap-northeast-2)
INSTANCE_TYPE="t2.micro"

# 키 페어 생성 (없는 경우)
echo "🔑 키 페어 확인..."
if ! aws ec2 describe-key-pairs --key-names $KEY_NAME --region ap-northeast-2 &>/dev/null; then
    echo "키 페어 생성 중..."
    aws ec2 create-key-pair --key-name $KEY_NAME --region ap-northeast-2 --query 'KeyMaterial' --output text > ${KEY_NAME}.pem
    chmod 400 ${KEY_NAME}.pem
    echo "✅ 키 페어 생성 완료: ${KEY_NAME}.pem"
else
    echo "✅ 키 페어 이미 존재: $KEY_NAME"
fi

# 보안 그룹 생성
echo "🔒 보안 그룹 생성 중..."
SG_ID=$(aws ec2 create-security-group \
    --group-name $SECURITY_GROUP_NAME \
    --description "Security group for FATE49 API" \
    --region ap-northeast-2 \
    --query 'GroupId' \
    --output text 2>/dev/null)

if [ -z "$SG_ID" ]; then
    SG_ID=$(aws ec2 describe-security-groups \
        --group-names $SECURITY_GROUP_NAME \
        --region ap-northeast-2 \
        --query 'SecurityGroups[0].GroupId' \
        --output text)
    echo "✅ 보안 그룹 이미 존재: $SG_ID"
else
    echo "✅ 보안 그룹 생성 완료: $SG_ID"
fi

# 보안 그룹 규칙 추가
echo "🔒 보안 그룹 규칙 추가 중..."
aws ec2 authorize-security-group-ingress --group-id $SG_ID --protocol tcp --port 22 --cidr 0.0.0.0/0 --region ap-northeast-2 2>/dev/null
aws ec2 authorize-security-group-ingress --group-id $SG_ID --protocol tcp --port 80 --cidr 0.0.0.0/0 --region ap-northeast-2 2>/dev/null
aws ec2 authorize-security-group-ingress --group-id $SG_ID --protocol tcp --port 443 --cidr 0.0.0.0/0 --region ap-northeast-2 2>/dev/null
aws ec2 authorize-security-group-ingress --group-id $SG_ID --protocol tcp --port 3000 --cidr 0.0.0.0/0 --region ap-northeast-2 2>/dev/null
echo "✅ 보안 그룹 규칙 추가 완료"

# 인스턴스 생성
echo "🖥️  인스턴스 생성 중..."
INSTANCE_ID=$(aws ec2 run-instances \
    --image-id $AMI_ID \
    --instance-type $INSTANCE_TYPE \
    --key-name $KEY_NAME \
    --security-group-ids $SG_ID \
    --tag-specifications "ResourceType=instance,Tags=[{Key=Name,Value=$INSTANCE_NAME}]" \
    --region ap-northeast-2 \
    --query 'Instances[0].InstanceId' \
    --output text)

echo "✅ 인스턴스 생성 완료: $INSTANCE_ID"
echo "⏳ 인스턴스 시작 대기 중..."

# 인스턴스 시작 대기
aws ec2 wait instance-running --instance-ids $INSTANCE_ID --region ap-northeast-2

# 공용 IP 주소 가져오기
PUBLIC_IP=$(aws ec2 describe-instances \
    --instance-ids $INSTANCE_ID \
    --region ap-northeast-2 \
    --query 'Reservations[0].Instances[0].PublicIpAddress' \
    --output text)

echo ""
echo "🎉 인스턴스 생성 완료!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "인스턴스 ID: $INSTANCE_ID"
echo "공용 IP: $PUBLIC_IP"
echo "키 파일: ${KEY_NAME}.pem"
echo ""
echo "SSH 접속 명령어:"
echo "ssh -i ${KEY_NAME}.pem ubuntu@$PUBLIC_IP"
echo ""
echo "다음 단계:"
echo "1. scripts/setup-ec2.sh 실행"
echo "2. .env 파일에 OpenAI API 키 설정"
echo "3. pm2 start src/app.js --name fate49-api"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
