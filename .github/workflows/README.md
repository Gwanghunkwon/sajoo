# GitHub Actions Workflows

## deploy.yml

이 파일은 Personal Access Token에 `workflow` 권한이 필요합니다.

### 나중에 추가하는 방법

1. GitHub > Settings > Developer settings > Personal access tokens
2. 새 토큰 생성 시 `workflow` 권한 체크
3. `.github/workflows/deploy.yml` 파일 다시 추가

### 파일 내용

```yaml
name: Deploy to AWS EC2

on:
  push:
    branches:
      - main

jobs:
  deploy:
    runs-on: ubuntu-latest
    
    steps:
    - name: Checkout code
      uses: actions/checkout@v3
    
    - name: Setup Node.js
      uses: actions/setup-node@v3
      with:
        node-version: '18'
    
    - name: Deploy to EC2
      uses: appleboy/ssh-action@master
      with:
        host: ${{ secrets.EC2_HOST }}
        username: ${{ secrets.EC2_USERNAME }}
        key: ${{ secrets.EC2_SSH_KEY }}
        script: |
          cd /home/ubuntu/fate49-api
          git pull origin main
          npm install --production
          pm2 restart fate49-api || pm2 start src/app.js --name fate49-api
```
